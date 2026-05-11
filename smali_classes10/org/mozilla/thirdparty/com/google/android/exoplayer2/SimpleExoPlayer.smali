.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;
.source "SimpleExoPlayer.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$AudioComponent;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$VideoComponent;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$TextComponent;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$MetadataComponent;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$Builder;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$VideoListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SimpleExoPlayer"


# instance fields
.field private final analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

.field private audioAttributes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

.field private final audioBecomingNoisyManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioBecomingNoisyManager;

.field private final audioDebugListeners:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private audioDecoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

.field private final audioFocusManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;

.field private audioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private final audioListeners:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;",
            ">;"
        }
    .end annotation
.end field

.field private audioSessionId:I

.field private audioVolume:F

.field private final bandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

.field private cameraMotionListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/spherical/CameraMotionListener;

.field private final componentListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;

.field private currentCues:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;",
            ">;"
        }
    .end annotation
.end field

.field private final eventHandler:Landroid/os/Handler;

.field private hasNotifiedFullWrongThreadWarning:Z

.field private isPriorityTaskManagerRegistered:Z

.field private mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

.field private final metadataOutputs:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;",
            ">;"
        }
    .end annotation
.end field

.field private ownsSurface:Z

.field private final player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

.field private playerReleased:Z

.field private priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

.field protected final renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

.field private surface:Landroid/view/Surface;

.field private surfaceHeight:I

.field private surfaceHolder:Landroid/view/SurfaceHolder;

.field private surfaceWidth:I

.field private final textOutputs:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;",
            ">;"
        }
    .end annotation
.end field

.field private textureView:Landroid/view/TextureView;

.field private final videoDebugListeners:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private videoDecoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

.field private videoDecoderOutputBufferRenderer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;

.field private videoFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private videoFrameMetadataListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameMetadataListener;

.field private final videoListeners:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;",
            ">;"
        }
    .end annotation
.end field

.field private videoScalingMode:I

.field private final wakeLockManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WakeLockManager;

.field private final wifiLockManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WifiLockManager;


