.class public Lorg/mozilla/gecko/media/GeckoHlsPlayer;
.super Ljava/lang/Object;
.source "GeckoHlsPlayer.java"

# interfaces
.implements Lorg/mozilla/gecko/media/BaseHlsPlayer;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;,
        Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;,
        Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;,
        Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;,
        Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;,
        Lorg/mozilla/gecko/media/GeckoHlsPlayer$SourceEventListener;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final DEFAULT_MAX_BUFFER_MS:I = 0x2710

.field private static final DEFAULT_MIN_BUFFER_MS:I = 0x1388

.field private static final LOGTAG:Ljava/lang/String; = "GeckoHlsPlayer"

.field private static final MAX_TIMELINE_ITEM_LINES:I = 0x3

.field private static final sPlayerId:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

.field private final mBandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;

.field private mComponentEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

.field private mComponentListener:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;

.field private mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

.field private mDurationUs:J

.field private mExoplayerSuspended:Z

.field private mIsDemuxerInitDone:Z

.field private mIsPlayerInitDone:Z

.field private volatile mIsTimelineStatic:Z

.field private mMainHandler:Landroid/os/Handler;

.field private mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

.field private mMediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

.field private mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

.field private final mPlayerId:I

.field private mReleasing:Z

.field private mRendererController:Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;

