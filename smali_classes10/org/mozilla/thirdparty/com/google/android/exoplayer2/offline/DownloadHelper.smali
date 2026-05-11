.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;
.super Ljava/lang/Object;
.source "DownloadHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$DownloadTrackSelection;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$DummyBandwidthMeter;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$Callback;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$LiveContentUnsupportedException;
    }
.end annotation


# static fields
.field private static final DASH_FACTORY_CONSTRUCTOR:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;",
            ">;"
        }
    .end annotation
.end field

.field public static final DEFAULT_TRACK_SELECTOR_PARAMETERS:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DEFAULT_TRACK_SELECTOR_PARAMETERS_WITHOUT_CONTEXT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

.field public static final DEFAULT_TRACK_SELECTOR_PARAMETERS_WITHOUT_VIEWPORT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final HLS_FACTORY_CONSTRUCTOR:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;",
            ">;"
        }
    .end annotation
.end field

.field private static final SS_FACTORY_CONSTRUCTOR:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final cacheKey:Ljava/lang/String;

.field private callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$Callback;

.field private final callbackHandler:Landroid/os/Handler;

.field private final downloadType:Ljava/lang/String;

.field private immutableTrackSelectionsByPeriodAndRenderer:[[Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[[",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;",
            ">;"
        }
    .end annotation
.end field

.field private isPreparedWithMedia:Z

.field private mappedTrackInfos:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;

.field private mediaPreparer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;

.field private final mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

.field private final rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

.field private final scratchSet:Landroid/util/SparseIntArray;

.field private trackGroupArrays:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

.field private trackSelectionsByPeriodAndRenderer:[[Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[[",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;",
            ">;"
        }
    .end annotation
.end field

.field private final trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;

.field private final uri:Landroid/net/Uri;

.field private final window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 96
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->DEFAULT_WITHOUT_CONTEXT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 97
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->buildUpon()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setForceHighestSupportedBitrate(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->DEFAULT_TRACK_SELECTOR_PARAMETERS_WITHOUT_CONTEXT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 104
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->DEFAULT_TRACK_SELECTOR_PARAMETERS_WITHOUT_CONTEXT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->DEFAULT_TRACK_SELECTOR_PARAMETERS_WITHOUT_VIEWPORT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 112
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->DEFAULT_TRACK_SELECTOR_PARAMETERS_WITHOUT_CONTEXT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->DEFAULT_TRACK_SELECTOR_PARAMETERS:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 146
    nop

    .line 147
    const-string v0, "com.google.android.exoplayer2.source.dash.DashMediaSource$Factory"

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->getConstructor(Ljava/lang/String;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->DASH_FACTORY_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    .line 150
    nop

    .line 151
    const-string v0, "com.google.android.exoplayer2.source.smoothstreaming.SsMediaSource$Factory"

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->getConstructor(Ljava/lang/String;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->SS_FACTORY_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    .line 154
    nop

    .line 155
    const-string v0, "com.google.android.exoplayer2.source.hls.HlsMediaSource$Factory"

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->getConstructor(Ljava/lang/String;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->HLS_FACTORY_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    .line 154
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;)V
    .locals 4
    .param p1, "downloadType"    # Ljava/lang/String;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "cacheKey"    # Ljava/lang/String;
    .param p4, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p5, "trackSelectorParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .param p6, "rendererCapabilities"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    .line 501
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 502
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->downloadType:Ljava/lang/String;

    .line 503
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->uri:Landroid/net/Uri;

    .line 504
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->cacheKey:Ljava/lang/String;

    .line 505
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 506
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$DownloadTrackSelection$Factory;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$DownloadTrackSelection$Factory;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$1;)V

    invoke-direct {v0, p5, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    .line 508
    iput-object p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    .line 509
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->scratchSet:Landroid/util/SparseIntArray;

    .line 510
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$$ExternalSyntheticLambda1;-><init>()V

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$DummyBandwidthMeter;

    invoke-direct {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$DummyBandwidthMeter;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$1;)V

    invoke-virtual {v0, v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector$InvalidationListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;)V

    .line 511
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->callbackHandler:Landroid/os/Handler;

    .line 512
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    .line 513
    return-void
.end method

.method static synthetic access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;

    .line 86
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->onMediaPrepared()V

    return-void
.end method

.method static synthetic access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;Ljava/io/IOException;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;
    .param p1, "x1"    # Ljava/io/IOException;

    .line 86
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->onMediaPreparationFailed(Ljava/io/IOException;)V

    return-void
.end method

.method private assertPreparedWithMedia()V
    .locals 1
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "trackGroupArrays",
            "mappedTrackInfos",
            "trackSelectionsByPeriodAndRenderer",
            "immutableTrackSelectionsByPeriodAndRenderer",
            "mediaPreparer",
            "mediaPreparer.timeline",
            "mediaPreparer.mediaPeriods"
        }
    .end annotation

    .line 837
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->isPreparedWithMedia:Z

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 838
    return-void
.end method

.method public static createMediaSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .locals 1
    .param p0, "downloadRequest"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .param p1, "dataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

    .line 421
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->createMediaSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    move-result-object v0

    return-object v0
.end method

.method public static createMediaSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .locals 3
    .param p0, "downloadRequest"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .param p1, "dataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "*>;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;"
        }
    .end annotation

    .line 439
    .local p2, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<*>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->type:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v1, "progressive"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_1
    const-string v1, "dash"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_2
    const-string v1, "hls"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_3
    const-string/jumbo v1, "ss"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 454
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->type:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 450
    :pswitch_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource$Factory;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource$Factory;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;)V

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->customCacheKey:Ljava/lang/String;

    .line 451
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource$Factory;->setCustomCacheKey(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource$Factory;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->uri:Landroid/net/Uri;

    .line 452
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource$Factory;->createMediaSource(Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;

    move-result-object v0

    .line 450
    return-object v0

    .line 447
    :pswitch_1
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->HLS_FACTORY_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    .line 448
    .local v0, "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;>;"
    goto :goto_2

    .line 444
    .end local v0    # "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;>;"
    :pswitch_2
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->SS_FACTORY_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    .line 445
    .restart local v0    # "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;>;"
    goto :goto_2

    .line 441
    .end local v0    # "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;>;"
    :pswitch_3
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->DASH_FACTORY_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    .line 442
    .restart local v0    # "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;>;"
    nop

    .line 456
    :goto_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->uri:Landroid/net/Uri;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->streamKeys:Ljava/util/List;

    invoke-static {v0, v1, p1, p2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->createMediaSourceInternal(Ljava/lang/reflect/Constructor;Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    move-result-object v1

    return-object v1

    :sswitch_data_0
    .sparse-switch
        0xe60 -> :sswitch_3
        0x193ef -> :sswitch_2
        0x2eef92 -> :sswitch_1
        0x43720b8b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static createMediaSourceInternal(Ljava/lang/reflect/Constructor;Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "dataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/reflect/Constructor<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;",
            ">;",
            "Landroid/net/Uri;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "*>;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;"
        }
    .end annotation

    .line 923
    .local p0, "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;>;"
    .local p3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<*>;"
    .local p4, "streamKeys":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;>;"
    if-eqz p0, :cond_2

    .line 927
    :try_start_0
    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;

    .line 928
    .local v0, "factory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;
    if-eqz p3, :cond_0

    .line 929
    invoke-interface {v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;->setDrmSessionManager(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;

    .line 931
    :cond_0
    if-eqz p4, :cond_1

    .line 932
    invoke-interface {v0, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;->setStreamKeys(Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;

    .line 934
    :cond_1
    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;->createMediaSource(Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 935
    .end local v0    # "factory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;
    :catch_0
    move-exception v0

    .line 936
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Failed to instantiate media source."

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 924
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Module missing to create media source."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static forDash(Landroid/content/Context;Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "dataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .param p3, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;

    .line 233
    nop

    .line 238
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->getDefaultTrackSelectorParameters(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v0

    .line 233
    const/4 v1, 0x0

    invoke-static {p1, p2, p3, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->forDash(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;

    move-result-object v0

    return-object v0
.end method

.method public static forDash(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;
    .locals 2
    .param p0, "uri"    # Landroid/net/Uri;
    .param p1, "dataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .param p2, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 209
    const/4 v0, 0x0

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->DEFAULT_TRACK_SELECTOR_PARAMETERS_WITHOUT_VIEWPORT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    invoke-static {p0, p1, p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->forDash(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;

    move-result-object v0

    return-object v0
.end method

.method public static forDash(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;
    .locals 7
    .param p0, "uri"    # Landroid/net/Uri;
    .param p1, "dataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .param p2, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .param p4, "trackSelectorParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;"
        }
    .end annotation

    .line 261
    .local p3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->DASH_FACTORY_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    .line 265
    const/4 v2, 0x0

    invoke-static {v1, p0, p1, p3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->createMediaSourceInternal(Ljava/lang/reflect/Constructor;Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    move-result-object v4

    .line 272
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getRendererCapabilities(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    move-result-object v6

    const-string v1, "dash"

    const/4 v3, 0x0

    move-object v2, p0

    move-object v5, p4

    .end local p0    # "uri":Landroid/net/Uri;
    .end local p4    # "trackSelectorParameters":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .local v2, "uri":Landroid/net/Uri;
    .local v5, "trackSelectorParameters":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;-><init>(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;)V

    .line 261
    return-object v0
.end method

.method public static forHls(Landroid/content/Context;Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "dataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .param p3, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;

    .line 303
    nop

    .line 308
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->getDefaultTrackSelectorParameters(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v0

    .line 303
    const/4 v1, 0x0

    invoke-static {p1, p2, p3, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->forHls(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;

    move-result-object v0

    return-object v0
.end method

.method public static forHls(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;
    .locals 2
    .param p0, "uri"    # Landroid/net/Uri;
    .param p1, "dataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .param p2, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 279
    const/4 v0, 0x0

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->DEFAULT_TRACK_SELECTOR_PARAMETERS_WITHOUT_VIEWPORT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    invoke-static {p0, p1, p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->forHls(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;

    move-result-object v0

    return-object v0
.end method

.method public static forHls(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;
    .locals 7
    .param p0, "uri"    # Landroid/net/Uri;
    .param p1, "dataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .param p2, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .param p4, "trackSelectorParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;"
        }
    .end annotation

    .line 331
    .local p3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->HLS_FACTORY_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    .line 335
    const/4 v2, 0x0

    invoke-static {v1, p0, p1, p3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->createMediaSourceInternal(Ljava/lang/reflect/Constructor;Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    move-result-object v4

    .line 342
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getRendererCapabilities(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    move-result-object v6

    const-string v1, "hls"

    const/4 v3, 0x0

    move-object v2, p0

    move-object v5, p4

    .end local p0    # "uri":Landroid/net/Uri;
    .end local p4    # "trackSelectorParameters":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .local v2, "uri":Landroid/net/Uri;
    .local v5, "trackSelectorParameters":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;-><init>(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;)V

    .line 331
    return-object v0
.end method

.method public static forProgressive(Landroid/content/Context;Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;

    .line 172
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->forProgressive(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;

    move-result-object v0

    return-object v0
.end method

.method public static forProgressive(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;
    .locals 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "cacheKey"    # Ljava/lang/String;

    .line 196
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;

    .line 201
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->getDefaultTrackSelectorParameters(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v5

    const/4 v1, 0x0

    new-array v6, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    const-string v1, "progressive"

    const/4 v4, 0x0

    move-object v2, p1

    move-object v3, p2

    .end local p1    # "uri":Landroid/net/Uri;
    .end local p2    # "cacheKey":Ljava/lang/String;
    .local v2, "uri":Landroid/net/Uri;
    .local v3, "cacheKey":Ljava/lang/String;
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;-><init>(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;)V

    .line 196
    return-object v0
.end method

.method public static forProgressive(Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;
    .locals 1
    .param p0, "uri"    # Landroid/net/Uri;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 161
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->forProgressive(Landroid/net/Uri;Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;

    move-result-object v0

    return-object v0
.end method

.method public static forProgressive(Landroid/net/Uri;Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;
    .locals 7
    .param p0, "uri"    # Landroid/net/Uri;
    .param p1, "cacheKey"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 178
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;

    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->DEFAULT_TRACK_SELECTOR_PARAMETERS_WITHOUT_VIEWPORT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    const/4 v1, 0x0

    new-array v6, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    const-string v1, "progressive"

    const/4 v4, 0x0

    move-object v2, p0

    move-object v3, p1

    .end local p0    # "uri":Landroid/net/Uri;
    .end local p1    # "cacheKey":Ljava/lang/String;
    .local v2, "uri":Landroid/net/Uri;
    .local v3, "cacheKey":Ljava/lang/String;
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;-><init>(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;)V

    return-object v0
.end method

.method public static forSmoothStreaming(Landroid/content/Context;Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "dataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .param p3, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;

    .line 373
    nop

    .line 378
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->getDefaultTrackSelectorParameters(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v0

    .line 373
    const/4 v1, 0x0

    invoke-static {p1, p2, p3, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->forSmoothStreaming(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;

    move-result-object v0

    return-object v0
.end method

.method public static forSmoothStreaming(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;
    .locals 2
    .param p0, "uri"    # Landroid/net/Uri;
    .param p1, "dataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .param p2, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 349
    const/4 v0, 0x0

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->DEFAULT_TRACK_SELECTOR_PARAMETERS_WITHOUT_VIEWPORT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    invoke-static {p0, p1, p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->forSmoothStreaming(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;

    move-result-object v0

    return-object v0
.end method

.method public static forSmoothStreaming(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;
    .locals 7
    .param p0, "uri"    # Landroid/net/Uri;
    .param p1, "dataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .param p2, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .param p4, "trackSelectorParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;"
        }
    .end annotation

    .line 401
    .local p3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->SS_FACTORY_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    .line 405
    const/4 v2, 0x0

    invoke-static {v1, p0, p1, p3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->createMediaSourceInternal(Ljava/lang/reflect/Constructor;Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    move-result-object v4

    .line 412
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getRendererCapabilities(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    move-result-object v6

    const-string/jumbo v1, "ss"

    const/4 v3, 0x0

    move-object v2, p0

    move-object v5, p4

    .end local p0    # "uri":Landroid/net/Uri;
    .end local p4    # "trackSelectorParameters":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .local v2, "uri":Landroid/net/Uri;
    .local v5, "trackSelectorParameters":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;-><init>(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;)V

    .line 401
    return-object v0
.end method

.method private static getConstructor(Ljava/lang/String;)Ljava/lang/reflect/Constructor;
    .locals 4
    .param p0, "className"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Constructor<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;",
            ">;"
        }
    .end annotation

    .line 904
    nop

    .line 905
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v0

    .line 906
    .local v0, "factoryClazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;>;"
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 911
    .end local v0    # "factoryClazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;>;"
    :catch_0
    move-exception v0

    .line 913
    .local v0, "e":Ljava/lang/NoSuchMethodException;
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 908
    .end local v0    # "e":Ljava/lang/NoSuchMethodException;
    :catch_1
    move-exception v0

    .line 910
    .local v0, "e":Ljava/lang/ClassNotFoundException;
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getDefaultTrackSelectorParameters(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .line 117
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->getDefaults(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v0

    .line 118
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->buildUpon()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    .line 119
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setForceHighestSupportedBitrate(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    .line 120
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v0

    .line 117
    return-object v0
.end method

.method static synthetic lambda$new$0()V
    .locals 0

    .line 510
    return-void
.end method

.method private onMediaPreparationFailed(Ljava/io/IOException;)V
    .locals 2
    .param p1, "error"    # Ljava/io/IOException;

    .line 809
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->callbackHandler:Landroid/os/Handler;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;Ljava/io/IOException;)V

    .line 810
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 811
    return-void
.end method

.method private onMediaPrepared()V
    .locals 7

    .line 779
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaPreparer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 780
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaPreparer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;->mediaPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 781
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaPreparer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 782
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaPreparer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;->mediaPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v0, v0

    .line 783
    .local v0, "periodCount":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    array-length v1, v1

    .line 784
    .local v1, "rendererCount":I
    const/4 v2, 0x2

    new-array v3, v2, [I

    const/4 v4, 0x1

    aput v1, v3, v4

    const/4 v5, 0x0

    aput v0, v3, v5

    const-class v6, Ljava/util/List;

    invoke-static {v6, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[Ljava/util/List;

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackSelectionsByPeriodAndRenderer:[[Ljava/util/List;

    .line 786
    new-array v2, v2, [I

    aput v1, v2, v4

    aput v0, v2, v5

    const-class v3, Ljava/util/List;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[Ljava/util/List;

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->immutableTrackSelectionsByPeriodAndRenderer:[[Ljava/util/List;

    .line 788
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_1

    .line 789
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_1
    if-ge v3, v1, :cond_0

    .line 790
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackSelectionsByPeriodAndRenderer:[[Ljava/util/List;

    aget-object v4, v4, v2

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    aput-object v5, v4, v3

    .line 791
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->immutableTrackSelectionsByPeriodAndRenderer:[[Ljava/util/List;

    aget-object v4, v4, v2

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackSelectionsByPeriodAndRenderer:[[Ljava/util/List;

    aget-object v5, v5, v2

    aget-object v5, v5, v3

    .line 792
    invoke-static {v5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    aput-object v5, v4, v3

    .line 789
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 788
    .end local v3    # "j":I
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 795
    .end local v2    # "i":I
    :cond_1
    new-array v2, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackGroupArrays:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 796
    new-array v2, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mappedTrackInfos:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;

    .line 797
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_2
    if-ge v2, v0, :cond_2

    .line 798
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackGroupArrays:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaPreparer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;->mediaPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    aget-object v4, v4, v2

    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v4

    aput-object v4, v3, v2

    .line 799
    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->runTrackSelection(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object v3

    .line 800
    .local v3, "trackSelectorResult":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    iget-object v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->info:Ljava/lang/Object;

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->onSelectionActivated(Ljava/lang/Object;)V

    .line 801
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mappedTrackInfos:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->getCurrentMappedTrackInfo()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;

    move-result-object v5

    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;

    aput-object v5, v4, v2

    .line 797
    .end local v3    # "trackSelectorResult":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 803
    .end local v2    # "i":I
    :cond_2
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->setPreparedWithMedia()V

    .line 804
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->callbackHandler:Landroid/os/Handler;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;)V

    .line 805
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 806
    return-void
.end method

.method private runTrackSelection(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    .locals 11
    .param p1, "periodIndex"    # I
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "trackGroupArrays",
            "trackSelectionsByPeriodAndRenderer",
            "mediaPreparer",
            "mediaPreparer.timeline"
        }
    .end annotation

    .line 854
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackGroupArrays:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    aget-object v2, v2, p1

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaPreparer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 858
    invoke-virtual {v4, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getUidOfPeriod(I)Ljava/lang/Object;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;-><init>(Ljava/lang/Object;)V

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaPreparer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 855
    invoke-virtual {v0, v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object v0

    .line 860
    .local v0, "trackSelectorResult":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->length:I

    if-ge v1, v2, :cond_7

    .line 861
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v2

    .line 862
    .local v2, "newSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    if-nez v2, :cond_0

    .line 863
    goto/16 :goto_6

    .line 865
    :cond_0
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackSelectionsByPeriodAndRenderer:[[Ljava/util/List;

    aget-object v3, v3, p1

    aget-object v3, v3, v1

    .line 867
    .local v3, "existingSelectionList":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;>;"
    const/4 v4, 0x0

    .line 868
    .local v4, "mergedWithExistingSelection":Z
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_5

    .line 869
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 870
    .local v6, "existingSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    invoke-interface {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getTrackGroup()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v7

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getTrackGroup()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v8

    if-ne v7, v8, :cond_4

    .line 872
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->scratchSet:Landroid/util/SparseIntArray;

    invoke-virtual {v7}, Landroid/util/SparseIntArray;->clear()V

    .line 873
    const/4 v7, 0x0

    .local v7, "k":I
    :goto_2
    invoke-interface {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->length()I

    move-result v8

    const/4 v9, 0x0

    if-ge v7, v8, :cond_1

    .line 874
    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->scratchSet:Landroid/util/SparseIntArray;

    invoke-interface {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getIndexInTrackGroup(I)I

    move-result v10

    invoke-virtual {v8, v10, v9}, Landroid/util/SparseIntArray;->put(II)V

    .line 873
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 876
    .end local v7    # "k":I
    :cond_1
    const/4 v7, 0x0

    .restart local v7    # "k":I
    :goto_3
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->length()I

    move-result v8
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException; {:try_start_0 .. :try_end_0} :catch_0

    .line 879
    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->scratchSet:Landroid/util/SparseIntArray;

    .line 876
    if-ge v7, v8, :cond_2

    .line 877
    :try_start_1
    invoke-interface {v2, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getIndexInTrackGroup(I)I

    move-result v8

    invoke-virtual {v10, v8, v9}, Landroid/util/SparseIntArray;->put(II)V

    .line 876
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 879
    .end local v7    # "k":I
    :cond_2
    invoke-virtual {v10}, Landroid/util/SparseIntArray;->size()I

    move-result v7

    new-array v7, v7, [I

    .line 880
    .local v7, "mergedTracks":[I
    const/4 v8, 0x0

    .local v8, "k":I
    :goto_4
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->scratchSet:Landroid/util/SparseIntArray;

    invoke-virtual {v9}, Landroid/util/SparseIntArray;->size()I

    move-result v9

    if-ge v8, v9, :cond_3

    .line 881
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->scratchSet:Landroid/util/SparseIntArray;

    invoke-virtual {v9, v8}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v9

    aput v9, v7, v8

    .line 880
    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    .line 883
    .end local v8    # "k":I
    :cond_3
    new-instance v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$DownloadTrackSelection;

    .line 884
    invoke-interface {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getTrackGroup()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v9

    invoke-direct {v8, v9, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$DownloadTrackSelection;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[I)V

    .line 883
    invoke-interface {v3, v5, v8}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 885
    const/4 v4, 0x1

    .line 886
    goto :goto_5

    .line 868
    .end local v6    # "existingSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .end local v7    # "mergedTracks":[I
    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 889
    .end local v5    # "j":I
    :cond_5
    :goto_5
    if-nez v4, :cond_6

    .line 890
    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException; {:try_start_1 .. :try_end_1} :catch_0

    .line 860
    .end local v2    # "newSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .end local v3    # "existingSelectionList":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;>;"
    .end local v4    # "mergedWithExistingSelection":Z
    :cond_6
    :goto_6
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 893
    .end local v1    # "i":I
    :cond_7
    return-object v0

    .line 894
    .end local v0    # "trackSelectorResult":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    :catch_0
    move-exception v0

    .line 896
    .local v0, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private setPreparedWithMedia()V
    .locals 1
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "trackGroupArrays",
            "mappedTrackInfos",
            "trackSelectionsByPeriodAndRenderer",
            "immutableTrackSelectionsByPeriodAndRenderer",
            "mediaPreparer",
            "mediaPreparer.timeline",
            "mediaPreparer.mediaPeriods"
        }
    .end annotation

    .line 823
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->isPreparedWithMedia:Z

    .line 824
    return-void
.end method


# virtual methods
.method public varargs addAudioLanguagesToSelection([Ljava/lang/String;)V
    .locals 8
    .param p1, "languages"    # [Ljava/lang/String;

    .line 656
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->assertPreparedWithMedia()V

    .line 657
    const/4 v0, 0x0

    .local v0, "periodIndex":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mappedTrackInfos:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;

    array-length v1, v1

    if-ge v0, v1, :cond_3

    .line 658
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->DEFAULT_TRACK_SELECTOR_PARAMETERS_WITHOUT_CONTEXT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 659
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->buildUpon()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v1

    .line 660
    .local v1, "parametersBuilder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mappedTrackInfos:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;

    aget-object v2, v2, v0

    .line 661
    .local v2, "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getRendererCount()I

    move-result v3

    .line 662
    .local v3, "rendererCount":I
    const/4 v4, 0x0

    .local v4, "rendererIndex":I
    :goto_1
    if-ge v4, v3, :cond_1

    .line 663
    invoke-virtual {v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getRendererType(I)I

    move-result v5

    const/4 v6, 0x1

    if-eq v5, v6, :cond_0

    .line 664
    invoke-virtual {v1, v4, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setRendererDisabled(IZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    .line 662
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 667
    .end local v4    # "rendererIndex":I
    :cond_1
    array-length v4, p1

    const/4 v5, 0x0

    :goto_2
    if-ge v5, v4, :cond_2

    aget-object v6, p1, v5

    .line 668
    .local v6, "language":Ljava/lang/String;
    invoke-virtual {v1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setPreferredAudioLanguage(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    .line 669
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v7

    invoke-virtual {p0, v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->addTrackSelection(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V

    .line 667
    .end local v6    # "language":Ljava/lang/String;
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 657
    .end local v1    # "parametersBuilder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .end local v2    # "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .end local v3    # "rendererCount":I
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 672
    .end local v0    # "periodIndex":I
    :cond_3
    return-void
.end method

.method public varargs addTextLanguagesToSelection(Z[Ljava/lang/String;)V
    .locals 8
    .param p1, "selectUndeterminedTextLanguage"    # Z
    .param p2, "languages"    # [Ljava/lang/String;

    .line 686
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->assertPreparedWithMedia()V

    .line 687
    const/4 v0, 0x0

    .local v0, "periodIndex":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mappedTrackInfos:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;

    array-length v1, v1

    if-ge v0, v1, :cond_3

    .line 688
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->DEFAULT_TRACK_SELECTOR_PARAMETERS_WITHOUT_CONTEXT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 689
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->buildUpon()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v1

    .line 690
    .local v1, "parametersBuilder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mappedTrackInfos:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;

    aget-object v2, v2, v0

    .line 691
    .local v2, "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getRendererCount()I

    move-result v3

    .line 692
    .local v3, "rendererCount":I
    const/4 v4, 0x0

    .local v4, "rendererIndex":I
    :goto_1
    if-ge v4, v3, :cond_1

    .line 693
    invoke-virtual {v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getRendererType(I)I

    move-result v5

    const/4 v6, 0x3

    if-eq v5, v6, :cond_0

    .line 694
    const/4 v5, 0x1

    invoke-virtual {v1, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setRendererDisabled(IZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    .line 692
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 697
    .end local v4    # "rendererIndex":I
    :cond_1
    invoke-virtual {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setSelectUndeterminedTextLanguage(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    .line 698
    array-length v4, p2

    const/4 v5, 0x0

    :goto_2
    if-ge v5, v4, :cond_2

    aget-object v6, p2, v5

    .line 699
    .local v6, "language":Ljava/lang/String;
    invoke-virtual {v1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setPreferredTextLanguage(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    .line 700
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v7

    invoke-virtual {p0, v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->addTrackSelection(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V

    .line 698
    .end local v6    # "language":Ljava/lang/String;
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 687
    .end local v1    # "parametersBuilder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .end local v2    # "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .end local v3    # "rendererCount":I
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 703
    .end local v0    # "periodIndex":I
    :cond_3
    return-void
.end method

.method public addTrackSelection(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V
    .locals 1
    .param p1, "periodIndex"    # I
    .param p2, "trackSelectorParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 642
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->assertPreparedWithMedia()V

    .line 643
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    invoke-virtual {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->setParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V

    .line 644
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->runTrackSelection(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 645
    return-void
.end method

.method public addTrackSelectionForSingleRenderer(IILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;Ljava/util/List;)V
    .locals 4
    .param p1, "periodIndex"    # I
    .param p2, "rendererIndex"    # I
    .param p3, "trackSelectorParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;",
            ">;)V"
        }
    .end annotation

    .line 721
    .local p4, "overrides":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;"
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->assertPreparedWithMedia()V

    .line 722
    invoke-virtual {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->buildUpon()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    .line 723
    .local v0, "builder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mappedTrackInfos:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;

    aget-object v2, v2, p1

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getRendererCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 724
    if-eq v1, p2, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setRendererDisabled(IZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    .line 723
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 726
    .end local v1    # "i":I
    :cond_1
    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 727
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->addTrackSelection(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V

    goto :goto_3

    .line 729
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mappedTrackInfos:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;

    aget-object v1, v1, p1

    invoke-virtual {v1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getTrackGroups(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v1

    .line 730
    .local v1, "trackGroupArray":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_2
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 731
    invoke-interface {p4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    invoke-virtual {v0, p2, v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setSelectionOverride(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    .line 732
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v3

    invoke-virtual {p0, p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->addTrackSelection(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V

    .line 730
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 735
    .end local v1    # "trackGroupArray":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .end local v2    # "i":I
    :cond_3
    :goto_3
    return-void
.end method

.method public clearTrackSelections(I)V
    .locals 2
    .param p1, "periodIndex"    # I

    .line 612
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->assertPreparedWithMedia()V

    .line 613
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 614
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackSelectionsByPeriodAndRenderer:[[Ljava/util/List;

    aget-object v1, v1, p1

    aget-object v1, v1, v0

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 613
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 616
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public getDownloadRequest(Ljava/lang/String;[B)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .locals 14
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "data"    # [B

    .line 757
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    if-nez v0, :cond_0

    .line 758
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->downloadType:Ljava/lang/String;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->uri:Landroid/net/Uri;

    .line 759
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->cacheKey:Ljava/lang/String;

    move-object v2, p1

    move-object/from16 v7, p2

    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/util/List;Ljava/lang/String;[B)V

    .line 758
    return-object v1

    .line 761
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->assertPreparedWithMedia()V

    .line 762
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 763
    .local v11, "streamKeys":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 764
    .local v0, "allSelections":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;>;"
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackSelectionsByPeriodAndRenderer:[[Ljava/util/List;

    array-length v1, v1

    .line 765
    .local v1, "periodCount":I
    const/4 v2, 0x0

    .local v2, "periodIndex":I
    :goto_0
    if-ge v2, v1, :cond_2

    .line 766
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 767
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackSelectionsByPeriodAndRenderer:[[Ljava/util/List;

    aget-object v3, v3, v2

    array-length v3, v3

    .line 768
    .local v3, "rendererCount":I
    const/4 v4, 0x0

    .local v4, "rendererIndex":I
    :goto_1
    if-ge v4, v3, :cond_1

    .line 769
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackSelectionsByPeriodAndRenderer:[[Ljava/util/List;

    aget-object v5, v5, v2

    aget-object v5, v5, v4

    invoke-interface {v0, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 768
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 771
    .end local v4    # "rendererIndex":I
    :cond_1
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaPreparer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;->mediaPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    aget-object v4, v4, v2

    invoke-interface {v4, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getStreamKeys(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v11, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 765
    .end local v3    # "rendererCount":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 773
    .end local v2    # "periodIndex":I
    :cond_2
    new-instance v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->downloadType:Ljava/lang/String;

    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->uri:Landroid/net/Uri;

    iget-object v12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->cacheKey:Ljava/lang/String;

    move-object v8, p1

    move-object/from16 v13, p2

    invoke-direct/range {v7 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/util/List;Ljava/lang/String;[B)V

    return-object v7
.end method

.method public getDownloadRequest([B)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .locals 1
    .param p1, "data"    # [B

    .line 745
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->uri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->getDownloadRequest(Ljava/lang/String;[B)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    move-result-object v0

    return-object v0
.end method

.method public getManifest()Ljava/lang/Object;
    .locals 3

    .line 544
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 545
    return-object v1

    .line 547
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->assertPreparedWithMedia()V

    .line 548
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaPreparer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 549
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaPreparer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    const/4 v1, 0x0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->manifest:Ljava/lang/Object;

    goto :goto_0

    .line 550
    :cond_1
    nop

    .line 548
    :goto_0
    return-object v1
.end method

.method public getMappedTrackInfo(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .locals 1
    .param p1, "periodIndex"    # I

    .line 588
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->assertPreparedWithMedia()V

    .line 589
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mappedTrackInfos:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public getPeriodCount()I
    .locals 1

    .line 558
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    if-nez v0, :cond_0

    .line 559
    const/4 v0, 0x0

    return v0

    .line 561
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->assertPreparedWithMedia()V

    .line 562
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackGroupArrays:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    array-length v0, v0

    return v0
.end method

.method public getTrackGroups(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .locals 1
    .param p1, "periodIndex"    # I

    .line 576
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->assertPreparedWithMedia()V

    .line 577
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->trackGroupArrays:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public getTrackSelections(II)Ljava/util/List;
    .locals 1
    .param p1, "periodIndex"    # I
    .param p2, "rendererIndex"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;",
            ">;"
        }
    .end annotation

    .line 601
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->assertPreparedWithMedia()V

    .line 602
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->immutableTrackSelectionsByPeriodAndRenderer:[[Ljava/util/List;

    aget-object v0, v0, p1

    aget-object v0, v0, p2

    return-object v0
.end method

.method synthetic lambda$onMediaPreparationFailed$3$org-mozilla-thirdparty-com-google-android-exoplayer2-offline-DownloadHelper(Ljava/io/IOException;)V
    .locals 1
    .param p1, "error"    # Ljava/io/IOException;

    .line 810
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$Callback;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$Callback;

    invoke-interface {v0, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$Callback;->onPrepareError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;Ljava/io/IOException;)V

    return-void
.end method

.method synthetic lambda$onMediaPrepared$2$org-mozilla-thirdparty-com-google-android-exoplayer2-offline-DownloadHelper()V
    .locals 1

    .line 805
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$Callback;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$Callback;

    invoke-interface {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$Callback;->onPrepared(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;)V

    return-void
.end method

.method synthetic lambda$prepare$1$org-mozilla-thirdparty-com-google-android-exoplayer2-offline-DownloadHelper(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$Callback;)V
    .locals 0
    .param p1, "callback"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$Callback;

    .line 527
    invoke-interface {p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$Callback;->onPrepared(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;)V

    return-void
.end method

.method public prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$Callback;)V
    .locals 2
    .param p1, "callback"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$Callback;

    .line 522
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$Callback;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 523
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$Callback;

    .line 524
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    if-eqz v0, :cond_1

    .line 525
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    invoke-direct {v0, v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaPreparer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;

    goto :goto_1

    .line 527
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->callbackHandler:Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$Callback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 529
    :goto_1
    return-void
.end method

.method public release()V
    .locals 1

    .line 533
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaPreparer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;

    if-eqz v0, :cond_0

    .line 534
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->mediaPreparer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$MediaPreparer;->release()V

    .line 536
    :cond_0
    return-void
.end method

.method public replaceTrackSelections(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V
    .locals 0
    .param p1, "periodIndex"    # I
    .param p2, "trackSelectorParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 628
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->clearTrackSelections(I)V

    .line 629
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper;->addTrackSelection(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V

    .line 630
    return-void
.end method