# direct methods
.method protected constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;Landroid/os/Looper;)V
    .locals 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .param p3, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p4, "loadControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .param p6, "bandwidthMeter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .param p7, "analyticsCollector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;
    .param p8, "clock"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;
    .param p9, "looper"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;",
            "Landroid/os/Looper;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 418
    .local p5, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    move-object/from16 v7, p6

    move-object/from16 v8, p7

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;-><init>()V

    .line 419
    iput-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->bandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

    .line 420
    iput-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    .line 421
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$1;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->componentListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;

    .line 422
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 423
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 424
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->textOutputs:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 425
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->metadataOutputs:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 426
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoDebugListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 427
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioDebugListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 428
    new-instance v0, Landroid/os/Handler;

    move-object/from16 v9, p9

    invoke-direct {v0, v9}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->eventHandler:Landroid/os/Handler;

    .line 429
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->eventHandler:Landroid/os/Handler;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->componentListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->componentListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->componentListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->componentListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;

    .line 430
    move-object v0, p2

    move-object/from16 v6, p5

    invoke-interface/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;->createRenderers(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    move-result-object v1

    move-object v10, v6

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    .line 439
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioVolume:F

    .line 440
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioSessionId:I

    .line 441
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioAttributes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    .line 442
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoScalingMode:I

    .line 443
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->currentCues:Ljava/util/List;

    .line 446
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    move-object v2, p3

    move-object v3, p4

    move-object/from16 v5, p8

    move-object v4, v7

    move-object v6, v9

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    .line 448
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v8, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->setPlayer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;)V

    .line 449
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->addListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V

    .line 450
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->componentListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->addListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V

    .line 451
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoDebugListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, v8}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    .line 452
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, v8}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    .line 453
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioDebugListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, v8}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    .line 454
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, v8}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    .line 455
    invoke-virtual {p0, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->addMetadataOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;)V

    .line 456
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->eventHandler:Landroid/os/Handler;

    invoke-interface {v7, v0, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;->addEventListener(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter$EventListener;)V

    .line 457
    instance-of v0, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;

    if-eqz v0, :cond_0

    .line 458
    move-object v0, v10

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->eventHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->addListener(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;)V

    .line 460
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioBecomingNoisyManager;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->eventHandler:Landroid/os/Handler;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->componentListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;

    invoke-direct {v0, p1, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioBecomingNoisyManager;-><init>(Landroid/content/Context;Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioBecomingNoisyManager$EventListener;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioBecomingNoisyManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioBecomingNoisyManager;

    .line 462
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->eventHandler:Landroid/os/Handler;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->componentListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;

    invoke-direct {v0, p1, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;-><init>(Landroid/content/Context;Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$PlayerControl;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioFocusManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;

    .line 463
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WakeLockManager;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WakeLockManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->wakeLockManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WakeLockManager;

    .line 464
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WifiLockManager;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WifiLockManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->wifiLockManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WifiLockManager;

    .line 465
    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;Landroid/os/Looper;)V
    .locals 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .param p3, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p4, "loadControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .param p5, "bandwidthMeter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .param p6, "analyticsCollector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;
    .param p7, "clock"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;
    .param p8, "looper"    # Landroid/os/Looper;

    .line 378
    nop

    .line 383
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->getDummyDrmSessionManager()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    move-result-object v5

    .line 378
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;Landroid/os/Looper;)V

    .line 388
    return-void
.end method

.method static synthetic access$1002(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .param p1, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 71
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    return-object p1
.end method

.method static synthetic access$102(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .param p1, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 71
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoDecoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    return-object p1
.end method

.method static synthetic access$1102(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Ljava/util/List;)Ljava/util/List;
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .param p1, "x1"    # Ljava/util/List;

    .line 71
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->currentCues:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$1200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    .line 71
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->textOutputs:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object v0
.end method

.method static synthetic access$1300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    .line 71
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->metadataOutputs:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object v0
.end method

.method static synthetic access$1400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Landroid/view/Surface;Z)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .param p1, "x1"    # Landroid/view/Surface;
    .param p2, "x2"    # Z

    .line 71
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setVideoSurfaceInternal(Landroid/view/Surface;Z)V

    return-void
.end method

.method static synthetic access$1500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;II)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 71
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->maybeNotifySurfaceSizeChanged(II)V

    return-void
.end method

.method static synthetic access$1600(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    .line 71
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->sendVolumeToRenderers()V

    return-void
.end method

.method static synthetic access$1700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;ZI)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .param p1, "x1"    # Z
    .param p2, "x2"    # I

    .line 71
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->updatePlayWhenReady(ZI)V

    return-void
.end method

.method static synthetic access$1800(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    .line 71
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    return-object v0
.end method

.method static synthetic access$1900(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Z
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    .line 71
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->isPriorityTaskManagerRegistered:Z

    return v0
.end method

.method static synthetic access$1902(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Z)Z
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .param p1, "x1"    # Z

    .line 71
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->isPriorityTaskManagerRegistered:Z

    return p1
.end method

.method static synthetic access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    .line 71
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoDebugListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object v0
.end method

.method static synthetic access$2000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    .line 71
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->updateWakeAndWifiLock()V

    return-void
.end method

.method static synthetic access$302(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .param p1, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 71
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    return-object p1
.end method

.method static synthetic access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    .line 71
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object v0
.end method

.method static synthetic access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Landroid/view/Surface;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    .line 71
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->surface:Landroid/view/Surface;

    return-object v0
.end method

.method static synthetic access$602(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .param p1, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 71
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioDecoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    return-object p1
.end method

.method static synthetic access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    .line 71
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioDebugListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object v0
.end method

.method static synthetic access$800(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)I
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    .line 71
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioSessionId:I

    return v0
.end method

.method static synthetic access$802(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;I)I
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .param p1, "x1"    # I

    .line 71
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioSessionId:I

    return p1
.end method

.method static synthetic access$900(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    .line 71
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object v0
.end method

.method private maybeNotifySurfaceSizeChanged(II)V
    .locals 2
    .param p1, "width"    # I
    .param p2, "height"    # I

    .line 1540
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->surfaceWidth:I

    if-ne p1, v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->surfaceHeight:I

    if-eq p2, v0, :cond_1

    .line 1541
    :cond_0
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->surfaceWidth:I

    .line 1542
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->surfaceHeight:I

    .line 1543
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;

    .line 1544
    .local v1, "videoListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;
    invoke-interface {v1, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;->onSurfaceSizeChanged(II)V

    .line 1545
    .end local v1    # "videoListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;
    goto :goto_0

    .line 1547
    :cond_1
    return-void
.end method

.method private removeSurfaceCallbacks()V
    .locals 3

    .line 1483
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->textureView:Landroid/view/TextureView;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1484
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->textureView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getSurfaceTextureListener()Landroid/view/TextureView$SurfaceTextureListener;

    move-result-object v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->componentListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;

    if-eq v0, v2, :cond_0

    .line 1485
    const-string v0, "SimpleExoPlayer"

    const-string v2, "SurfaceTextureListener already unset or replaced."

    invoke-static {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1487
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->textureView:Landroid/view/TextureView;

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 1489
    :goto_0
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->textureView:Landroid/view/TextureView;

    .line 1491
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->surfaceHolder:Landroid/view/SurfaceHolder;

    if-eqz v0, :cond_2

    .line 1492
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->surfaceHolder:Landroid/view/SurfaceHolder;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->componentListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;

    invoke-interface {v0, v2}, Landroid/view/SurfaceHolder;->removeCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 1493
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->surfaceHolder:Landroid/view/SurfaceHolder;

    .line 1495
    :cond_2
    return-void
.end method

.method private sendVolumeToRenderers()V
    .locals 7

    .line 1550
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioVolume:F

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioFocusManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->getVolumeMultiplier()F

    move-result v1

    mul-float/2addr v0, v1

    .line 1551
    .local v0, "scaledVolume":F
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 1552
    .local v4, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getTrackType()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_0

    .line 1553
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v5, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->createMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v5

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v5

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setPayload(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v5

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->send()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    .line 1551
    .end local v4    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1556
    :cond_1
    return-void
.end method

.method private setVideoDecoderOutputBufferRendererInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;)V
    .locals 6
    .param p1, "videoDecoderOutputBufferRenderer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;

    .line 1527
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 1528
    .local v3, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getTrackType()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_0

    .line 1529
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    .line 1530
    invoke-virtual {v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->createMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 1531
    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 1532
    invoke-virtual {v4, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setPayload(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 1533
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->send()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    .line 1527
    .end local v3    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1536
    :cond_1
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoDecoderOutputBufferRenderer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;

    .line 1537
    return-void
.end method

.method private setVideoSurfaceInternal(Landroid/view/Surface;Z)V
    .locals 7
    .param p1, "surface"    # Landroid/view/Surface;
    .param p2, "ownsSurface"    # Z

    .line 1500
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1501
    .local v0, "messages":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;>;"
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 1502
    .local v4, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getTrackType()I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_0

    .line 1503
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    .line 1504
    invoke-virtual {v5, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->createMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v5

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v5

    invoke-virtual {v5, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setPayload(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v5

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->send()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v5

    .line 1503
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1501
    .end local v4    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1507
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->surface:Landroid/view/Surface;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->surface:Landroid/view/Surface;

    if-eq v1, p1, :cond_3

    .line 1510
    :try_start_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    .line 1511
    .local v2, "message":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->blockUntilDelivered()Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1512
    nop

    .end local v2    # "message":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;
    goto :goto_1

    .line 1515
    :cond_2
    goto :goto_2

    .line 1513
    :catch_0
    move-exception v1

    .line 1514
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 1517
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :goto_2
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->ownsSurface:Z

    if-eqz v1, :cond_3

    .line 1518
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->surface:Landroid/view/Surface;

    invoke-virtual {v1}, Landroid/view/Surface;->release()V

    .line 1521
    :cond_3
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->surface:Landroid/view/Surface;

    .line 1522
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->ownsSurface:Z

    .line 1523
    return-void
.end method

.method private updatePlayWhenReady(ZI)V
    .locals 3
    .param p1, "playWhenReady"    # Z
    .param p2, "playerCommand"    # I

    .line 1560
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    const/4 v2, -0x1

    if-eq p2, v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    .line 1563
    .end local p1    # "playWhenReady":Z
    .local v2, "playWhenReady":Z
    :goto_0
    if-eqz v2, :cond_1

    if-eq p2, v1, :cond_1

    .line 1564
    move v0, v1

    goto :goto_1

    .line 1565
    :cond_1
    nop

    :goto_1
    nop

    .line 1566
    .local v0, "playbackSuppressionReason":I
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {p1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->setPlayWhenReady(ZI)V

    .line 1567
    return-void
.end method

.method private updateWakeAndWifiLock()V
    .locals 3

    .line 1581
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->getPlaybackState()I

    move-result v0

    .line 1582
    .local v0, "playbackState":I
    packed-switch v0, :pswitch_data_0

    .line 1594
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    .line 1585
    :pswitch_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->wakeLockManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WakeLockManager;

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->getPlayWhenReady()Z

    move-result v2

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WakeLockManager;->setStayAwake(Z)V

    .line 1586
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->wifiLockManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WifiLockManager;

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->getPlayWhenReady()Z

    move-result v2

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WifiLockManager;->setStayAwake(Z)V

    .line 1587
    goto :goto_0

    .line 1590
    :pswitch_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->wakeLockManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WakeLockManager;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WakeLockManager;->setStayAwake(Z)V

    .line 1591
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->wifiLockManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WifiLockManager;

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WifiLockManager;->setStayAwake(Z)V

    .line 1592
    nop

    .line 1596
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private verifyApplicationThread()V
    .locals 3

    .line 1570
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->getApplicationLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_1

    .line 1571
    nop

    .line 1575
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->hasNotifiedFullWrongThreadWarning:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    .line 1571
    :goto_0
    const-string v1, "SimpleExoPlayer"

    const-string v2, "Player is accessed on the wrong thread. See https://exoplayer.dev/issues/player-accessed-on-wrong-thread"

    invoke-static {v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1576
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->hasNotifiedFullWrongThreadWarning:Z

    .line 1578
    :cond_1
    return-void
.end method


# virtual methods
.method public addAnalyticsListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 786
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 787
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->addListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;)V

    .line 788
    return-void
.end method

.method public addAudioDebugListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1112
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioDebugListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    .line 1113
    return-void
.end method

.method public addAudioListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;

    .line 654
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    .line 655
    return-void
.end method

.method public addListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

    .line 1138
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1139
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->addListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V

    .line 1140
    return-void
.end method

.method public addMetadataOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;

    .line 1029
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->metadataOutputs:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    .line 1030
    return-void
.end method

.method public addTextOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;

    .line 991
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->currentCues:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 992
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->currentCues:Ljava/util/List;

    invoke-interface {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;->onCues(Ljava/util/List;)V

    .line 994
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->textOutputs:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    .line 995
    return-void
.end method

.method public addVideoDebugListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1081
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoDebugListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    .line 1082
    return-void
.end method

.method public addVideoListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;

    .line 889
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    .line 890
    return-void
.end method

.method public clearAuxEffectInfo()V
    .locals 3

    .line 722
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;-><init>(IF)V

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setAuxEffectInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;)V

    .line 723
    return-void
.end method

.method public clearCameraMotionListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/spherical/CameraMotionListener;)V
    .locals 6
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/spherical/CameraMotionListener;

    .line 946
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 947
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->cameraMotionListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/spherical/CameraMotionListener;

    if-eq v0, p1, :cond_0

    .line 948
    return-void

    .line 950
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 951
    .local v3, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getTrackType()I

    move-result v4

    const/4 v5, 0x5

    if-ne v4, v5, :cond_1

    .line 952
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    .line 953
    invoke-virtual {v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->createMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 954
    const/4 v5, 0x7

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 955
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setPayload(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 956
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->send()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    .line 950
    .end local v3    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 959
    :cond_2
    return-void
.end method

.method public clearMetadataOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;)V
    .locals 0
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1059
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->removeMetadataOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;)V

    .line 1060
    return-void
.end method

.method public clearTextOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;)V
    .locals 0
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1024
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->removeTextOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;)V

    .line 1025
    return-void
.end method

.method public clearVideoDecoderOutputBufferRenderer()V
    .locals 1

    .line 638
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 639
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setVideoDecoderOutputBufferRendererInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;)V

    .line 640
    return-void
.end method

.method public clearVideoDecoderOutputBufferRenderer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;)V
    .locals 1
    .param p1, "videoDecoderOutputBufferRenderer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;

    .line 645
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 646
    if-eqz p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoDecoderOutputBufferRenderer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;

    if-ne p1, v0, :cond_0

    .line 648
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->clearVideoDecoderOutputBufferRenderer()V

    .line 650
    :cond_0
    return-void
.end method

.method public clearVideoFrameMetadataListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameMetadataListener;)V
    .locals 6
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameMetadataListener;

    .line 914
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 915
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoFrameMetadataListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameMetadataListener;

    if-eq v0, p1, :cond_0

    .line 916
    return-void

    .line 918
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 919
    .local v3, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getTrackType()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_1

    .line 920
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    .line 921
    invoke-virtual {v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->createMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 922
    const/4 v5, 0x6

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 923
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setPayload(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 924
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->send()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    .line 918
    .end local v3    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 927
    :cond_2
    return-void
.end method

.method public clearVideoListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$VideoListener;)V
    .locals 0
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$VideoListener;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 986
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->removeVideoListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;)V

    .line 987
    return-void
.end method

.method public clearVideoSurface()V
    .locals 2

    .line 521
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 522
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->removeSurfaceCallbacks()V

    .line 523
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setVideoSurfaceInternal(Landroid/view/Surface;Z)V

    .line 524
    invoke-direct {p0, v1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->maybeNotifySurfaceSizeChanged(II)V

    .line 525
    return-void
.end method

.method public clearVideoSurface(Landroid/view/Surface;)V
    .locals 1
    .param p1, "surface"    # Landroid/view/Surface;

    .line 529
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 530
    if-eqz p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->surface:Landroid/view/Surface;

    if-ne p1, v0, :cond_0

    .line 531
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->clearVideoSurface()V

    .line 533
    :cond_0
    return-void
.end method

.method public clearVideoSurfaceHolder(Landroid/view/SurfaceHolder;)V
    .locals 1
    .param p1, "surfaceHolder"    # Landroid/view/SurfaceHolder;

    .line 574
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 575
    if-eqz p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->surfaceHolder:Landroid/view/SurfaceHolder;

    if-ne p1, v0, :cond_0

    .line 576
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setVideoSurfaceHolder(Landroid/view/SurfaceHolder;)V

    .line 578
    :cond_0
    return-void
.end method

.method public clearVideoSurfaceView(Landroid/view/SurfaceView;)V
    .locals 1
    .param p1, "surfaceView"    # Landroid/view/SurfaceView;

    .line 587
    if-nez p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->clearVideoSurfaceHolder(Landroid/view/SurfaceHolder;)V

    .line 588
    return-void
.end method

.method public clearVideoTextureView(Landroid/view/TextureView;)V
    .locals 1
    .param p1, "textureView"    # Landroid/view/TextureView;

    .line 620
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 621
    if-eqz p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->textureView:Landroid/view/TextureView;

    if-ne p1, v0, :cond_0

    .line 622
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setVideoTextureView(Landroid/view/TextureView;)V

    .line 624
    :cond_0
    return-void
.end method

.method public createMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;
    .locals 1
    .param p1, "target"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;

    .line 1324
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1325
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->createMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v0

    return-object v0
.end method

.method public getAnalyticsCollector()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;
    .locals 1

    .line 777
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    return-object v0
.end method

.method public getApplicationLooper()Landroid/os/Looper;
    .locals 1

    .line 1133
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getApplicationLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0
.end method

.method public getAudioAttributes()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;
    .locals 1

    .line 698
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioAttributes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    return-object v0
.end method

.method public getAudioComponent()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$AudioComponent;
    .locals 0

    .line 470
    return-object p0
.end method

.method public getAudioDecoderCounters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;
    .locals 1

    .line 884
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioDecoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    return-object v0
.end method

.method public getAudioFormat()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 1

    .line 872
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    return-object v0
.end method

.method public getAudioSessionId()I
    .locals 1

    .line 703
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioSessionId:I

    return v0
.end method

.method public getAudioStreamType()I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 772
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioAttributes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;->usage:I

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getStreamTypeForAudioUsage(I)I

    move-result v0

    return v0
.end method

.method public getBufferedPosition()J
    .locals 2

    .line 1384
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1385
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getBufferedPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public getContentBufferedPosition()J
    .locals 2

    .line 1420
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1421
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getContentBufferedPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public getContentPosition()J
    .locals 2

    .line 1414
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1415
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getContentPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public getCurrentAdGroupIndex()I
    .locals 1

    .line 1402
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1403
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentAdGroupIndex()I

    move-result v0

    return v0
.end method

.method public getCurrentAdIndexInAdGroup()I
    .locals 1

    .line 1408
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1409
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentAdIndexInAdGroup()I

    move-result v0

    return v0
.end method

.method public getCurrentPeriodIndex()I
    .locals 1

    .line 1360
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1361
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentPeriodIndex()I

    move-result v0

    return v0
.end method

.method public getCurrentPosition()J
    .locals 2

    .line 1378
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1379
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public getCurrentTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .locals 1

    .line 1354
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1355
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .locals 1

    .line 1342
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1343
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentTrackSelections()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;
    .locals 1

    .line 1348
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1349
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentTrackSelections()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentWindowIndex()I
    .locals 1

    .line 1366
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1367
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentWindowIndex()I

    move-result v0

    return v0
.end method

.method public getDuration()J
    .locals 2

    .line 1372
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1373
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getDuration()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMetadataComponent()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$MetadataComponent;
    .locals 0

    .line 488
    return-object p0
.end method

.method public getPlayWhenReady()Z
    .locals 1

    .line 1209
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1210
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getPlayWhenReady()Z

    move-result v0

    return v0
.end method

.method public getPlaybackError()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
    .locals 1

    .line 1165
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1166
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getPlaybackError()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v0

    return-object v0
.end method

.method public getPlaybackLooper()Landroid/os/Looper;
    .locals 1

    .line 1128
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getPlaybackLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0
.end method

.method public getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    .locals 1

    .line 1258
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1259
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v0

    return-object v0
.end method

.method public getPlaybackState()I
    .locals 1

    .line 1151
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1152
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getPlaybackState()I

    move-result v0

    return v0
.end method

.method public getPlaybackSuppressionReason()I
    .locals 1

    .line 1158
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1159
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getPlaybackSuppressionReason()I

    move-result v0

    return v0
.end method

.method public getRendererCount()I
    .locals 1

    .line 1330
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1331
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getRendererCount()I

    move-result v0

    return v0
.end method

.method public getRendererType(I)I
    .locals 1
    .param p1, "index"    # I

    .line 1336
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1337
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getRendererType(I)I

    move-result v0

    return v0
.end method

.method public getRepeatMode()I
    .locals 1

    .line 1215
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1216
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getRepeatMode()I

    move-result v0

    return v0
.end method

.method public getSeekParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;
    .locals 1

    .line 1270
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1271
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getSeekParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    move-result-object v0

    return-object v0
.end method

.method public getShuffleModeEnabled()Z
    .locals 1

    .line 1233
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1234
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getShuffleModeEnabled()Z

    move-result v0

    return v0
.end method

.method public getTextComponent()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$TextComponent;
    .locals 0

    .line 482
    return-object p0
.end method

.method public getTotalBufferedDuration()J
    .locals 2

    .line 1390
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1391
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getTotalBufferedDuration()J

    move-result-wide v0

    return-wide v0
.end method

.method public getVideoComponent()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$VideoComponent;
    .locals 0

    .line 476
    return-object p0
.end method

.method public getVideoDecoderCounters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;
    .locals 1

    .line 878
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoDecoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    return-object v0
.end method

.method public getVideoFormat()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 1

    .line 866
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    return-object v0
.end method

.method public getVideoScalingMode()I
    .locals 1

    .line 516
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoScalingMode:I

    return v0
.end method

.method public getVolume()F
    .locals 1

    .line 741
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioVolume:F

    return v0
.end method

.method public isLoading()Z
    .locals 1

    .line 1239
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1240
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isLoading()Z

    move-result v0

    return v0
.end method

.method public isPlayingAd()Z
    .locals 1

    .line 1396
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1397
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlayingAd()Z

    move-result v0

    return v0
.end method

.method public prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V
    .locals 1
    .param p1, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 1180
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;ZZ)V

    .line 1181
    return-void
.end method

.method public prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;ZZ)V
    .locals 3
    .param p1, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p2, "resetPosition"    # Z
    .param p3, "resetState"    # Z

    .line 1185
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1186
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    if-eqz v0, :cond_0

    .line 1187
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->removeEventListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;)V

    .line 1188
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->resetForNewMediaSource()V

    .line 1190
    :cond_0
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 1191
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->eventHandler:Landroid/os/Handler;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    invoke-interface {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->addEventListener(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;)V

    .line 1192
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->getPlayWhenReady()Z

    move-result v0

    .line 1194
    .local v0, "playWhenReady":Z
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioFocusManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;

    const/4 v2, 0x2

    invoke-virtual {v1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->updateAudioFocus(ZI)I

    move-result v1

    .line 1195
    .local v1, "playerCommand":I
    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->updatePlayWhenReady(ZI)V

    .line 1196
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v2, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;ZZ)V

    .line 1197
    return-void
.end method

.method public release()V
    .locals 4

    .line 1296
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1297
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioBecomingNoisyManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioBecomingNoisyManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioBecomingNoisyManager;->setEnabled(Z)V

    .line 1298
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->wakeLockManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WakeLockManager;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WakeLockManager;->setStayAwake(Z)V

    .line 1299
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->wifiLockManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WifiLockManager;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WifiLockManager;->setStayAwake(Z)V

    .line 1300
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioFocusManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->release()V

    .line 1301
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->release()V

    .line 1302
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->removeSurfaceCallbacks()V

    .line 1303
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->surface:Landroid/view/Surface;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 1304
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->ownsSurface:Z

    if-eqz v0, :cond_0

    .line 1305
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->surface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 1307
    :cond_0
    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->surface:Landroid/view/Surface;

    .line 1309
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    if-eqz v0, :cond_2

    .line 1310
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    invoke-interface {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->removeEventListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;)V

    .line 1311
    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 1313
    :cond_2
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->isPriorityTaskManagerRegistered:Z

    if-eqz v0, :cond_3

    .line 1314
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;->remove(I)V

    .line 1315
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->isPriorityTaskManagerRegistered:Z

    .line 1317
    :cond_3
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->bandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;->removeEventListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter$EventListener;)V

    .line 1318
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->currentCues:Ljava/util/List;

    .line 1319
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->playerReleased:Z

    .line 1320
    return-void
.end method

.method public removeAnalyticsListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 796
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 797
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->removeListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;)V

    .line 798
    return-void
.end method

.method public removeAudioDebugListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1121
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioDebugListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    .line 1122
    return-void
.end method

.method public removeAudioListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;

    .line 659
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    .line 660
    return-void
.end method

.method public removeListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

    .line 1144
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1145
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->removeListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V

    .line 1146
    return-void
.end method

.method public removeMetadataOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;

    .line 1034
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->metadataOutputs:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    .line 1035
    return-void
.end method

.method public removeTextOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;

    .line 999
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->textOutputs:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    .line 1000
    return-void
.end method

.method public removeVideoDebugListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1090
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoDebugListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    .line 1091
    return-void
.end method

.method public removeVideoListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;

    .line 894
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    .line 895
    return-void
.end method

.method public retry()V
    .locals 2

    .line 1171
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1172
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    if-eqz v0, :cond_1

    .line 1173
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->getPlaybackError()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->getPlaybackState()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 1174
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;ZZ)V

    .line 1176
    :cond_1
    return-void
.end method

.method public seekTo(IJ)V
    .locals 1
    .param p1, "windowIndex"    # I
    .param p2, "positionMs"    # J

    .line 1245
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1246
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->notifySeekStarted()V

    .line 1247
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->seekTo(IJ)V

    .line 1248
    return-void
.end method

.method public setAudioAttributes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)V
    .locals 1
    .param p1, "audioAttributes"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    .line 664
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setAudioAttributes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;Z)V

    .line 665
    return-void
.end method

.method public setAudioAttributes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;Z)V
    .locals 6
    .param p1, "audioAttributes"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;
    .param p2, "handleAudioFocus"    # Z

    .line 669
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 670
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->playerReleased:Z

    if-eqz v0, :cond_0

    .line 671
    return-void

    .line 673
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioAttributes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 674
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioAttributes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    .line 675
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 676
    .local v3, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getTrackType()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    .line 677
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    .line 678
    invoke-virtual {v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->createMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 679
    const/4 v5, 0x3

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 680
    invoke-virtual {v4, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setPayload(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 681
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->send()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    .line 675
    .end local v3    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 684
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;

    .line 685
    .local v1, "audioListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;
    invoke-interface {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;->onAudioAttributesChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)V

    .line 686
    .end local v1    # "audioListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;
    goto :goto_1

    .line 689
    :cond_3
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioFocusManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;

    if-eqz p2, :cond_4

    move-object v1, p1

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->setAudioAttributes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)V

    .line 690
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->getPlayWhenReady()Z

    move-result v0

    .line 692
    .local v0, "playWhenReady":Z
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioFocusManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->getPlaybackState()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->updateAudioFocus(ZI)I

    move-result v1

    .line 693
    .local v1, "playerCommand":I
    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->updatePlayWhenReady(ZI)V

    .line 694
    return-void
.end method

.method public setAudioDebugListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;)V
    .locals 2
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1100
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioDebugListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    invoke-static {v1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->retainAll(Ljava/util/Collection;)Z

    .line 1101
    if-eqz p1, :cond_0

    .line 1102
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->addAudioDebugListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;)V

    .line 1104
    :cond_0
    return-void
.end method

.method public setAudioStreamType(I)V
    .locals 3
    .param p1, "streamType"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 758
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getAudioUsageForStreamType(I)I

    move-result v0

    .line 759
    .local v0, "usage":I
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getAudioContentTypeForStreamType(I)I

    move-result v1

    .line 760
    .local v1, "contentType":I
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes$Builder;

    invoke-direct {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes$Builder;-><init>()V

    .line 761
    invoke-virtual {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes$Builder;->setUsage(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes$Builder;->setContentType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes$Builder;->build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    move-result-object v2

    .line 762
    .local v2, "audioAttributes":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;
    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setAudioAttributes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)V

    .line 763
    return-void
.end method

.method public setAuxEffectInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;)V
    .locals 6
    .param p1, "auxEffectInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;

    .line 708
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 709
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 710
    .local v3, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getTrackType()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_0

    .line 711
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    .line 712
    invoke-virtual {v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->createMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 713
    const/4 v5, 0x5

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 714
    invoke-virtual {v4, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setPayload(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 715
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->send()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    .line 709
    .end local v3    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 718
    :cond_1
    return-void
.end method

.method public setCameraMotionListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/spherical/CameraMotionListener;)V
    .locals 6
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/spherical/CameraMotionListener;

    .line 931
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 932
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->cameraMotionListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/spherical/CameraMotionListener;

    .line 933
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 934
    .local v3, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getTrackType()I

    move-result v4

    const/4 v5, 0x5

    if-ne v4, v5, :cond_0

    .line 935
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    .line 936
    invoke-virtual {v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->createMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 937
    const/4 v5, 0x7

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 938
    invoke-virtual {v4, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setPayload(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 939
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->send()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    .line 933
    .end local v3    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 942
    :cond_1
    return-void
.end method

.method public setForegroundMode(Z)V
    .locals 1
    .param p1, "foregroundMode"    # Z

    .line 1276
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->setForegroundMode(Z)V

    .line 1277
    return-void
.end method

.method public setHandleAudioBecomingNoisy(Z)V
    .locals 1
    .param p1, "handleAudioBecomingNoisy"    # Z

    .line 812
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 813
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->playerReleased:Z

    if-eqz v0, :cond_0

    .line 814
    return-void

    .line 816
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioBecomingNoisyManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioBecomingNoisyManager;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioBecomingNoisyManager;->setEnabled(Z)V

    .line 817
    return-void
.end method

.method public setHandleWakeLock(Z)V
    .locals 0
    .param p1, "handleWakeLock"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1443
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setWakeMode(I)V

    .line 1444
    return-void
.end method

.method public setMetadataOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;)V
    .locals 2
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1045
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->metadataOutputs:Ljava/util/concurrent/CopyOnWriteArraySet;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    invoke-static {v1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->retainAll(Ljava/util/Collection;)Z

    .line 1046
    if-eqz p1, :cond_0

    .line 1047
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->addMetadataOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;)V

    .line 1049
    :cond_0
    return-void
.end method

.method public setPlayWhenReady(Z)V
    .locals 2
    .param p1, "playWhenReady"    # Z

    .line 1201
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1203
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioFocusManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->getPlaybackState()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->updateAudioFocus(ZI)I

    move-result v0

    .line 1204
    .local v0, "playerCommand":I
    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->updatePlayWhenReady(ZI)V

    .line 1205
    return-void
.end method

.method public setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V
    .locals 1
    .param p1, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 1252
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1253
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    .line 1254
    return-void
.end method

.method public setPlaybackParams(Landroid/media/PlaybackParams;)V
    .locals 3
    .param p1, "params"    # Landroid/media/PlaybackParams;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 854
    if-eqz p1, :cond_0

    .line 855
    invoke-virtual {p1}, Landroid/media/PlaybackParams;->allowDefaults()Landroid/media/PlaybackParams;

    .line 856
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    invoke-virtual {p1}, Landroid/media/PlaybackParams;->getSpeed()F

    move-result v1

    invoke-virtual {p1}, Landroid/media/PlaybackParams;->getPitch()F

    move-result v2

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;-><init>(FF)V

    .local v0, "playbackParameters":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    goto :goto_0

    .line 858
    .end local v0    # "playbackParameters":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    :cond_0
    const/4 v0, 0x0

    .line 860
    .restart local v0    # "playbackParameters":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    .line 861
    return-void
.end method

.method public setPriorityTaskManager(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;)V
    .locals 2
    .param p1, "priorityTaskManager"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    .line 828
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 829
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 830
    return-void

    .line 832
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->isPriorityTaskManagerRegistered:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 833
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;->remove(I)V

    .line 835
    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 836
    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;->add(I)V

    .line 837
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->isPriorityTaskManagerRegistered:Z

    goto :goto_0

    .line 839
    :cond_2
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->isPriorityTaskManagerRegistered:Z

    .line 841
    :goto_0
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    .line 842
    return-void
.end method

.method public setRepeatMode(I)V
    .locals 1
    .param p1, "repeatMode"    # I

    .line 1221
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1222
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->setRepeatMode(I)V

    .line 1223
    return-void
.end method

.method public setSeekParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)V
    .locals 1
    .param p1, "seekParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 1264
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1265
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->setSeekParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)V

    .line 1266
    return-void
.end method

.method public setShuffleModeEnabled(Z)V
    .locals 1
    .param p1, "shuffleModeEnabled"    # Z

    .line 1227
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1228
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->setShuffleModeEnabled(Z)V

    .line 1229
    return-void
.end method

.method public setTextOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;)V
    .locals 1
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1010
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->textOutputs:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->clear()V

    .line 1011
    if-eqz p1, :cond_0

    .line 1012
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->addTextOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;)V

    .line 1014
    :cond_0
    return-void
.end method

.method public setVideoDebugListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;)V
    .locals 2
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1069
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoDebugListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    invoke-static {v1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->retainAll(Ljava/util/Collection;)Z

    .line 1070
    if-eqz p1, :cond_0

    .line 1071
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->addVideoDebugListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;)V

    .line 1073
    :cond_0
    return-void
.end method

.method public setVideoDecoderOutputBufferRenderer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;)V
    .locals 0
    .param p1, "videoDecoderOutputBufferRenderer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;

    .line 629
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 630
    if-eqz p1, :cond_0

    .line 631
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->clearVideoSurface()V

    .line 633
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setVideoDecoderOutputBufferRendererInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;)V

    .line 634
    return-void
.end method

.method public setVideoFrameMetadataListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameMetadataListener;)V
    .locals 6
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameMetadataListener;

    .line 899
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 900
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoFrameMetadataListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameMetadataListener;

    .line 901
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 902
    .local v3, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getTrackType()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_0

    .line 903
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    .line 904
    invoke-virtual {v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->createMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 905
    const/4 v5, 0x6

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 906
    invoke-virtual {v4, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setPayload(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 907
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->send()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    .line 901
    .end local v3    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 910
    :cond_1
    return-void
.end method

.method public setVideoListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$VideoListener;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$VideoListener;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 970
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->clear()V

    .line 971
    if-eqz p1, :cond_0

    .line 972
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->addVideoListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;)V

    .line 974
    :cond_0
    return-void
.end method

.method public setVideoScalingMode(I)V
    .locals 6
    .param p1, "videoScalingMode"    # I

    .line 501
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 502
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->videoScalingMode:I

    .line 503
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 504
    .local v3, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getTrackType()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_0

    .line 505
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    .line 506
    invoke-virtual {v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->createMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 507
    const/4 v5, 0x4

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 508
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->setPayload(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    move-result-object v4

    .line 509
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->send()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    .line 503
    .end local v3    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 512
    :cond_1
    return-void
.end method

.method public setVideoSurface(Landroid/view/Surface;)V
    .locals 1
    .param p1, "surface"    # Landroid/view/Surface;

    .line 537
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 538
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->removeSurfaceCallbacks()V

    .line 539
    if-eqz p1, :cond_0

    .line 540
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->clearVideoDecoderOutputBufferRenderer()V

    .line 542
    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setVideoSurfaceInternal(Landroid/view/Surface;Z)V

    .line 543
    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    .line 544
    .local v0, "newSurfaceSize":I
    :goto_0
    invoke-direct {p0, v0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->maybeNotifySurfaceSizeChanged(II)V

    .line 545
    return-void
.end method

.method public setVideoSurfaceHolder(Landroid/view/SurfaceHolder;)V
    .locals 4
    .param p1, "surfaceHolder"    # Landroid/view/SurfaceHolder;

    .line 549
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 550
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->removeSurfaceCallbacks()V

    .line 551
    if-eqz p1, :cond_0

    .line 552
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->clearVideoDecoderOutputBufferRenderer()V

    .line 554
    :cond_0
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->surfaceHolder:Landroid/view/SurfaceHolder;

    .line 555
    const/4 v0, 0x0

    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 556
    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setVideoSurfaceInternal(Landroid/view/Surface;Z)V

    .line 557
    invoke-direct {p0, v1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->maybeNotifySurfaceSizeChanged(II)V

    goto :goto_0

    .line 559
    :cond_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->componentListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;

    invoke-interface {p1, v2}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 560
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v2

    .line 561
    .local v2, "surface":Landroid/view/Surface;
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/Surface;->isValid()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 562
    invoke-direct {p0, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setVideoSurfaceInternal(Landroid/view/Surface;Z)V

    .line 563
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    move-result-object v0

    .line 564
    .local v0, "surfaceSize":Landroid/graphics/Rect;
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-direct {p0, v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->maybeNotifySurfaceSizeChanged(II)V

    .line 565
    .end local v0    # "surfaceSize":Landroid/graphics/Rect;
    goto :goto_0

    .line 566
    :cond_2
    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setVideoSurfaceInternal(Landroid/view/Surface;Z)V

    .line 567
    invoke-direct {p0, v1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->maybeNotifySurfaceSizeChanged(II)V

    .line 570
    .end local v2    # "surface":Landroid/view/Surface;
    :goto_0
    return-void
.end method

.method public setVideoSurfaceView(Landroid/view/SurfaceView;)V
    .locals 1
    .param p1, "surfaceView"    # Landroid/view/SurfaceView;

    .line 582
    if-nez p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setVideoSurfaceHolder(Landroid/view/SurfaceHolder;)V

    .line 583
    return-void
.end method

.method public setVideoTextureView(Landroid/view/TextureView;)V
    .locals 5
    .param p1, "textureView"    # Landroid/view/TextureView;

    .line 592
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 593
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->removeSurfaceCallbacks()V

    .line 594
    if-eqz p1, :cond_0

    .line 595
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->clearVideoDecoderOutputBufferRenderer()V

    .line 597
    :cond_0
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->textureView:Landroid/view/TextureView;

    .line 598
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez p1, :cond_1

    .line 599
    invoke-direct {p0, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setVideoSurfaceInternal(Landroid/view/Surface;Z)V

    .line 600
    invoke-direct {p0, v2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->maybeNotifySurfaceSizeChanged(II)V

    goto :goto_1

    .line 602
    :cond_1
    invoke-virtual {p1}, Landroid/view/TextureView;->getSurfaceTextureListener()Landroid/view/TextureView$SurfaceTextureListener;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 603
    const-string v3, "SimpleExoPlayer"

    const-string v4, "Replacing existing SurfaceTextureListener."

    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 605
    :cond_2
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->componentListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;

    invoke-virtual {p1, v3}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 607
    invoke-virtual {p1}, Landroid/view/TextureView;->isAvailable()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {p1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v3

    goto :goto_0

    :cond_3
    move-object v3, v1

    .line 608
    .local v3, "surfaceTexture":Landroid/graphics/SurfaceTexture;
    :goto_0
    if-nez v3, :cond_4

    .line 609
    invoke-direct {p0, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setVideoSurfaceInternal(Landroid/view/Surface;Z)V

    .line 610
    invoke-direct {p0, v2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->maybeNotifySurfaceSizeChanged(II)V

    goto :goto_1

    .line 612
    :cond_4
    new-instance v1, Landroid/view/Surface;

    invoke-direct {v1, v3}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    invoke-direct {p0, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setVideoSurfaceInternal(Landroid/view/Surface;Z)V

    .line 613
    invoke-virtual {p1}, Landroid/view/TextureView;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/TextureView;->getHeight()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->maybeNotifySurfaceSizeChanged(II)V

    .line 616
    .end local v3    # "surfaceTexture":Landroid/graphics/SurfaceTexture;
    :goto_1
    return-void
.end method

.method public setVolume(F)V
    .locals 2
    .param p1, "audioVolume"    # F

    .line 727
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 728
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(FFF)F

    move-result p1

    .line 729
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioVolume:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_0

    .line 730
    return-void

    .line 732
    :cond_0
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioVolume:F

    .line 733
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->sendVolumeToRenderers()V

    .line 734
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;

    .line 735
    .local v1, "audioListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;
    invoke-interface {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;->onVolumeChanged(F)V

    .line 736
    .end local v1    # "audioListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;
    goto :goto_0

    .line 737
    :cond_1
    return-void
.end method

.method public setWakeMode(I)V
    .locals 3
    .param p1, "wakeMode"    # I

    .line 1462
    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 1472
    :pswitch_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->wakeLockManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WakeLockManager;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WakeLockManager;->setEnabled(Z)V

    .line 1473
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->wifiLockManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WifiLockManager;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WifiLockManager;->setEnabled(Z)V

    .line 1474
    goto :goto_0

    .line 1468
    :pswitch_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->wakeLockManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WakeLockManager;

    invoke-virtual {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WakeLockManager;->setEnabled(Z)V

    .line 1469
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->wifiLockManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WifiLockManager;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WifiLockManager;->setEnabled(Z)V

    .line 1470
    goto :goto_0

    .line 1464
    :pswitch_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->wakeLockManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WakeLockManager;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WakeLockManager;->setEnabled(Z)V

    .line 1465
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->wifiLockManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WifiLockManager;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/WifiLockManager;->setEnabled(Z)V

    .line 1466
    nop

    .line 1478
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public stop(Z)V
    .locals 3
    .param p1, "reset"    # Z

    .line 1281
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->verifyApplicationThread()V

    .line 1282
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->audioFocusManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->getPlayWhenReady()Z

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->updateAudioFocus(ZI)I

    .line 1283
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->stop(Z)V

    .line 1284
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    if-eqz v0, :cond_0

    .line 1285
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->removeEventListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;)V

    .line 1286
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->analyticsCollector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->resetForNewMediaSource()V

    .line 1287
    if-eqz p1, :cond_0

    .line 1288
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 1291
    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->currentCues:Ljava/util/List;

    .line 1292
    return-void
.end method