.field private mRenderers:[Lorg/mozilla/gecko/media/GeckoHlsRendererBase;

.field private mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

.field private mSourceEventListener:Lorg/mozilla/gecko/media/GeckoHlsPlayer$SourceEventListener;

.field private mThread:Landroid/os/HandlerThread;

.field private mTrackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;

.field private mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

.field private mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;


# direct methods
.method public static synthetic $r8$lambda$BhHtmWo9zHHJMQowc1leiauo6E8(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$release$8()V

    return-void
.end method

.method public static synthetic $r8$lambda$DGohKsSBCiYLQTqMjhqW1zKZzZQ(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Ljava/lang/Long;
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$getDuration$0()Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$EsP212X9ElTAHtL_CMvJh958qwU(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$play$6()V

    return-void
.end method

.method public static synthetic $r8$lambda$Hm0YcEHGj4zFjQMfVDLRyYl41sk(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$pause$7()V

    return-void
.end method

.method public static synthetic $r8$lambda$avoO39In6GRNpdY_XKrw7QObwj8(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$resume$5()V

    return-void
.end method

.method public static synthetic $r8$lambda$hW8zmrhfcRyt2gdFmlNLiiYeVG4(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$suspend$4()V

    return-void
.end method

.method public static synthetic $r8$lambda$kzHLdVWz0SDTRrGzWNWnIVt4ZH4(Lorg/mozilla/gecko/media/GeckoHlsPlayer;J)Ljava/lang/Boolean;
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$seek$3(J)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$r5-qaoHmbCZ-ze-Co2KrUwLv9jQ(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$init$1(Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$t-fFfWOcgAMH5IEHoL-ReNMA3yY(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Ljava/lang/Long;
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$getBufferedPosition$2()Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmComponentListener(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mComponentListener:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsPlayerInitDone(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmReleasing(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleasing:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmResourceCallbacks(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTracksInfo(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misPlayerThread(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrunOnPlayerThread(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->runOnPlayerThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smassertTrue(Z)V
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 53
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->sPlayerId:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 381
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    .line 78
    sget-object v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;->PLAY_STATE_PREPARING:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    .line 90
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsTimelineStatic:Z

    .line 93
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    .line 94
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    .line 115
    new-instance v2, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3, v3}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;ZZ)V

    iput-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRendererController:Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;

    .line 186
    new-instance v2, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-direct {v2, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    iput-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    .line 189
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    .line 190
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsDemuxerInitDone:Z

    .line 194
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleasing:Z

    .line 689
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;-><init>(Landroid/content/Context;)V

    .line 690
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mBandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;

    .line 382
    sget-object v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->sPlayerId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    iput v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayerId:I

    .line 386
    return-void
.end method

.method private static assertTrue(Z)V
    .locals 0

    .line 200
    return-void
.end method

.method private awaitPlayerThread(Ljava/util/concurrent/Callable;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 1099
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 1102
    :try_start_0
    new-instance v0, Ljava/util/concurrent/FutureTask;

    invoke-direct {v0, p1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 1103
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMainHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1104
    invoke-virtual {v0}, Ljava/util/concurrent/FutureTask;->get()Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 1105
    :catch_0
    move-exception p1

    .line 1106
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private buildDataSourceFactory(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;
    .locals 3

    .line 349
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSourceFactory;

    .line 351
    invoke-direct {p0, p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->buildHttpDataSourceFactory(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$Factory;

    move-result-object v2

    invoke-direct {v1, p1, p2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSourceFactory;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;)V

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;)V

    .line 349
    return-object v0
.end method

.method private buildHttpDataSourceFactory(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$Factory;
    .locals 6

    .line 356
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultHttpDataSourceFactory;

    .line 357
    invoke-static {}, Lorg/mozilla/geckoview/GeckoSession;->getDefaultUserAgent()Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0x1f40

    const/4 v5, 0x1

    const/16 v3, 0x1f40

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultHttpDataSourceFactory;-><init>(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;IIZ)V

    .line 356
    return-object v0
.end method

.method private createExoPlayer(Ljava/lang/String;)V
    .locals 7

    .line 694
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 696
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 697
    new-instance v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mComponentListener:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;

    .line 698
    new-instance v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mComponentEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    .line 699
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDurationUs:J

    .line 702
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;

    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mBandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;)V

    .line 704
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    invoke-direct {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;)V

    iput-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTrackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    .line 707
    const/4 v1, 0x2

    new-array v1, v1, [Lorg/mozilla/gecko/media/GeckoHlsRendererBase;

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRenderers:[Lorg/mozilla/gecko/media/GeckoHlsRendererBase;

    .line 708
    new-instance v1, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mComponentEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;)V

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    .line 709
    new-instance v1, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mComponentEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;)V

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    .line 710
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRenderers:[Lorg/mozilla/gecko/media/GeckoHlsRendererBase;

    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 711
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRenderers:[Lorg/mozilla/gecko/media/GeckoHlsRendererBase;

    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    .line 713
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;-><init>()V

    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;

    const/high16 v5, 0x10000

    invoke-direct {v2, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;-><init>(ZI)V

    .line 715
    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->setAllocator(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;

    move-result-object v1

    .line 716
    const/16 v2, 0x1388

    const/16 v5, 0x2710

    const/16 v6, 0x9c4

    invoke-virtual {v1, v2, v5, v6, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->setBufferDurationsMs(IIII)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;

    move-result-object v1

    .line 721
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;->createDefaultLoadControl()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;

    move-result-object v1

    .line 723
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;

    iget-object v5, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRenderers:[Lorg/mozilla/gecko/media/GeckoHlsRendererBase;

    invoke-direct {v2, v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;-><init>(Landroid/content/Context;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;)V

    iget-object v5, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTrackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    .line 725
    invoke-virtual {v2, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->setTrackSelector(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;

    move-result-object v2

    .line 726
    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->setLoadControl(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;

    move-result-object v1

    .line 727
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer$Builder;->build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    .line 728
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    invoke-interface {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;->addListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V

    .line 730
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 731
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mBandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;

    invoke-direct {p0, v0, v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->buildDataSourceFactory(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->createMediaSource(Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaSource;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 732
    new-instance p1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$SourceEventListener;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$SourceEventListener;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Lorg/mozilla/gecko/media/GeckoHlsPlayer-IA;)V

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mSourceEventListener:Lorg/mozilla/gecko/media/GeckoHlsPlayer$SourceEventListener;

    .line 733
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mSourceEventListener:Lorg/mozilla/gecko/media/GeckoHlsPlayer$SourceEventListener;

    invoke-interface {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->addEventListener(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;)V

    .line 739
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    invoke-interface {p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;->setPlayWhenReady(Z)V

    .line 740
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    invoke-interface {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;->prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V

    .line 741
    iput-boolean v4, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    .line 742
    return-void
.end method

.method private static getAdaptiveSupportString(II)Ljava/lang/String;
    .locals 1

    .line 662
    const/4 v0, 0x2

    if-ge p0, v0, :cond_0

    .line 663
    const-string p0, "N/A"

    return-object p0

    .line 665
    :cond_0
    sparse-switch p1, :sswitch_data_0

    .line 673
    const-string p0, "?"

    return-object p0

    .line 667
    :sswitch_0
    const-string p0, "YES"

    return-object p0

    .line 669
    :sswitch_1
    const-string p0, "YES_NOT_SEAMLESS"

    return-object p0

    .line 671
    :sswitch_2
    const-string p0, "NO"

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_2
        0x8 -> :sswitch_1
        0x10 -> :sswitch_0
    .end sparse-switch
.end method

.method private getDuration()J
    .locals 2

    .line 365
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda6;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->awaitPlayerThread(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method private static getFormatSupportString(I)Ljava/lang/String;
    .locals 0

    .line 647
    packed-switch p0, :pswitch_data_0

    .line 657
    :pswitch_0
    const-string p0, "?"

    return-object p0

    .line 649
    :pswitch_1
    const-string p0, "YES"

    return-object p0

    .line 651
    :pswitch_2
    const-string p0, "NO_EXCEEDS_CAPABILITIES"

    return-object p0

    .line 653
    :pswitch_3
    const-string p0, "NO_UNSUPPORTED_TYPE"

    return-object p0

    .line 655
    :pswitch_4
    const-string p0, "NO"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static getStateString(I)Ljava/lang/String;
    .locals 0

    .line 632
    packed-switch p0, :pswitch_data_0

    .line 642
    const-string p0, "?"

    return-object p0

    .line 636
    :pswitch_0
    const-string p0, "E"

    return-object p0

    .line 640
    :pswitch_1
    const-string p0, "R"

    return-object p0

    .line 634
    :pswitch_2
    const-string p0, "B"

    return-object p0

    .line 638
    :pswitch_3
    const-string p0, "I"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getTrackStatusString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;I)Ljava/lang/String;
    .locals 1

    .line 679
    if-eqz p0, :cond_0

    .line 681
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getTrackGroup()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v0

    if-ne v0, p1, :cond_0

    .line 682
    invoke-interface {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->indexOf(I)I

    move-result p0

    const/4 p1, -0x1

    if-eq p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 679
    :goto_0
    invoke-static {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getTrackStatusString(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getTrackStatusString(Z)Ljava/lang/String;
    .locals 0

    .line 686
    if-eqz p0, :cond_0

    const-string p0, "[X]"

    goto :goto_0

    :cond_0
    const-string p0, "[ ]"

    :goto_0
    return-object p0
.end method

.method private isPlayerThread()Z
    .locals 2

    .line 1095
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMainHandler:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private synthetic lambda$getBufferedPosition$2()Ljava/lang/Long;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 800
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;->getBufferedPosition()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    .line 804
    :goto_0
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$getDuration$0()Ljava/lang/Long;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 367
    nop

    .line 369
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isLiveStream()Z

    move-result v0

    if-nez v0, :cond_0

    .line 370
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;->getDuration()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    .line 375
    :cond_0
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$init$1(Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;Ljava/lang/String;)V
    .locals 0

    .line 762
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    .line 763
    invoke-direct {p0, p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->createExoPlayer(Ljava/lang/String;)V

    .line 764
    return-void
.end method

.method private synthetic lambda$pause$7()V
    .locals 2

    .line 1012
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    sget-object v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;->PLAY_STATE_PLAYING:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    if-eq v0, v1, :cond_0

    .line 1013
    return-void

    .line 1018
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;->PLAY_STATE_PAUSED:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    .line 1019
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->suspendExoplayer()V

    .line 1020
    return-void
.end method

.method private synthetic lambda$play$6()V
    .locals 2

    .line 996
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    sget-object v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;->PLAY_STATE_PLAYING:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    if-ne v0, v1, :cond_0

    .line 997
    return-void

    .line 1002
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;->PLAY_STATE_PLAYING:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    .line 1003
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->resumeExoplayer()V

    .line 1004
    return-void
.end method

.method private synthetic lambda$release$8()V
    .locals 2

    .line 1066
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1067
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    invoke-interface {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;->removeListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V

    .line 1068
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;->stop()V

    .line 1069
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;->release()V

    .line 1070
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    .line 1071
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    .line 1072
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    .line 1074
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mThread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_1

    .line 1075
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 1076
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mThread:Landroid/os/HandlerThread;

    .line 1078
    :cond_1
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    .line 1079
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    .line 1080
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    .line 1081
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsDemuxerInitDone:Z

    .line 1082
    return-void
.end method

.method private synthetic lambda$resume$5()V
    .locals 2

    .line 979
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    if-nez v0, :cond_0

    .line 980
    return-void

    .line 982
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    sget-object v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;->PLAY_STATE_PLAYING:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    if-ne v0, v1, :cond_1

    .line 986
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->resumeExoplayer()V

    .line 988
    :cond_1
    return-void
.end method

.method private synthetic lambda$seek$3(J)Ljava/lang/Boolean;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 904
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    if-eqz v0, :cond_0

    .line 905
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->resumeExoplayer()V

    .line 915
    :cond_0
    const-wide v0, 0x7fffffffffffffffL

    const/4 v2, 0x0

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 916
    iget-object v4, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRenderers:[Lorg/mozilla/gecko/media/GeckoHlsRendererBase;

    array-length v5, v4

    move v6, v2

    :goto_0
    if-ge v6, v5, :cond_4

    aget-object v7, v4, v6

    .line 917
    iget-object v8, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    if-ne v7, v8, :cond_1

    iget-object v8, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRendererController:Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;

    .line 918
    invoke-virtual {v8}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;->isVideoRendererEnabled()Z

    move-result v8

    if-eqz v8, :cond_1

    iget-object v8, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    .line 919
    invoke-virtual {v8}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->hasVideo()Z

    move-result v8

    if-nez v8, :cond_2

    :cond_1
    iget-object v8, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    if-ne v7, v8, :cond_3

    iget-object v8, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRendererController:Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;

    .line 921
    invoke-virtual {v8}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;->isAudioRendererEnabled()Z

    move-result v8

    if-eqz v8, :cond_3

    iget-object v8, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    .line 922
    invoke-virtual {v8}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->hasAudio()Z

    move-result v8

    if-eqz v8, :cond_3

    .line 924
    :cond_2
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-virtual {v7}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->getFirstSamplePTS()J

    move-result-wide v10

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 916
    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 936
    :cond_4
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    cmp-long v0, v4, v0

    const/4 v1, 0x1

    if-eqz v0, :cond_5

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    const-wide/high16 v6, -0x8000000000000000L

    cmp-long v0, v4, v6

    if-eqz v0, :cond_5

    move v0, v1

    goto :goto_1

    :cond_5
    move v0, v2

    :goto_1
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 937
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    const-wide/16 v4, 0x3e8

    div-long/2addr p1, v4

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    div-long/2addr v6, v4

    sub-long/2addr p1, v6

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;->seekTo(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 946
    nop

    .line 947
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 938
    :catch_0
    move-exception p1

    .line 939
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleasing:Z

    if-eqz p1, :cond_6

    .line 940
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 942
    :cond_6
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    if-eqz p1, :cond_7

    .line 943
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    sget-object p2, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->UNKNOWN:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    invoke-virtual {p2}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->code()I

    move-result p2

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;->onError(I)V

    .line 945
    :cond_7
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$suspend$4()V
    .locals 2

    .line 962
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    if-eqz v0, :cond_0

    .line 963
    return-void

    .line 965
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    sget-object v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;->PLAY_STATE_PLAYING:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    if-eq v0, v1, :cond_1

    .line 969
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->suspendExoplayer()V

    .line 971
    :cond_1
    return-void
.end method

.method private resumeExoplayer()V
    .locals 2

    .line 1037
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 1039
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    if-nez v0, :cond_0

    .line 1040
    return-void

    .line 1042
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    .line 1046
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;->setPlayWhenReady(Z)V

    .line 1047
    return-void
.end method

.method private runOnPlayerThread(Ljava/lang/Runnable;)V
    .locals 1

    .line 1086
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMainHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 1087
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1088
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    .line 1090
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMainHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1092
    :goto_1
    return-void
.end method

.method private suspendExoplayer()V
    .locals 2

    .line 1024
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 1026
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    if-nez v0, :cond_0

    .line 1027
    return-void

    .line 1029
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    .line 1033
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;->setPlayWhenReady(Z)V

    .line 1034
    return-void
.end method


# virtual methods
.method public declared-synchronized addDemuxerWrapperCallbackListener(Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;)V
    .locals 0

    monitor-enter p0

    .line 404
    :try_start_0
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 405
    monitor-exit p0

    return-void

    .line 403
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method protected checkInitDone()V
    .locals 4

    .line 203
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsDemuxerInitDone:Z

    if-eqz v0, :cond_0

    .line 204
    return-void

    .line 206
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 220
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->videoReady()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->audioReady()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 221
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    if-eqz v0, :cond_2

    .line 222
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->hasAudio()Z

    move-result v2

    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {v3}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->hasVideo()Z

    move-result v3

    invoke-interface {v0, v2, v3}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;->onInitialized(ZZ)V

    .line 224
    :cond_2
    iput-boolean v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsDemuxerInitDone:Z

    .line 226
    :cond_3
    return-void
.end method

.method public getAudioInfo(I)Lorg/mozilla/gecko/media/GeckoAudioInfo;
    .locals 11

    .line 859
    monitor-enter p0

    .line 863
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 864
    const-string v0, "GeckoHlsPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "no render to get audio info from. Index : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 865
    monitor-exit p0

    return-object v1

    .line 867
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->hasAudio()Z

    move-result v0

    if-nez v0, :cond_1

    .line 868
    monitor-exit p0

    return-object v1

    .line 870
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object p1

    .line 871
    if-nez p1, :cond_2

    .line 872
    monitor-exit p0

    return-object v1

    .line 874
    :cond_2
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 882
    const-string v0, "audio/raw"

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 884
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, [B

    :goto_0
    move-object v10, v1

    .line 885
    new-instance v2, Lorg/mozilla/gecko/media/GeckoAudioInfo;

    iget v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    iget v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    .line 886
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getDuration()J

    move-result-wide v7

    iget-object v9, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    const/16 v5, 0x10

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v10}, Lorg/mozilla/gecko/media/GeckoAudioInfo;-><init>(IIIIJLjava/lang/String;[B)V

    .line 885
    return-object v2

    .line 874
    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public getBufferedPosition()J
    .locals 2

    .line 796
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->awaitPlayerThread(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getId()I
    .locals 1

    .line 394
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayerId:I

    return v0
.end method

.method public declared-synchronized getNextKeyFrameTime()J
    .locals 2

    monitor-enter p0

    .line 954
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getNextKeyFrameTime()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const-wide v0, 0x7fffffffffffffffL

    :goto_0
    monitor-exit p0

    return-wide v0

    .line 954
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized getNumberOfTracks(Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;)I
    .locals 1

    monitor-enter p0

    .line 814
    :try_start_0
    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->VIDEO:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    if-ne p1, v0, :cond_0

    .line 815
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->getNumOfVideoTracks()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    .line 816
    :cond_0
    :try_start_1
    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->AUDIO:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    if-ne p1, v0, :cond_1

    .line 817
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->getNumOfAudioTracks()I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    .line 819
    :cond_1
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 813
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized getSamples(Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;I)Ljava/util/concurrent/ConcurrentLinkedQueue;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;",
            "I)",
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/mozilla/gecko/media/GeckoHLSSample;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 780
    :try_start_0
    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->VIDEO:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    if-ne p1, v0, :cond_1

    .line 781
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    if-eqz p1, :cond_0

    .line 782
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    invoke-virtual {p1, p2}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getQueuedSamples(I)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object p1

    goto :goto_0

    .line 783
    :cond_0
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 781
    :goto_0
    monitor-exit p0

    return-object p1

    .line 784
    :cond_1
    :try_start_1
    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->AUDIO:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    if-ne p1, v0, :cond_3

    .line 785
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    if-eqz p1, :cond_2

    .line 786
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    invoke-virtual {p1, p2}, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->getQueuedSamples(I)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object p1

    goto :goto_1

    .line 787
    :cond_2
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 785
    :goto_1
    monitor-exit p0

    return-object p1

    .line 789
    :cond_3
    :try_start_2
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object p1

    .line 779
    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public getVideoInfo(I)Lorg/mozilla/gecko/media/GeckoVideoInfo;
    .locals 12

    .line 826
    monitor-enter p0

    .line 830
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 831
    const-string v0, "GeckoHlsPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "no render to get video info from. Index : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 832
    monitor-exit p0

    return-object v1

    .line 834
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->hasVideo()Z

    move-result v0

    if-nez v0, :cond_1

    .line 835
    monitor-exit p0

    return-object v1

    .line 837
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object p1

    .line 838
    if-nez p1, :cond_2

    .line 839
    monitor-exit p0

    return-object v1

    .line 841
    :cond_2
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 842
    new-instance v0, Lorg/mozilla/gecko/media/GeckoVideoInfo;

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    iget v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    iget v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    iget v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    .line 849
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getDuration()J

    move-result-wide v7

    iget-object v9, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v0 .. v11}, Lorg/mozilla/gecko/media/GeckoVideoInfo;-><init>(IIIIIIJLjava/lang/String;[B[B)V

    .line 842
    return-object v0

    .line 841
    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized init(Ljava/lang/String;Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;)V
    .locals 3

    monitor-enter p0

    .line 753
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    :try_start_0
    invoke-static {v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 754
    iget-boolean v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 756
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "GeckoHlsPlayerThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mThread:Landroid/os/HandlerThread;

    .line 757
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 758
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMainHandler:Landroid/os/Handler;

    .line 760
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMainHandler:Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p2, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 765
    monitor-exit p0

    return-void

    .line 752
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public isLiveStream()Z
    .locals 1

    .line 770
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsTimelineStatic:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public declared-synchronized onLoadingChanged(Z)V
    .locals 1

    monitor-enter p0

    .line 410
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 415
    if-nez p1, :cond_1

    .line 416
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    sget-object v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;->PLAY_STATE_PLAYING:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    if-eq p1, v0, :cond_0

    .line 417
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->suspendExoplayer()V

    .line 420
    :cond_0
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mComponentEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->onDataArrived(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 422
    :cond_1
    monitor-exit p0

    return-void

    .line 409
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public onPlaybackParametersChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V
    .locals 0

    .line 452
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result p1

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 461
    return-void
.end method

.method public declared-synchronized onPlayerError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;)V
    .locals 1

    monitor-enter p0

    .line 466
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result p1

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 471
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    .line 472
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleasing:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    .line 473
    monitor-exit p0

    return-void

    .line 475
    :cond_0
    :try_start_1
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    if-eqz p1, :cond_1

    .line 476
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->PLAYER:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->code()I

    move-result v0

    invoke-interface {p1, v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;->onError(I)V

    .line 478
    :cond_1
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    if-eqz p1, :cond_2

    .line 479
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->PLAYER:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->code()I

    move-result v0

    invoke-interface {p1, v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;->onError(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 481
    :cond_2
    monitor-exit p0

    return-void

    .line 465
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized onPlayerStateChanged(ZI)V
    .locals 0

    monitor-enter p0

    .line 427
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result p1

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 432
    const/4 p1, 0x3

    if-ne p2, p1, :cond_0

    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    sget-object p2, Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;->PLAY_STATE_PLAYING:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    if-ne p1, p2, :cond_0

    .line 435
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->resumeExoplayer()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 437
    :cond_0
    monitor-exit p0

    return-void

    .line 426
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public onPositionDiscontinuity(I)V
    .locals 0

    .line 442
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result p1

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 447
    return-void
.end method

.method public declared-synchronized onTimelineChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;I)V
    .locals 9

    monitor-enter p0

    .line 587
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result p2

    invoke-static {p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 595
    new-instance p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-direct {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;-><init>()V

    .line 596
    nop

    .line 597
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    invoke-virtual {p1, v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v0

    iget-boolean v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->isDynamic:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    iput-boolean v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsTimelineStatic:Z

    .line 599
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodCount()I

    move-result v0

    .line 600
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v2

    .line 604
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-direct {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;-><init>()V

    .line 605
    move v4, v1

    :goto_1
    const/4 v5, 0x3

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-ge v4, v6, :cond_2

    .line 606
    invoke-virtual {p1, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 607
    iget-wide v5, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDurationUs:J

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getDurationUs()J

    move-result-wide v7

    cmp-long v5, v5, v7

    if-gez v5, :cond_1

    .line 608
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getDurationUs()J

    move-result-wide v5

    iput-wide v5, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDurationUs:J

    .line 605
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 611
    :cond_2
    nop

    :goto_2
    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-ge v1, v0, :cond_4

    .line 612
    invoke-virtual {p1, v1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    .line 613
    iget-wide v3, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDurationUs:J

    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->getDurationUs()J

    move-result-wide v6

    cmp-long v0, v3, v6

    if-gez v0, :cond_3

    .line 614
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->getDurationUs()J

    move-result-wide v3

    iput-wide v3, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDurationUs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 611
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 629
    :cond_4
    monitor-exit p0

    return-void

    .line 586
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized onTracksChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;)V
    .locals 9

    monitor-enter p0

    .line 487
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result p2

    invoke-static {p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 562
    iget-object p2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->reset()V

    .line 563
    nop

    .line 564
    nop

    .line 565
    const/4 p2, 0x0

    move v0, p2

    move v1, v0

    move v2, v1

    :goto_0
    iget v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    if-ge v0, v3, :cond_3

    .line 566
    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v3

    .line 567
    move v4, p2

    :goto_1
    iget v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    if-ge v4, v5, :cond_2

    .line 568
    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v5

    .line 569
    iget-object v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    if-eqz v6, :cond_1

    .line 570
    iget-object v6, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRendererController:Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;

    invoke-virtual {v6}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;->isVideoRendererEnabled()Z

    move-result v6

    if-eqz v6, :cond_0

    iget-object v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    new-instance v7, Ljava/lang/String;

    const-string/jumbo v8, "video"

    invoke-direct {v7, v8}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    .line 571
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 572
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 573
    :cond_0
    iget-object v6, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRendererController:Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;

    invoke-virtual {v6}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;->isAudioRendererEnabled()Z

    move-result v6

    if-eqz v6, :cond_1

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    new-instance v6, Ljava/lang/String;

    const-string v7, "audio"

    invoke-direct {v6, v7}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    .line 574
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 575
    add-int/lit8 v2, v2, 0x1

    .line 567
    :cond_1
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 565
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 580
    :cond_3
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->updateNumOfVideoTracks(I)V

    .line 581
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->updateNumOfAudioTracks(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 582
    monitor-exit p0

    return-void

    .line 486
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized pause()V
    .locals 1

    monitor-enter p0

    .line 1010
    :try_start_0
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->runOnPlayerThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1021
    monitor-exit p0

    return-void

    .line 1009
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized play()V
    .locals 1

    monitor-enter p0

    .line 994
    :try_start_0
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->runOnPlayerThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1005
    monitor-exit p0

    return-void

    .line 993
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public release()V
    .locals 1

    .line 1056
    monitor-enter p0

    .line 1057
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleasing:Z

    if-eqz v0, :cond_0

    .line 1058
    monitor-exit p0

    return-void

    .line 1060
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleasing:Z

    .line 1062
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1064
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->runOnPlayerThread(Ljava/lang/Runnable;)V

    .line 1083
    return-void

    .line 1062
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized resume()V
    .locals 1

    monitor-enter p0

    .line 977
    :try_start_0
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->runOnPlayerThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 989
    monitor-exit p0

    return-void

    .line 976
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public seek(J)Z
    .locals 1

    .line 892
    monitor-enter p0

    .line 893
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    if-nez v0, :cond_0

    .line 894
    const-string p1, "GeckoHlsPlayer"

    const-string p2, "Seek operation won\'t be performed as no player exists!"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 895
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 897
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 898
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda8;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;J)V

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->awaitPlayerThread(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    .line 897
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized suspend()V
    .locals 1

    monitor-enter p0

    .line 960
    :try_start_0
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda7;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->runOnPlayerThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 972
    monitor-exit p0

    return-void

    .line 959
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
