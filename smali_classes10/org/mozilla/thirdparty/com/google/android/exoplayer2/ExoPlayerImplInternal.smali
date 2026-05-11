.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;
.super Ljava/lang/Object;
.source "ExoPlayerImplInternal.java"

# interfaces
.implements Landroid/os/Handler$Callback;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector$InvalidationListener;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock$PlaybackParameterListener;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Sender;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$MediaSourceRefreshInfo;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;
    }
.end annotation


# static fields
.field private static final ACTIVE_INTERVAL_MS:I = 0xa

.field private static final IDLE_INTERVAL_MS:I = 0x3e8

.field private static final MSG_DO_SOME_WORK:I = 0x2

.field private static final MSG_PERIOD_PREPARED:I = 0x9

.field public static final MSG_PLAYBACK_INFO_CHANGED:I = 0x0

.field public static final MSG_PLAYBACK_PARAMETERS_CHANGED:I = 0x1

.field private static final MSG_PLAYBACK_PARAMETERS_CHANGED_INTERNAL:I = 0x11

.field private static final MSG_PREPARE:I = 0x0

.field private static final MSG_REFRESH_SOURCE_INFO:I = 0x8

.field private static final MSG_RELEASE:I = 0x7

.field private static final MSG_SEEK_TO:I = 0x3

.field private static final MSG_SEND_MESSAGE:I = 0xf

.field private static final MSG_SEND_MESSAGE_TO_TARGET_THREAD:I = 0x10

.field private static final MSG_SET_FOREGROUND_MODE:I = 0xe

.field private static final MSG_SET_PLAYBACK_PARAMETERS:I = 0x4

.field private static final MSG_SET_PLAY_WHEN_READY:I = 0x1

.field private static final MSG_SET_REPEAT_MODE:I = 0xc

.field private static final MSG_SET_SEEK_PARAMETERS:I = 0x5

.field private static final MSG_SET_SHUFFLE_ENABLED:I = 0xd

.field private static final MSG_SOURCE_CONTINUE_LOADING_REQUESTED:I = 0xa

.field private static final MSG_STOP:I = 0x6

.field private static final MSG_TRACK_SELECTION_INVALIDATED:I = 0xb

.field private static final TAG:Ljava/lang/String; = "ExoPlayerImplInternal"


# instance fields
.field private final backBufferDurationUs:J

.field private final bandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

.field private final clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

.field private deliverPendingMessageAtStartPositionRequired:Z

.field private final emptyTrackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

.field private enabledRenderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

.field private final eventHandler:Landroid/os/Handler;

.field private foregroundMode:Z

.field private final handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

.field private final internalPlaybackThread:Landroid/os/HandlerThread;

.field private final loadControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;

.field private final mediaClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;

.field private mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

.field private nextPendingMessageIndex:I

.field private pendingInitialSeekPosition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;

.field private final pendingMessages:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;",
            ">;"
        }
    .end annotation
.end field

.field private pendingPrepareCount:I

.field private final period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

.field private playWhenReady:Z

.field private playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

.field private final playbackInfoUpdate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;

.field private final queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

.field private rebuffering:Z

.field private released:Z

.field private final rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

.field private rendererPositionUs:J

.field private final renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

.field private repeatMode:I

.field private final retainBackBufferFromKeyframe:Z

.field private seekParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

.field private shouldContinueLoading:Z

.field private shuffleModeEnabled:Z

.field private final trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

.field private final window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;


# direct methods
.method public constructor <init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;ZIZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V
    .locals 3
    .param p1, "renderers"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .param p2, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p3, "emptyTrackSelectorResult"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    .param p4, "loadControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .param p5, "bandwidthMeter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .param p6, "playWhenReady"    # Z
    .param p7, "repeatMode"    # I
    .param p8, "shuffleModeEnabled"    # Z
    .param p9, "eventHandler"    # Landroid/os/Handler;
    .param p10, "clock"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 137
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    .line 138
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

    .line 139
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->emptyTrackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 140
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->loadControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;

    .line 141
    iput-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->bandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

    .line 142
    iput-boolean p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playWhenReady:Z

    .line 143
    iput p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->repeatMode:I

    .line 144
    iput-boolean p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->shuffleModeEnabled:Z

    .line 145
    iput-object p9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->eventHandler:Landroid/os/Handler;

    .line 146
    iput-object p10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    .line 147
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    .line 149
    invoke-interface {p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;->getBackBufferDurationUs()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->backBufferDurationUs:J

    .line 150
    invoke-interface {p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;->retainBackBufferFromKeyframe()Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->retainBackBufferFromKeyframe:Z

    .line 152
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->seekParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 153
    nop

    .line 154
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    invoke-static {v0, v1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->createDummy(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 155
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$1;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfoUpdate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;

    .line 156
    array-length v0, p1

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    .line 157
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 158
    aget-object v1, p1, v0

    invoke-interface {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->setIndex(I)V

    .line 159
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    aget-object v2, p1, v0

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getCapabilities()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    move-result-object v2

    aput-object v2, v1, v0

    .line 157
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 161
    .end local v0    # "i":I
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;

    invoke-direct {v0, p0, p10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock$PlaybackParameterListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;

    .line 162
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    .line 163
    const/4 v0, 0x0

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->enabledRenderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    .line 164
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    .line 165
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 166
    invoke-virtual {p2, p0, p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;->init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector$InvalidationListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;)V

    .line 170
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "ExoPlayerImplInternal:Handler"

    const/16 v2, -0x10

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->internalPlaybackThread:Landroid/os/HandlerThread;

    .line 172
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->internalPlaybackThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 173
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->internalPlaybackThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-interface {p10, v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->createHandler(Landroid/os/Looper;Landroid/os/Handler$Callback;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    .line 174
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->deliverPendingMessageAtStartPositionRequired:Z

    .line 175
    return-void
.end method

.method private copyWithNewPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    .locals 9
    .param p1, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p2, "positionUs"    # J
    .param p4, "contentPositionUs"    # J

    .line 1798
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->deliverPendingMessageAtStartPositionRequired:Z

    .line 1799
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 1800
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->getTotalBufferedDurationUs()J

    move-result-wide v7

    .line 1799
    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .end local p1    # "mediaPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .end local p2    # "positionUs":J
    .end local p4    # "contentPositionUs":J
    .local v2, "mediaPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .local v3, "positionUs":J
    .local v5, "contentPositionUs":J
    invoke-virtual/range {v1 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->copyWithNewPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object p1

    return-object p1
.end method

.method private deliverMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;)V
    .locals 4
    .param p1, "message"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1014
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->isCanceled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1015
    return-void

    .line 1018
    :cond_0
    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->getTarget()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;

    move-result-object v1

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->getType()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->getPayload()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;->handleMessage(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1020
    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->markAsProcessed(Z)V

    .line 1021
    nop

    .line 1022
    return-void

    .line 1020
    :catchall_0
    move-exception v1

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->markAsProcessed(Z)V

    .line 1021
    throw v1
.end method

.method private disableRenderer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;)V
    .locals 1
    .param p1, "renderer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1134
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->onRendererDisabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;)V

    .line 1135
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->ensureStopped(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;)V

    .line 1136
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->disable()V

    .line 1137
    return-void
.end method

.method private doSomeWork()V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 564
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->uptimeMillis()J

    move-result-wide v1

    .line 565
    .local v1, "operationStartTimeMs":J
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->updatePeriods()V

    .line 567
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eq v3, v5, :cond_17

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    const/4 v6, 0x4

    if-ne v3, v6, :cond_0

    goto/16 :goto_c

    .line 574
    :cond_0
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v3

    .line 575
    .local v3, "playingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    const-wide/16 v7, 0xa

    if-nez v3, :cond_1

    .line 577
    invoke-direct {v0, v1, v2, v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->scheduleNextWork(JJ)V

    .line 578
    return-void

    .line 581
    :cond_1
    const-string v9, "doSomeWork"

    invoke-static {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->beginSection(Ljava/lang/String;)V

    .line 583
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->updatePlaybackPositions()V

    .line 585
    const/4 v9, 0x1

    .line 586
    .local v9, "renderersEnded":Z
    const/4 v10, 0x1

    .line 587
    .local v10, "renderersAllowPlayback":Z
    iget-boolean v11, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    const-wide/16 v12, 0x3e8

    if-eqz v11, :cond_b

    .line 588
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v15

    mul-long v14, v15, v12

    .line 589
    .local v14, "rendererPositionElapsedRealtimeUs":J
    iget-object v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v12, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    iget-wide v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->backBufferDurationUs:J

    sub-long/2addr v12, v7

    iget-boolean v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->retainBackBufferFromKeyframe:Z

    invoke-interface {v5, v12, v13, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->discardBuffer(JZ)V

    .line 591
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v7, v7

    if-ge v5, v7, :cond_a

    .line 592
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    aget-object v7, v7, v5

    .line 593
    .local v7, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-interface {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getState()I

    move-result v8

    if-nez v8, :cond_2

    .line 594
    goto :goto_7

    .line 599
    :cond_2
    iget-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererPositionUs:J

    invoke-interface {v7, v11, v12, v14, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->render(JJ)V

    .line 600
    if-eqz v9, :cond_3

    invoke-interface {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->isEnded()Z

    move-result v8

    if-eqz v8, :cond_3

    const/4 v8, 0x1

    goto :goto_1

    :cond_3
    const/4 v8, 0x0

    :goto_1
    move v9, v8

    .line 606
    iget-object v8, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    aget-object v8, v8, v5

    invoke-interface {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getStream()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    move-result-object v11

    if-eq v8, v11, :cond_4

    const/4 v8, 0x1

    goto :goto_2

    :cond_4
    const/4 v8, 0x0

    .line 607
    .local v8, "isReadingAhead":Z
    :goto_2
    if-nez v8, :cond_5

    .line 609
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v11

    if-eqz v11, :cond_5

    .line 610
    invoke-interface {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->hasReadStreamToEnd()Z

    move-result v11

    if-eqz v11, :cond_5

    const/4 v11, 0x1

    goto :goto_3

    :cond_5
    const/4 v11, 0x0

    .line 611
    .local v11, "isWaitingForNextStream":Z
    :goto_3
    if-nez v8, :cond_7

    if-nez v11, :cond_7

    .line 612
    invoke-interface {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->isReady()Z

    move-result v12

    if-nez v12, :cond_7

    invoke-interface {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->isEnded()Z

    move-result v12

    if-eqz v12, :cond_6

    goto :goto_4

    :cond_6
    const/4 v12, 0x0

    goto :goto_5

    :cond_7
    :goto_4
    const/4 v12, 0x1

    .line 613
    .local v12, "allowsPlayback":Z
    :goto_5
    if-eqz v10, :cond_8

    if-eqz v12, :cond_8

    const/4 v13, 0x1

    goto :goto_6

    :cond_8
    const/4 v13, 0x0

    .line 614
    .end local v10    # "renderersAllowPlayback":Z
    .local v13, "renderersAllowPlayback":Z
    :goto_6
    if-nez v12, :cond_9

    .line 615
    invoke-interface {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->maybeThrowStreamError()V

    .line 591
    .end local v7    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .end local v8    # "isReadingAhead":Z
    .end local v11    # "isWaitingForNextStream":Z
    .end local v12    # "allowsPlayback":Z
    :cond_9
    move v10, v13

    .end local v13    # "renderersAllowPlayback":Z
    .restart local v10    # "renderersAllowPlayback":Z
    :goto_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 618
    .end local v5    # "i":I
    .end local v14    # "rendererPositionElapsedRealtimeUs":J
    :cond_a
    goto :goto_8

    .line 619
    :cond_b
    iget-object v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->maybeThrowPrepareError()V

    .line 622
    :goto_8
    iget-object v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    .line 623
    .local v7, "playingPeriodDurationUs":J
    const/4 v5, 0x3

    if-eqz v9, :cond_d

    iget-boolean v11, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    if-eqz v11, :cond_d

    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v11, v7, v11

    if-eqz v11, :cond_c

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v11, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    cmp-long v11, v7, v11

    if-gtz v11, :cond_d

    :cond_c
    iget-object v11, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-boolean v11, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isFinal:Z

    if-eqz v11, :cond_d

    .line 628
    invoke-direct {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setState(I)V

    .line 629
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->stopRenderers()V

    goto :goto_9

    .line 630
    :cond_d
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v11, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    if-ne v11, v4, :cond_e

    .line 631
    invoke-direct {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->shouldTransitionToReadyState(Z)Z

    move-result v11

    if-eqz v11, :cond_e

    .line 632
    invoke-direct {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setState(I)V

    .line 633
    iget-boolean v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playWhenReady:Z

    if-eqz v11, :cond_11

    .line 634
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->startRenderers()V

    goto :goto_9

    .line 636
    :cond_e
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v11, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    if-ne v11, v5, :cond_11

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->enabledRenderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v11, v11

    if-nez v11, :cond_f

    .line 637
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->isTimelineReady()Z

    move-result v11

    if-eqz v11, :cond_10

    goto :goto_9

    :cond_f
    if-nez v10, :cond_11

    .line 638
    :cond_10
    iget-boolean v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playWhenReady:Z

    iput-boolean v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rebuffering:Z

    .line 639
    invoke-direct {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setState(I)V

    .line 640
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->stopRenderers()V

    .line 643
    :cond_11
    :goto_9
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v11, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    if-ne v11, v4, :cond_12

    .line 644
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->enabledRenderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v12, v11

    const/4 v14, 0x0

    :goto_a
    if-ge v14, v12, :cond_12

    aget-object v13, v11, v14

    .line 645
    .local v13, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-interface {v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->maybeThrowStreamError()V

    .line 644
    .end local v13    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    add-int/lit8 v14, v14, 0x1

    goto :goto_a

    .line 649
    :cond_12
    iget-boolean v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playWhenReady:Z

    if-eqz v11, :cond_13

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v11, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    if-eq v11, v5, :cond_14

    :cond_13
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    if-ne v5, v4, :cond_15

    .line 651
    :cond_14
    const-wide/16 v4, 0xa

    invoke-direct {v0, v1, v2, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->scheduleNextWork(JJ)V

    goto :goto_b

    .line 652
    :cond_15
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->enabledRenderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v5, v5

    if-eqz v5, :cond_16

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    if-eq v5, v6, :cond_16

    .line 653
    const-wide/16 v4, 0x3e8

    invoke-direct {v0, v1, v2, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->scheduleNextWork(JJ)V

    goto :goto_b

    .line 655
    :cond_16
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    invoke-interface {v5, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->removeMessages(I)V

    .line 658
    :goto_b
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->endSection()V

    .line 659
    return-void

    .line 570
    .end local v3    # "playingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .end local v7    # "playingPeriodDurationUs":J
    .end local v9    # "renderersEnded":Z
    .end local v10    # "renderersAllowPlayback":Z
    :cond_17
    :goto_c
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    invoke-interface {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->removeMessages(I)V

    .line 571
    return-void
.end method

.method private enableRenderer(IZI)V
    .locals 13
    .param p1, "rendererIndex"    # I
    .param p2, "wasRendererEnabled"    # Z
    .param p3, "enabledRendererIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1858
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1859
    .local v0, "playingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    aget-object v2, v1, p1

    .line 1860
    .local v2, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->enabledRenderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    aput-object v2, v1, p3

    .line 1861
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getState()I

    move-result v1

    if-nez v1, :cond_2

    .line 1862
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackSelectorResult()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object v1

    .line 1863
    .local v1, "trackSelectorResult":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->rendererConfigurations:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    aget-object v3, v3, p1

    .line 1865
    .local v3, "rendererConfiguration":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    invoke-virtual {v4, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v11

    .line 1866
    .local v11, "newSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    invoke-static {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->getFormats(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v4

    .line 1868
    .local v4, "formats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playWhenReady:Z

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_0

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    const/4 v8, 0x3

    if-ne v5, v8, :cond_0

    move v5, v6

    goto :goto_0

    :cond_0
    move v5, v7

    :goto_0
    move v12, v5

    .line 1870
    .local v12, "playing":Z
    if-nez p2, :cond_1

    if-eqz v12, :cond_1

    move v8, v6

    goto :goto_1

    :cond_1
    move v8, v7

    .line 1872
    .local v8, "joining":Z
    :goto_1
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    aget-object v5, v5, p1

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererPositionUs:J

    .line 1878
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getRendererOffset()J

    move-result-wide v9

    .line 1872
    invoke-interface/range {v2 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->enable(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;JZJ)V

    .line 1879
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;

    invoke-virtual {v5, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->onRendererEnabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;)V

    .line 1881
    if-eqz v12, :cond_2

    .line 1882
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->start()V

    .line 1885
    .end local v1    # "trackSelectorResult":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    .end local v3    # "rendererConfiguration":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;
    .end local v4    # "formats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v8    # "joining":Z
    .end local v11    # "newSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .end local v12    # "playing":Z
    :cond_2
    return-void
.end method

.method private enableRenderers([ZI)V
    .locals 5
    .param p1, "rendererWasEnabledFlags"    # [Z
    .param p2, "totalEnabledRendererCount"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1837
    new-array v0, p2, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->enabledRenderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    .line 1838
    const/4 v0, 0x0

    .line 1839
    .local v0, "enabledRendererCount":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackSelectorResult()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object v1

    .line 1842
    .local v1, "trackSelectorResult":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 1843
    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z

    move-result v3

    if-nez v3, :cond_0

    .line 1844
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    aget-object v3, v3, v2

    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->reset()V

    .line 1842
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1848
    .end local v2    # "i":I
    :cond_1
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_1
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v3, v3

    if-ge v2, v3, :cond_3

    .line 1849
    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1850
    aget-boolean v3, p1, v2

    add-int/lit8 v4, v0, 0x1

    .end local v0    # "enabledRendererCount":I
    .local v4, "enabledRendererCount":I
    invoke-direct {p0, v2, v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->enableRenderer(IZI)V

    move v0, v4

    .line 1848
    .end local v4    # "enabledRendererCount":I
    .restart local v0    # "enabledRendererCount":I
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1853
    .end local v2    # "i":I
    :cond_3
    return-void
.end method

.method private ensureStopped(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;)V
    .locals 2
    .param p1, "renderer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1128
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 1129
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->stop()V

    .line 1131
    :cond_0
    return-void
.end method

.method private getExoPlaybackExceptionMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;)Ljava/lang/String;
    .locals 3
    .param p1, "e"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    .line 415
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->type:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 416
    const-string v0, "Playback error."

    return-object v0

    .line 418
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Renderer error: index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->rendererIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->rendererIndex:I

    aget-object v1, v1, v2

    .line 421
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getTrackType()I

    move-result v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getTrackTypeString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", format="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->rendererFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", rendererSupport="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->rendererFormatSupport:I

    .line 425
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->getFormatSupportString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 418
    return-object v0
.end method

.method private static getFormats(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 4
    .param p0, "newSelection"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 1942
    if-eqz p0, :cond_0

    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->length()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1943
    .local v0, "length":I
    :goto_0
    new-array v1, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1944
    .local v1, "formats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-ge v2, v0, :cond_1

    .line 1945
    invoke-interface {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v3

    aput-object v3, v1, v2

    .line 1944
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1947
    .end local v2    # "i":I
    :cond_1
    return-object v1
.end method

.method private getMaxRendererReadPositionUs()J
    .locals 9

    .line 1385
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getReadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1386
    .local v0, "readingHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    if-nez v0, :cond_0

    .line 1387
    const-wide/16 v1, 0x0

    return-wide v1

    .line 1389
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getRendererOffset()J

    move-result-wide v1

    .line 1390
    .local v1, "maxReadPositionUs":J
    iget-boolean v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    if-nez v3, :cond_1

    .line 1391
    return-wide v1

    .line 1393
    :cond_1
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v4, v4

    if-ge v3, v4, :cond_5

    .line 1394
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    aget-object v4, v4, v3

    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getState()I

    move-result v4

    if-eqz v4, :cond_4

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    aget-object v4, v4, v3

    .line 1395
    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getStream()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    move-result-object v4

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    aget-object v5, v5, v3

    if-eq v4, v5, :cond_2

    .line 1397
    goto :goto_1

    .line 1399
    :cond_2
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    aget-object v4, v4, v3

    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getReadingPositionUs()J

    move-result-wide v4

    .line 1400
    .local v4, "readingPositionUs":J
    const-wide/high16 v6, -0x8000000000000000L

    cmp-long v8, v4, v6

    if-nez v8, :cond_3

    .line 1401
    return-wide v6

    .line 1403
    :cond_3
    invoke-static {v4, v5, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    .line 1393
    .end local v4    # "readingPositionUs":J
    :cond_4
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1406
    .end local v3    # "i":I
    :cond_5
    return-wide v1
.end method

.method private getPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;IJ)Landroid/util/Pair;
    .locals 6
    .param p1, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .param p2, "windowIndex"    # I
    .param p3, "windowPositionUs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;",
            "IJ)",
            "Landroid/util/Pair<",
            "Ljava/lang/Object;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1515
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-object v0, p1

    move v3, p2

    move-wide v4, p3

    .end local p1    # "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .end local p2    # "windowIndex":I
    .end local p3    # "windowPositionUs":J
    .local v0, "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .local v3, "windowIndex":I
    .local v4, "windowPositionUs":J
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;IJ)Landroid/util/Pair;

    move-result-object p1

    return-object p1
.end method

.method private getTotalBufferedDurationUs()J
    .locals 2

    .line 1911
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->bufferedPositionUs:J

    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->getTotalBufferedDurationUs(J)J

    move-result-wide v0

    return-wide v0
.end method

.method private getTotalBufferedDurationUs(J)J
    .locals 5
    .param p1, "bufferedPositionInLoadingPeriodUs"    # J

    .line 1915
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getLoadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1916
    .local v0, "loadingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    .line 1917
    return-wide v1

    .line 1919
    :cond_0
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererPositionUs:J

    .line 1920
    invoke-virtual {v0, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->toPeriodTime(J)J

    move-result-wide v3

    sub-long v3, p1, v3

    .line 1921
    .local v3, "totalBufferedDurationUs":J
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    return-wide v1
.end method

.method private handleContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 3
    .param p1, "mediaPeriod"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 1734
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->isLoading(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1736
    return-void

    .line 1738
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererPositionUs:J

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reevaluateBuffer(J)V

    .line 1739
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->maybeContinueLoading()V

    .line 1740
    return-void
.end method

.method private handleLoadingMediaPeriodChanged(Z)V
    .locals 6
    .param p1, "loadingTrackSelectionChanged"    # Z

    .line 1888
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getLoadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1890
    .local v0, "loadingMediaPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    if-nez v0, :cond_0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 1891
    .local v1, "loadingMediaPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 1892
    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    .line 1893
    .local v2, "loadingMediaPeriodChanged":Z
    if-eqz v2, :cond_1

    .line 1894
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    invoke-virtual {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->copyWithLoadingMediaPeriodId(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v3

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 1896
    :cond_1
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 1897
    if-nez v0, :cond_2

    .line 1898
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    goto :goto_1

    .line 1899
    :cond_2
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getBufferedPositionUs()J

    move-result-wide v4

    :goto_1
    iput-wide v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->bufferedPositionUs:J

    .line 1900
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->getTotalBufferedDurationUs()J

    move-result-wide v4

    iput-wide v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->totalBufferedDurationUs:J

    .line 1901
    if-nez v2, :cond_3

    if-eqz p1, :cond_4

    :cond_3
    if-eqz v0, :cond_4

    iget-boolean v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    if-eqz v3, :cond_4

    .line 1904
    nop

    .line 1905
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v3

    .line 1906
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackSelectorResult()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object v4

    .line 1904
    invoke-direct {p0, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->updateLoadControlTrackSelection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)V

    .line 1908
    :cond_4
    return-void
.end method

.method private handlePeriodPrepared(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 3
    .param p1, "mediaPeriod"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1716
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->isLoading(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1718
    return-void

    .line 1720
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getLoadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1721
    .local v0, "loadingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;

    .line 1722
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v1

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->speed:F

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 1721
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->handlePrepared(FLorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    .line 1723
    nop

    .line 1724
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v1

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackSelectorResult()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object v2

    .line 1723
    invoke-direct {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->updateLoadControlTrackSelection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)V

    .line 1725
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 1727
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    invoke-direct {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resetRendererPosition(J)V

    .line 1728
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->updatePlayingPeriodRenderers(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)V

    .line 1730
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->maybeContinueLoading()V

    .line 1731
    return-void
.end method

.method private handlePlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;Z)V
    .locals 5
    .param p1, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    .param p2, "acknowledgeCommand"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1745
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->eventHandler:Landroid/os/Handler;

    .line 1747
    nop

    .line 1746
    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p2, v2, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 1748
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 1749
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->speed:F

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->updateTrackSelectionPlaybackSpeed(F)V

    .line 1750
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v1, v0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 1751
    .local v3, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    if-eqz v3, :cond_0

    .line 1752
    iget v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->speed:F

    invoke-interface {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->setOperatingRate(F)V

    .line 1750
    .end local v3    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1755
    :cond_1
    return-void
.end method

.method private handleSourceInfoRefreshEndedPlayback()V
    .locals 7

    .line 1410
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 1411
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setState(I)V

    .line 1414
    :cond_0
    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resetInternal(ZZZZZ)V

    .line 1420
    return-void
.end method

.method private handleSourceInfoRefreshed(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$MediaSourceRefreshInfo;)V
    .locals 16
    .param p1, "sourceRefreshInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$MediaSourceRefreshInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1292
    move-object/from16 v0, p0

    move-object/from16 v6, p1

    iget-object v1, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$MediaSourceRefreshInfo;->source:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    if-eq v1, v2, :cond_0

    .line 1294
    return-void

    .line 1296
    :cond_0
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfoUpdate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingPrepareCount:I

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;->incrementPendingOperationAcks(I)V

    .line 1297
    const/4 v7, 0x0

    iput v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingPrepareCount:I

    .line 1299
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 1300
    .local v8, "oldTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    iget-object v9, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$MediaSourceRefreshInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 1301
    .local v9, "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v1, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->setTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    .line 1302
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    invoke-virtual {v1, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->copyWithTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v1

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 1303
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resolvePendingMessagePositions()V

    .line 1305
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 1307
    .local v1, "newPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v2

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    if-eqz v2, :cond_1

    iget-wide v2, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    goto :goto_0

    :cond_1
    iget-wide v2, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    :goto_0
    move-wide v10, v2

    .line 1308
    .local v10, "oldContentPositionUs":J
    nop

    .line 1309
    .local v2, "newContentPositionUs":J
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingInitialSeekPosition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;

    if-eqz v4, :cond_3

    .line 1311
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingInitialSeekPosition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;

    .line 1312
    const/4 v5, 0x1

    invoke-direct {v0, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resolveSeekPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;Z)Landroid/util/Pair;

    move-result-object v4

    .line 1313
    .local v4, "periodPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    const/4 v5, 0x0

    iput-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingInitialSeekPosition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;

    .line 1314
    if-nez v4, :cond_2

    .line 1317
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handleSourceInfoRefreshEndedPlayback()V

    .line 1318
    return-void

    .line 1320
    :cond_2
    iget-object v5, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 1321
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    iget-object v12, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v5, v12, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->resolveMediaPeriodIdForAds(Ljava/lang/Object;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object v1

    .line 1322
    .end local v4    # "periodPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    move-wide v4, v2

    goto/16 :goto_1

    :cond_3
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v12, v10, v4

    if-nez v12, :cond_5

    invoke-virtual {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_5

    .line 1324
    iget-boolean v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->shuffleModeEnabled:Z

    .line 1326
    invoke-virtual {v9, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getFirstWindowIndex(Z)I

    move-result v12

    .line 1325
    invoke-direct {v0, v9, v12, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->getPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;IJ)Landroid/util/Pair;

    move-result-object v4

    .line 1327
    .local v4, "defaultPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    iget-object v12, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object v13, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v13, Ljava/lang/Long;

    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    invoke-virtual {v5, v12, v13, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->resolveMediaPeriodIdForAds(Ljava/lang/Object;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object v1

    .line 1328
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v5

    if-nez v5, :cond_4

    .line 1330
    iget-object v5, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 1332
    .end local v4    # "defaultPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    :cond_4
    move-wide v4, v2

    goto :goto_1

    :cond_5
    iget-object v12, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-virtual {v9, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v12

    const/4 v13, -0x1

    if-ne v12, v13, :cond_7

    .line 1335
    iget-object v12, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-direct {v0, v12, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resolveSubsequentPeriod(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Ljava/lang/Object;

    move-result-object v12

    .line 1336
    .local v12, "newPeriodUid":Ljava/lang/Object;
    if-nez v12, :cond_6

    .line 1338
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handleSourceInfoRefreshEndedPlayback()V

    .line 1339
    return-void

    .line 1342
    :cond_6
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 1344
    invoke-virtual {v9, v12, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v13

    iget v13, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    .line 1343
    invoke-direct {v0, v9, v13, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->getPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;IJ)Landroid/util/Pair;

    move-result-object v4

    .line 1345
    .restart local v4    # "defaultPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    iget-object v5, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 1346
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    iget-object v13, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v5, v13, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->resolveMediaPeriodIdForAds(Ljava/lang/Object;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object v1

    .line 1347
    .end local v4    # "defaultPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    .end local v12    # "newPeriodUid":Ljava/lang/Object;
    move-wide v4, v2

    goto :goto_1

    .line 1349
    :cond_7
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    .line 1350
    invoke-virtual {v4, v5, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->resolveMediaPeriodIdForAds(Ljava/lang/Object;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object v1

    .line 1351
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v4

    if-nez v4, :cond_8

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v4

    if-nez v4, :cond_8

    .line 1355
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-wide v4, v2

    goto :goto_1

    .line 1359
    :cond_8
    move-wide v4, v2

    .end local v2    # "newContentPositionUs":J
    .local v4, "newContentPositionUs":J
    :goto_1
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    cmp-long v2, v10, v4

    if-nez v2, :cond_9

    .line 1361
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    iget-wide v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererPositionUs:J

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->getMaxRendererReadPositionUs()J

    move-result-wide v14

    invoke-virtual {v2, v12, v13, v14, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->updateQueuedPeriods(JJ)Z

    move-result v2

    if-nez v2, :cond_e

    .line 1362
    invoke-direct {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->seekToCurrentPosition(Z)V

    goto :goto_5

    .line 1366
    :cond_9
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v2

    .line 1367
    .local v2, "periodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    if-eqz v2, :cond_c

    .line 1369
    :cond_a
    :goto_2
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v3

    if-eqz v3, :cond_b

    .line 1370
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v2

    .line 1371
    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 1372
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    iget-object v12, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    invoke-virtual {v3, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getUpdatedMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v3

    iput-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    goto :goto_2

    .line 1369
    :cond_b
    move-object v12, v2

    goto :goto_3

    .line 1367
    :cond_c
    move-object v12, v2

    .line 1377
    .end local v2    # "periodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .local v12, "periodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    :goto_3
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v2

    if-eqz v2, :cond_d

    const-wide/16 v2, 0x0

    goto :goto_4

    :cond_d
    move-wide v2, v4

    :goto_4
    move-wide v13, v2

    .line 1378
    .local v13, "newPositionUs":J
    invoke-direct {v0, v1, v13, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->seekToPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;J)J

    move-result-wide v2

    .line 1379
    .local v2, "seekedToPositionUs":J
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->copyWithNewPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v15

    iput-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 1381
    .end local v2    # "seekedToPositionUs":J
    .end local v12    # "periodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .end local v13    # "newPositionUs":J
    :cond_e
    :goto_5
    invoke-direct {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handleLoadingMediaPeriodChanged(Z)V

    .line 1382
    return-void
.end method

.method private hasReadingPeriodFinishedReading()Z
    .locals 6

    .line 1691
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getReadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1692
    .local v0, "readingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 1693
    return v2

    .line 1695
    :cond_0
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v3, v3

    if-ge v1, v3, :cond_3

    .line 1696
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    aget-object v3, v3, v1

    .line 1697
    .local v3, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    aget-object v4, v4, v1

    .line 1698
    .local v4, "sampleStream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getStream()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    move-result-object v5

    if-ne v5, v4, :cond_2

    if-eqz v4, :cond_1

    .line 1699
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->hasReadStreamToEnd()Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    .line 1695
    .end local v3    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .end local v4    # "sampleStream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1701
    .restart local v3    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .restart local v4    # "sampleStream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    :cond_2
    :goto_1
    return v2

    .line 1704
    .end local v1    # "i":I
    .end local v3    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .end local v4    # "sampleStream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    :cond_3
    const/4 v1, 0x1

    return v1
.end method

.method private isLoadingPossible()Z
    .locals 6

    .line 1776
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getLoadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1777
    .local v0, "loadingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1778
    return v1

    .line 1780
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNextLoadPositionUs()J

    move-result-wide v2

    .line 1781
    .local v2, "nextLoadPositionUs":J
    const-wide/high16 v4, -0x8000000000000000L

    cmp-long v4, v2, v4

    if-nez v4, :cond_1

    .line 1782
    return v1

    .line 1784
    :cond_1
    const/4 v1, 0x1

    return v1
.end method

.method private isTimelineReady()Z
    .locals 5

    .line 1270
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1271
    .local v0, "playingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    .line 1272
    .local v1, "playingPeriodDurationUs":J
    iget-boolean v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    if-eqz v3, :cond_1

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v3, v1, v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    cmp-long v3, v3, v1

    if-gez v3, :cond_1

    :cond_0
    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    return v3
.end method

.method private maybeContinueLoading()V
    .locals 3

    .line 1758
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->shouldContinueLoading()Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->shouldContinueLoading:Z

    .line 1759
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->shouldContinueLoading:Z

    if-eqz v0, :cond_0

    .line 1760
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getLoadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererPositionUs:J

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->continueLoading(J)V

    .line 1762
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->updateIsLoading()V

    .line 1763
    return-void
.end method

.method private maybeNotifyPlaybackInfoChanged()V
    .locals 5

    .line 435
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfoUpdate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;->hasPendingUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 436
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->eventHandler:Landroid/os/Handler;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfoUpdate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;

    .line 439
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;)I

    move-result v1

    .line 440
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfoUpdate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 441
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfoUpdate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;)I

    move-result v2

    goto :goto_0

    .line 442
    :cond_0
    const/4 v2, -0x1

    :goto_0
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 437
    const/4 v4, 0x0

    invoke-virtual {v0, v4, v1, v2, v3}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 444
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 445
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfoUpdate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;->reset(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;)V

    .line 447
    :cond_1
    return-void
.end method

.method private maybeThrowSourceInfoRefreshError()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1278
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getLoadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1279
    .local v0, "loadingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    if-eqz v0, :cond_1

    .line 1281
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->enabledRenderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 1282
    .local v4, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->hasReadStreamToEnd()Z

    move-result v5

    if-nez v5, :cond_0

    .line 1283
    return-void

    .line 1281
    .end local v4    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1287
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->maybeThrowSourceInfoRefreshError()V

    .line 1288
    return-void
.end method

.method private maybeTriggerPendingMessages(JJ)V
    .locals 6
    .param p1, "oldPeriodPositionUs"    # J
    .param p3, "newPeriodPositionUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1066
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_b

    .line 1071
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->startPositionUs:J

    cmp-long v0, v0, p1

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->deliverPendingMessageAtStartPositionRequired:Z

    if-eqz v0, :cond_1

    .line 1073
    const-wide/16 v0, 0x1

    sub-long/2addr p1, v0

    .line 1075
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->deliverPendingMessageAtStartPositionRequired:Z

    .line 1078
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    .line 1079
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v0

    .line 1081
    .local v0, "currentPeriodIndex":I
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    const/4 v2, 0x0

    if-lez v1, :cond_2

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;

    goto :goto_0

    :cond_2
    move-object v1, v2

    .line 1082
    .local v1, "previousInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;
    :goto_0
    if-eqz v1, :cond_5

    iget v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodIndex:I

    if-gt v3, v0, :cond_3

    iget v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodIndex:I

    if-ne v3, v0, :cond_5

    iget-wide v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodTimeUs:J

    cmp-long v3, v3, p1

    if-lez v3, :cond_5

    .line 1086
    :cond_3
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    .line 1088
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    if-lez v3, :cond_4

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;

    goto :goto_1

    :cond_4
    move-object v3, v2

    :goto_1
    move-object v1, v3

    goto :goto_0

    .line 1091
    :cond_5
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_6

    .line 1092
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;

    goto :goto_2

    .line 1093
    :cond_6
    move-object v3, v2

    :goto_2
    nop

    .line 1094
    .local v3, "nextInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;
    :goto_3
    if-eqz v3, :cond_9

    iget-object v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodUid:Ljava/lang/Object;

    if-eqz v4, :cond_9

    iget v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodIndex:I

    if-lt v4, v0, :cond_7

    iget v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodIndex:I

    if-ne v4, v0, :cond_9

    iget-wide v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodTimeUs:J

    cmp-long v4, v4, p1

    if-gtz v4, :cond_9

    .line 1099
    :cond_7
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    .line 1101
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_8

    .line 1102
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;

    goto :goto_4

    .line 1103
    :cond_8
    move-object v4, v2

    :goto_4
    move-object v3, v4

    goto :goto_3

    .line 1106
    :cond_9
    :goto_5
    if-eqz v3, :cond_f

    iget-object v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodUid:Ljava/lang/Object;

    if-eqz v4, :cond_f

    iget v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodIndex:I

    if-ne v4, v0, :cond_f

    iget-wide v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodTimeUs:J

    cmp-long v4, v4, p1

    if-lez v4, :cond_f

    iget-wide v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodTimeUs:J

    cmp-long v4, v4, p3

    if-gtz v4, :cond_f

    .line 1112
    :try_start_0
    iget-object v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->message:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    invoke-direct {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->sendMessageToTarget(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1114
    iget-object v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->message:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->getDeleteAfterDelivery()Z

    move-result v4

    if-nez v4, :cond_b

    iget-object v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->message:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->isCanceled()Z

    move-result v4

    if-eqz v4, :cond_a

    goto :goto_6

    .line 1117
    :cond_a
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    .line 1119
    goto :goto_7

    .line 1115
    :cond_b
    :goto_6
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1121
    :goto_7
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_c

    .line 1122
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;

    goto :goto_8

    .line 1123
    :cond_c
    move-object v4, v2

    :goto_8
    move-object v3, v4

    goto :goto_5

    .line 1114
    :catchall_0
    move-exception v2

    iget-object v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->message:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->getDeleteAfterDelivery()Z

    move-result v4

    if-nez v4, :cond_e

    iget-object v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->message:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->isCanceled()Z

    move-result v4

    if-eqz v4, :cond_d

    goto :goto_9

    .line 1117
    :cond_d
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    goto :goto_a

    .line 1115
    :cond_e
    :goto_9
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1119
    :goto_a
    throw v2

    .line 1125
    :cond_f
    return-void

    .line 1067
    .end local v0    # "currentPeriodIndex":I
    .end local v1    # "previousInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;
    .end local v3    # "nextInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;
    :cond_10
    :goto_b
    return-void
.end method

.method private maybeUpdateLoadingPeriod()V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1534
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererPositionUs:J

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reevaluateBuffer(J)V

    .line 1535
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->shouldLoadNextMediaPeriod()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1536
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererPositionUs:J

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getNextMediaPeriodInfo(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v9

    .line 1537
    .local v9, "info":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    if-nez v9, :cond_0

    .line 1538
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->maybeThrowSourceInfoRefreshError()V

    goto :goto_0

    .line 1540
    :cond_0
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->loadControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;

    .line 1544
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;->getAllocator()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

    move-result-object v7

    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->emptyTrackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 1541
    invoke-virtual/range {v4 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->enqueueNextMediaPeriodHolder([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1548
    .local v0, "mediaPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    iget-wide v2, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    invoke-interface {v1, p0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;J)V

    .line 1549
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v1

    if-ne v1, v0, :cond_1

    .line 1550
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getStartPositionRendererTime()J

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resetRendererPosition(J)V

    .line 1552
    :cond_1
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handleLoadingMediaPeriodChanged(Z)V

    .line 1555
    .end local v0    # "mediaPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .end local v9    # "info":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    :cond_2
    :goto_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->shouldContinueLoading:Z

    if-eqz v0, :cond_3

    .line 1556
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->isLoadingPossible()Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->shouldContinueLoading:Z

    .line 1557
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->updateIsLoading()V

    goto :goto_1

    .line 1559
    :cond_3
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->maybeContinueLoading()V

    .line 1561
    :goto_1
    return-void
.end method

.method private maybeUpdatePlayingPeriod()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1642
    const/4 v0, 0x0

    .line 1643
    .local v0, "advancedPlayingPeriod":Z
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->shouldAdvancePlayingPeriod()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1644
    if-eqz v0, :cond_0

    .line 1646
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->maybeNotifyPlaybackInfoChanged()V

    .line 1648
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v1

    .line 1649
    .local v1, "oldPlayingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getReadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v2

    if-ne v1, v2, :cond_1

    .line 1652
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setAllRendererStreamsFinal()V

    .line 1654
    :cond_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->advancePlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v2

    .line 1655
    .local v2, "newPlayingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->updatePlayingPeriodRenderers(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)V

    .line 1656
    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v6, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v8, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    .line 1657
    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->copyWithNewPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v3

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 1662
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-boolean v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isLastInTimelinePeriod:Z

    if-eqz v3, :cond_2

    .line 1663
    const/4 v3, 0x0

    goto :goto_1

    .line 1664
    :cond_2
    const/4 v3, 0x3

    :goto_1
    nop

    .line 1665
    .local v3, "discontinuityReason":I
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfoUpdate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;

    invoke-virtual {v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;->setPositionDiscontinuity(I)V

    .line 1666
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->updatePlaybackPositions()V

    .line 1667
    const/4 v0, 0x1

    .line 1668
    .end local v1    # "oldPlayingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .end local v2    # "newPlayingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .end local v3    # "discontinuityReason":I
    goto :goto_0

    .line 1669
    :cond_3
    return-void
.end method

.method private maybeUpdateReadingPeriod()V
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1564
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getReadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1565
    .local v0, "readingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    if-nez v0, :cond_0

    .line 1566
    return-void

    .line 1569
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v1

    if-nez v1, :cond_3

    .line 1571
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-boolean v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isFinal:Z

    if-eqz v1, :cond_2

    .line 1572
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v2, v2

    if-ge v1, v2, :cond_2

    .line 1573
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    aget-object v2, v2, v1

    .line 1574
    .local v2, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    aget-object v3, v3, v1

    .line 1577
    .local v3, "sampleStream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    if-eqz v3, :cond_1

    .line 1578
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getStream()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    move-result-object v4

    if-ne v4, v3, :cond_1

    .line 1579
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->hasReadStreamToEnd()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1580
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->setCurrentStreamFinal()V

    .line 1572
    .end local v2    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .end local v3    # "sampleStream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1584
    .end local v1    # "i":I
    :cond_2
    return-void

    .line 1587
    :cond_3
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->hasReadingPeriodFinishedReading()Z

    move-result v1

    if-nez v1, :cond_4

    .line 1588
    return-void

    .line 1591
    :cond_4
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v1

    iget-boolean v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    if-nez v1, :cond_5

    .line 1593
    return-void

    .line 1596
    :cond_5
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackSelectorResult()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object v1

    .line 1597
    .local v1, "oldTrackSelectorResult":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->advanceReadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1598
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackSelectorResult()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object v2

    .line 1600
    .local v2, "newTrackSelectorResult":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->readDiscontinuity()J

    move-result-wide v3

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v3, v3, v5

    if-eqz v3, :cond_6

    .line 1603
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setAllRendererStreamsFinal()V

    .line 1604
    return-void

    .line 1606
    :cond_6
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v4, v4

    if-ge v3, v4, :cond_a

    .line 1607
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    aget-object v4, v4, v3

    .line 1608
    .local v4, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-virtual {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z

    move-result v5

    .line 1609
    .local v5, "rendererWasEnabled":Z
    if-eqz v5, :cond_9

    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->isCurrentStreamFinal()Z

    move-result v6

    if-nez v6, :cond_9

    .line 1612
    iget-object v6, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    invoke-virtual {v6, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v6

    .line 1613
    .local v6, "newSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z

    move-result v7

    .line 1614
    .local v7, "newRendererEnabled":Z
    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    aget-object v8, v8, v3

    invoke-interface {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->getTrackType()I

    move-result v8

    const/4 v9, 0x6

    if-ne v8, v9, :cond_7

    const/4 v8, 0x1

    goto :goto_2

    :cond_7
    const/4 v8, 0x0

    .line 1615
    .local v8, "isNoSampleRenderer":Z
    :goto_2
    iget-object v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->rendererConfigurations:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    aget-object v9, v9, v3

    .line 1616
    .local v9, "oldConfig":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;
    iget-object v10, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->rendererConfigurations:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    aget-object v10, v10, v3

    .line 1617
    .local v10, "newConfig":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;
    if-eqz v7, :cond_8

    invoke-virtual {v10, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    if-nez v8, :cond_8

    .line 1624
    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->getFormats(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v11

    .line 1625
    .local v11, "formats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    aget-object v12, v12, v3

    .line 1628
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getRendererOffset()J

    move-result-wide v13

    .line 1625
    invoke-interface {v4, v11, v12, v13, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->replaceStream([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;J)V

    .line 1629
    .end local v11    # "formats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    goto :goto_3

    .line 1635
    :cond_8
    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->setCurrentStreamFinal()V

    .line 1606
    .end local v4    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .end local v5    # "rendererWasEnabled":Z
    .end local v6    # "newSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .end local v7    # "newRendererEnabled":Z
    .end local v8    # "isNoSampleRenderer":Z
    .end local v9    # "oldConfig":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;
    .end local v10    # "newConfig":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;
    :cond_9
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1639
    .end local v3    # "i":I
    :cond_a
    return-void
.end method

.method private notifyTrackSelectionDiscontinuity()V
    .locals 5

    .line 1236
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1237
    .local v0, "periodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    :goto_0
    if-eqz v0, :cond_2

    .line 1238
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackSelectorResult()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object v1

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->getAll()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v1

    .line 1239
    .local v1, "trackSelections":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    array-length v2, v1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 1240
    .local v4, "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    if-eqz v4, :cond_0

    .line 1241
    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->onDiscontinuity()V

    .line 1239
    .end local v4    # "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1244
    :cond_1
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1245
    .end local v1    # "trackSelections":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    goto :goto_0

    .line 1246
    :cond_2
    return-void
.end method

.method private prepareInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;ZZ)V
    .locals 7
    .param p1, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p2, "resetPosition"    # Z
    .param p3, "resetState"    # Z

    .line 450
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingPrepareCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingPrepareCount:I

    .line 451
    const/4 v3, 0x1

    const/4 v6, 0x1

    const/4 v2, 0x0

    move-object v1, p0

    move v4, p2

    move v5, p3

    .end local p2    # "resetPosition":Z
    .end local p3    # "resetState":Z
    .local v4, "resetPosition":Z
    .local v5, "resetState":Z
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resetInternal(ZZZZZ)V

    .line 457
    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->loadControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;

    invoke-interface {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;->onPrepared()V

    .line 458
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 459
    const/4 p2, 0x2

    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setState(I)V

    .line 460
    iget-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->bandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

    invoke-interface {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;->getTransferListener()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    move-result-object p3

    invoke-interface {p1, p0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->prepareSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 461
    iget-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    invoke-interface {p3, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->sendEmptyMessage(I)Z

    .line 462
    return-void
.end method

.method private releaseInternal()V
    .locals 7

    .line 864
    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resetInternal(ZZZZZ)V

    .line 870
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->loadControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;->onReleased()V

    .line 871
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setState(I)V

    .line 872
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->internalPlaybackThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->quit()Z

    .line 873
    monitor-enter p0

    .line 874
    :try_start_0
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->released:Z

    .line 875
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 876
    monitor-exit p0

    .line 877
    return-void

    .line 876
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private reselectTracksInternal()V
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1140
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v1

    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->speed:F

    .line 1142
    .local v6, "playbackSpeed":F
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v1

    .line 1143
    .local v1, "periodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getReadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v7

    .line 1144
    .local v7, "readingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    const/4 v2, 0x1

    move-object v8, v1

    move v9, v2

    .line 1147
    .end local v1    # "periodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .local v8, "periodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .local v9, "selectionsChangedForReadPeriod":Z
    :goto_0
    if-eqz v8, :cond_e

    iget-boolean v1, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    if-nez v1, :cond_0

    goto/16 :goto_6

    .line 1151
    :cond_0
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v8, v6, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->selectTracks(FLorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object v11

    .line 1152
    .local v11, "newTrackSelectorResult":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    invoke-virtual {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackSelectorResult()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object v1

    invoke-virtual {v11, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->isEquivalent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)Z

    move-result v1

    if-nez v1, :cond_c

    .line 1154
    nop

    .line 1163
    nop

    .line 1206
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    .line 1163
    const/4 v3, 0x4

    const/4 v4, 0x1

    if-eqz v9, :cond_9

    .line 1165
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v10

    .line 1166
    .local v10, "playingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v1, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->removeAfter(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)Z

    move-result v14

    .line 1168
    .local v14, "recreateStreams":Z
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v1, v1

    new-array v15, v1, [Z

    .line 1169
    .local v15, "streamResetFlags":[Z
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v12, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    .line 1170
    invoke-virtual/range {v10 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->applyTrackSelection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;JZ[Z)J

    move-result-wide v12

    .line 1172
    .local v12, "periodPositionUs":J
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    if-eq v1, v3, :cond_2

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    cmp-long v1, v12, v2

    if-eqz v1, :cond_1

    .line 1174
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    .line 1175
    move-wide v4, v2

    move-wide v2, v12

    const/4 v12, 0x0

    const/4 v13, 0x4

    .end local v12    # "periodPositionUs":J
    .local v2, "periodPositionUs":J
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->copyWithNewPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v1

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 1177
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfoUpdate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;

    invoke-virtual {v1, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;->setPositionDiscontinuity(I)V

    .line 1178
    invoke-direct {v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resetRendererPosition(J)V

    goto :goto_1

    .line 1172
    .end local v2    # "periodPositionUs":J
    .restart local v12    # "periodPositionUs":J
    :cond_1
    move-wide v2, v12

    const/4 v12, 0x0

    const/4 v13, 0x4

    goto :goto_1

    :cond_2
    move-wide/from16 v20, v12

    move v13, v3

    move-wide/from16 v2, v20

    const/4 v12, 0x0

    .line 1181
    .end local v12    # "periodPositionUs":J
    .restart local v2    # "periodPositionUs":J
    :goto_1
    const/4 v1, 0x0

    .line 1182
    .local v1, "enabledRendererCount":I
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v4, v4

    new-array v4, v4, [Z

    .line 1183
    .local v4, "rendererWasEnabledFlags":[Z
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_2
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v13, v13

    if-ge v5, v13, :cond_8

    .line 1184
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    aget-object v13, v13, v5

    .line 1185
    .local v13, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-interface {v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getState()I

    move-result v16

    if-eqz v16, :cond_3

    const/16 v16, 0x1

    goto :goto_3

    :cond_3
    move/from16 v16, v12

    :goto_3
    aput-boolean v16, v4, v5

    .line 1186
    iget-object v12, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    aget-object v12, v12, v5

    .line 1187
    .local v12, "sampleStream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    if-eqz v12, :cond_4

    .line 1188
    add-int/lit8 v1, v1, 0x1

    .line 1190
    :cond_4
    aget-boolean v17, v4, v5

    if-eqz v17, :cond_7

    .line 1191
    move/from16 v17, v1

    .end local v1    # "enabledRendererCount":I
    .local v17, "enabledRendererCount":I
    invoke-interface {v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getStream()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    move-result-object v1

    if-eq v12, v1, :cond_5

    .line 1193
    invoke-direct {v0, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->disableRenderer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;)V

    move-wide/from16 v18, v2

    goto :goto_4

    .line 1194
    :cond_5
    aget-boolean v1, v15, v5

    if-eqz v1, :cond_6

    .line 1196
    move-wide/from16 v18, v2

    .end local v2    # "periodPositionUs":J
    .local v18, "periodPositionUs":J
    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererPositionUs:J

    invoke-interface {v13, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->resetPosition(J)V

    goto :goto_4

    .line 1194
    .end local v18    # "periodPositionUs":J
    .restart local v2    # "periodPositionUs":J
    :cond_6
    move-wide/from16 v18, v2

    .end local v2    # "periodPositionUs":J
    .restart local v18    # "periodPositionUs":J
    goto :goto_4

    .line 1190
    .end local v17    # "enabledRendererCount":I
    .end local v18    # "periodPositionUs":J
    .restart local v1    # "enabledRendererCount":I
    .restart local v2    # "periodPositionUs":J
    :cond_7
    move/from16 v17, v1

    move-wide/from16 v18, v2

    .line 1183
    .end local v1    # "enabledRendererCount":I
    .end local v2    # "periodPositionUs":J
    .end local v12    # "sampleStream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    .end local v13    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .restart local v17    # "enabledRendererCount":I
    .restart local v18    # "periodPositionUs":J
    :goto_4
    add-int/lit8 v5, v5, 0x1

    move/from16 v1, v17

    move-wide/from16 v2, v18

    const/4 v12, 0x0

    const/4 v13, 0x4

    goto :goto_2

    .end local v17    # "enabledRendererCount":I
    .end local v18    # "periodPositionUs":J
    .restart local v1    # "enabledRendererCount":I
    .restart local v2    # "periodPositionUs":J
    :cond_8
    move-wide/from16 v18, v2

    .line 1200
    .end local v2    # "periodPositionUs":J
    .end local v5    # "i":I
    .restart local v18    # "periodPositionUs":J
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 1202
    invoke-virtual {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v3

    invoke-virtual {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackSelectorResult()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object v5

    .line 1201
    invoke-virtual {v2, v3, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->copyWithTrackInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v2

    iput-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 1203
    invoke-direct {v0, v4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->enableRenderers([ZI)V

    .line 1204
    .end local v1    # "enabledRendererCount":I
    .end local v4    # "rendererWasEnabledFlags":[Z
    .end local v10    # "playingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .end local v14    # "recreateStreams":Z
    .end local v15    # "streamResetFlags":[Z
    .end local v18    # "periodPositionUs":J
    goto :goto_5

    .line 1206
    :cond_9
    invoke-virtual {v1, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->removeAfter(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)Z

    .line 1207
    iget-boolean v1, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    if-eqz v1, :cond_a

    .line 1208
    iget-object v1, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererPositionUs:J

    .line 1210
    invoke-virtual {v8, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->toPeriodTime(J)J

    move-result-wide v3

    .line 1209
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    .line 1211
    .local v1, "loadingPeriodPositionUs":J
    const/4 v5, 0x0

    invoke-virtual {v8, v11, v1, v2, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->applyTrackSelection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;JZ)J

    .line 1214
    .end local v1    # "loadingPeriodPositionUs":J
    :cond_a
    :goto_5
    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handleLoadingMediaPeriodChanged(Z)V

    .line 1215
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    const/4 v13, 0x4

    if-eq v1, v13, :cond_b

    .line 1216
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->maybeContinueLoading()V

    .line 1217
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->updatePlaybackPositions()V

    .line 1218
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    const/4 v2, 0x2

    invoke-interface {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->sendEmptyMessage(I)Z

    .line 1220
    :cond_b
    return-void

    .line 1156
    :cond_c
    if-ne v8, v7, :cond_d

    .line 1158
    const/4 v1, 0x0

    move v9, v1

    .line 1160
    :cond_d
    invoke-virtual {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v8

    goto/16 :goto_0

    .line 1149
    .end local v11    # "newTrackSelectorResult":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    :cond_e
    :goto_6
    return-void
.end method

.method private resetInternal(ZZZZZ)V
    .locals 23
    .param p1, "resetRenderers"    # Z
    .param p2, "releaseMediaSource"    # Z
    .param p3, "resetPosition"    # Z
    .param p4, "resetState"    # Z
    .param p5, "resetError"    # Z

    .line 885
    move-object/from16 v1, p0

    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    const/4 v2, 0x2

    invoke-interface {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->removeMessages(I)V

    .line 886
    const/4 v2, 0x0

    iput-boolean v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rebuffering:Z

    .line 887
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->stop()V

    .line 888
    const-wide/16 v3, 0x0

    iput-wide v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererPositionUs:J

    .line 889
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->enabledRenderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v4, v3

    move v5, v2

    :goto_0
    const-string v6, "ExoPlayerImplInternal"

    if-ge v5, v4, :cond_0

    aget-object v7, v3, v5

    .line 891
    .local v7, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :try_start_0
    invoke-direct {v1, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->disableRenderer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;)V
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 895
    goto :goto_2

    .line 892
    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    .line 894
    .local v0, "e":Ljava/lang/Exception;
    :goto_1
    const-string v8, "Disable failed."

    invoke-static {v6, v8, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 889
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v7    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 897
    :cond_0
    if-eqz p1, :cond_1

    .line 898
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v4, v3

    move v5, v2

    :goto_3
    if-ge v5, v4, :cond_1

    aget-object v7, v3, v5

    .line 900
    .restart local v7    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :try_start_1
    invoke-interface {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->reset()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2

    .line 904
    goto :goto_4

    .line 901
    :catch_2
    move-exception v0

    .line 903
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v8, "Reset failed."

    invoke-static {v6, v8, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 898
    .end local v0    # "e":Ljava/lang/RuntimeException;
    .end local v7    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 907
    :cond_1
    new-array v0, v2, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    iput-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->enabledRenderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    .line 909
    const/4 v0, 0x0

    if-eqz p3, :cond_2

    .line 910
    iput-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingInitialSeekPosition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;

    goto :goto_5

    .line 911
    :cond_2
    if-eqz p4, :cond_3

    .line 914
    const/4 v3, 0x1

    .line 915
    .end local p3    # "resetPosition":Z
    .local v3, "resetPosition":Z
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingInitialSeekPosition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;

    if-nez v4, :cond_4

    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    .line 916
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 917
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getPositionInWindowUs()J

    move-result-wide v6

    add-long/2addr v4, v6

    .line 918
    .local v4, "windowPositionUs":J
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;

    sget-object v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget v8, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    invoke-direct {v6, v7, v8, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;IJ)V

    iput-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingInitialSeekPosition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;

    goto :goto_6

    .line 923
    .end local v3    # "resetPosition":Z
    .end local v4    # "windowPositionUs":J
    .restart local p3    # "resetPosition":Z
    :cond_3
    :goto_5
    move/from16 v3, p3

    .end local p3    # "resetPosition":Z
    .restart local v3    # "resetPosition":Z
    :cond_4
    :goto_6
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    xor-int/lit8 v5, p4, 0x1

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->clear(Z)V

    .line 924
    iput-boolean v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->shouldContinueLoading:Z

    .line 925
    if-eqz p4, :cond_6

    .line 926
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->setTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    .line 927
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;

    .line 928
    .local v5, "pendingMessageInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;
    iget-object v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->message:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    invoke-virtual {v6, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->markAsProcessed(Z)V

    .line 929
    .end local v5    # "pendingMessageInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;
    goto :goto_7

    .line 930
    :cond_5
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    .line 931
    iput v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->nextPendingMessageIndex:I

    .line 934
    :cond_6
    nop

    .line 936
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 934
    if-eqz v3, :cond_7

    .line 935
    iget-boolean v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->shuffleModeEnabled:Z

    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v2, v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->getDummyFirstMediaPeriodId(ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object v2

    goto :goto_8

    .line 936
    :cond_7
    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    :goto_8
    move-object v6, v2

    .line 938
    .local v6, "mediaPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v3, :cond_8

    move-wide v7, v4

    goto :goto_9

    :cond_8
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v7, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    .line 939
    .local v7, "startPositionUs":J
    :goto_9
    if-eqz v3, :cond_9

    goto :goto_a

    :cond_9
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    :goto_a
    move-wide v9, v4

    .line 940
    .local v9, "contentPositionUs":J
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 942
    if-eqz p4, :cond_a

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    goto :goto_b

    :cond_a
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    :goto_b
    move-object v5, v2

    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v11, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    .line 947
    if-eqz p5, :cond_b

    move-object v12, v0

    goto :goto_c

    :cond_b
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-object v12, v2

    .line 949
    :goto_c
    if-eqz p4, :cond_c

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    goto :goto_d

    :cond_c
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    :goto_d
    move-object v14, v2

    .line 950
    if-eqz p4, :cond_d

    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->emptyTrackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    goto :goto_e

    :cond_d
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    :goto_e
    move-object v15, v2

    const-wide/16 v19, 0x0

    const/4 v13, 0x0

    move-object/from16 v16, v6

    move-wide/from16 v17, v7

    move-wide/from16 v21, v7

    invoke-direct/range {v4 .. v22}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJILorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)V

    iput-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 955
    if-eqz p2, :cond_e

    .line 956
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    if-eqz v2, :cond_e

    .line 957
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    invoke-interface {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->releaseSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;)V

    .line 958
    iput-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 961
    :cond_e
    return-void
.end method

.method private resetRendererPosition(J)V
    .locals 7
    .param p1, "periodPositionUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 806
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 807
    .local v0, "playingMediaPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    nop

    .line 808
    if-nez v0, :cond_0

    .line 809
    move-wide v1, p1

    goto :goto_0

    .line 810
    :cond_0
    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->toRendererTime(J)J

    move-result-wide v1

    :goto_0
    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererPositionUs:J

    .line 811
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererPositionUs:J

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->resetPosition(J)V

    .line 812
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->enabledRenderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 813
    .local v4, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererPositionUs:J

    invoke-interface {v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->resetPosition(J)V

    .line 812
    .end local v4    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 815
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->notifyTrackSelectionDiscontinuity()V

    .line 816
    return-void
.end method

.method private resolvePendingMessagePosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;)Z
    .locals 6
    .param p1, "pendingMessageInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;

    .line 1037
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodUid:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 1039
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->message:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    .line 1042
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->getTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v2

    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->message:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    .line 1043
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->getWindowIndex()I

    move-result v3

    iget-object v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->message:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    .line 1044
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->getPositionMs()J

    move-result-wide v4

    invoke-static {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->msToUs(J)J

    move-result-wide v4

    invoke-direct {v0, v2, v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;IJ)V

    .line 1040
    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resolveSeekPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;Z)Landroid/util/Pair;

    move-result-object v0

    .line 1046
    .local v0, "periodPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    if-nez v0, :cond_0

    .line 1047
    return v1

    .line 1049
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 1050
    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v1

    iget-object v2, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Long;

    .line 1051
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iget-object v4, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 1049
    invoke-virtual {p1, v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->setResolvedPosition(IJLjava/lang/Object;)V

    .line 1053
    .end local v0    # "periodPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    goto :goto_0

    .line 1055
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodUid:Ljava/lang/Object;

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v0

    .line 1056
    .local v0, "index":I
    const/4 v2, -0x1

    if-ne v0, v2, :cond_2

    .line 1057
    return v1

    .line 1059
    :cond_2
    iput v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodIndex:I

    .line 1061
    .end local v0    # "index":I
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method private resolvePendingMessagePositions()V
    .locals 3

    .line 1025
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 1033
    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    .line 1025
    if-ltz v0, :cond_1

    .line 1026
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resolvePendingMessagePosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1028
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->message:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->markAsProcessed(Z)V

    .line 1029
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1025
    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 1033
    .end local v0    # "i":I
    :cond_1
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 1034
    return-void
.end method

.method private resolveSeekPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;Z)Landroid/util/Pair;
    .locals 10
    .param p1, "seekPosition"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;
    .param p2, "trySubsequentPeriods"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;",
            "Z)",
            "Landroid/util/Pair<",
            "Ljava/lang/Object;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1464
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 1465
    .local v1, "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 1466
    .local v0, "seekTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 1468
    return-object v3

    .line 1470
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1473
    move-object v0, v1

    move-object v4, v0

    goto :goto_0

    .line 1470
    :cond_1
    move-object v4, v0

    .line 1478
    .end local v0    # "seekTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .local v4, "seekTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    :goto_0
    :try_start_0
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget v7, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;->windowIndex:I

    iget-wide v8, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;->windowPositionUs:J

    .line 1479
    invoke-virtual/range {v4 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;IJ)Landroid/util/Pair;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1484
    .local v0, "periodPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    nop

    .line 1485
    if-ne v1, v4, :cond_2

    .line 1487
    return-object v0

    .line 1490
    :cond_2
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v2

    .line 1491
    .local v2, "periodIndex":I
    const/4 v5, -0x1

    if-eq v2, v5, :cond_3

    .line 1493
    return-object v0

    .line 1495
    :cond_3
    if-eqz p2, :cond_4

    .line 1498
    iget-object v5, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-direct {p0, v5, v4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resolveSubsequentPeriod(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Ljava/lang/Object;

    move-result-object v5

    .line 1499
    .local v5, "periodUid":Ljava/lang/Object;
    if-eqz v5, :cond_4

    .line 1501
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 1502
    invoke-virtual {v1, v5, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v3

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    .line 1501
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {p0, v1, v3, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->getPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;IJ)Landroid/util/Pair;

    move-result-object v3

    return-object v3

    .line 1506
    .end local v5    # "periodUid":Ljava/lang/Object;
    :cond_4
    return-object v3

    .line 1481
    .end local v0    # "periodPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    .end local v2    # "periodIndex":I
    :catch_0
    move-exception v0

    .line 1483
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    return-object v3
.end method

.method private resolveSubsequentPeriod(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Ljava/lang/Object;
    .locals 10
    .param p1, "oldPeriodUid"    # Ljava/lang/Object;
    .param p2, "oldTimeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .param p3, "newTimeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 1434
    invoke-virtual {p2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v0

    .line 1435
    .local v0, "oldPeriodIndex":I
    const/4 v1, -0x1

    .line 1436
    .local v1, "newPeriodIndex":I
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodCount()I

    move-result v2

    .line 1437
    .local v2, "maxIterations":I
    const/4 v3, 0x0

    move v5, v0

    .end local v0    # "oldPeriodIndex":I
    .local v3, "i":I
    .local v5, "oldPeriodIndex":I
    :goto_0
    const/4 v0, -0x1

    if-ge v3, v2, :cond_1

    if-ne v1, v0, :cond_1

    .line 1438
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->repeatMode:I

    iget-boolean v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->shuffleModeEnabled:Z

    .line 1439
    move-object v4, p2

    .end local p2    # "oldTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .local v4, "oldTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    invoke-virtual/range {v4 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getNextPeriodIndex(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;IZ)I

    move-result v5

    .line 1441
    if-ne v5, v0, :cond_0

    .line 1443
    goto :goto_1

    .line 1445
    :cond_0
    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getUidOfPeriod(I)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p3, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v1

    .line 1437
    add-int/lit8 v3, v3, 0x1

    move-object p2, v4

    goto :goto_0

    .end local v4    # "oldTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .restart local p2    # "oldTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    :cond_1
    move-object v4, p2

    .line 1447
    .end local v3    # "i":I
    .end local p2    # "oldTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .restart local v4    # "oldTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    :goto_1
    if-ne v1, v0, :cond_2

    const/4 p2, 0x0

    goto :goto_2

    :cond_2
    invoke-virtual {p3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getUidOfPeriod(I)Ljava/lang/Object;

    move-result-object p2

    :goto_2
    return-object p2
.end method

.method private scheduleNextWork(JJ)V
    .locals 4
    .param p1, "thisOperationStartTimeMs"    # J
    .param p3, "intervalMs"    # J

    .line 662
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->removeMessages(I)V

    .line 663
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    add-long v2, p1, p3

    invoke-interface {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->sendEmptyMessageAtTime(IJ)Z

    .line 664
    return-void
.end method

.method private seekToCurrentPosition(Z)V
    .locals 7
    .param p1, "sendDiscontinuity"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 501
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 502
    .local v2, "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    .line 503
    const/4 v3, 0x1

    invoke-direct {p0, v2, v0, v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->seekToPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JZ)J

    move-result-wide v3

    .line 504
    .local v3, "newPositionUs":J
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    cmp-long v0, v3, v0

    if-eqz v0, :cond_0

    .line 505
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->copyWithNewPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 506
    if-eqz p1, :cond_0

    .line 507
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfoUpdate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;->setPositionDiscontinuity(I)V

    .line 510
    :cond_0
    return-void
.end method

.method private seekToInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;)V
    .locals 21
    .param p1, "seekPosition"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 667
    move-object/from16 v1, p0

    move-object/from16 v7, p1

    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfoUpdate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;->incrementPendingOperationAcks(I)V

    .line 673
    nop

    .line 674
    invoke-direct {v1, v7, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resolveSeekPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;Z)Landroid/util/Pair;

    move-result-object v8

    .line 675
    .local v8, "resolvedSeekPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    if-nez v8, :cond_0

    .line 678
    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-boolean v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->shuffleModeEnabled:Z

    iget-object v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget-object v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v5, v6, v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->getDummyFirstMediaPeriodId(ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object v5

    .line 679
    .local v5, "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    .line 680
    .local v9, "periodPositionUs":J
    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    .line 681
    .local v11, "contentPositionUs":J
    const/4 v6, 0x1

    move v13, v6

    move-wide v14, v11

    move-wide v10, v9

    move-object v9, v5

    .local v6, "seekPositionAdjusted":Z
    goto :goto_1

    .line 684
    .end local v5    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .end local v6    # "seekPositionAdjusted":Z
    .end local v9    # "periodPositionUs":J
    .end local v11    # "contentPositionUs":J
    :cond_0
    iget-object v5, v8, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 685
    .local v5, "periodUid":Ljava/lang/Object;
    iget-object v6, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    .line 686
    .restart local v11    # "contentPositionUs":J
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v6, v5, v11, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->resolveMediaPeriodIdForAds(Ljava/lang/Object;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object v6

    .line 687
    .local v6, "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v9

    if-eqz v9, :cond_1

    .line 688
    const-wide/16 v9, 0x0

    .line 689
    .restart local v9    # "periodPositionUs":J
    const/4 v13, 0x1

    move-wide v14, v11

    move-wide v10, v9

    move-object v9, v6

    .local v13, "seekPositionAdjusted":Z
    goto :goto_1

    .line 691
    .end local v9    # "periodPositionUs":J
    .end local v13    # "seekPositionAdjusted":Z
    :cond_1
    iget-object v9, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    .line 692
    .restart local v9    # "periodPositionUs":J
    iget-wide v13, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;->windowPositionUs:J

    cmp-long v13, v13, v3

    if-nez v13, :cond_2

    move v13, v2

    goto :goto_0

    :cond_2
    const/4 v13, 0x0

    :goto_0
    move-wide v14, v11

    move-wide v10, v9

    move-object v9, v6

    .line 697
    .end local v5    # "periodUid":Ljava/lang/Object;
    .end local v6    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .end local v11    # "contentPositionUs":J
    .local v9, "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .local v10, "periodPositionUs":J
    .restart local v13    # "seekPositionAdjusted":Z
    .local v14, "contentPositionUs":J
    :goto_1
    const/4 v12, 0x2

    :try_start_0
    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-eqz v5, :cond_a

    :try_start_1
    iget v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingPrepareCount:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-lez v5, :cond_3

    move-object v2, v9

    goto/16 :goto_5

    .line 700
    :cond_3
    cmp-long v3, v10, v3

    if-nez v3, :cond_4

    .line 702
    const/4 v0, 0x4

    :try_start_2
    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setState(I)V

    .line 703
    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resetInternal(ZZZZZ)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v2, v9

    goto/16 :goto_6

    .line 732
    :catchall_0
    move-exception v0

    move-object v2, v9

    move-wide v5, v14

    goto/16 :goto_8

    .line 711
    :cond_4
    move-wide v3, v10

    .line 712
    .local v3, "newPeriodPositionUs":J
    :try_start_3
    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v9, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 713
    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 714
    .local v5, "playingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    if-eqz v5, :cond_5

    :try_start_4
    iget-boolean v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    if-eqz v6, :cond_5

    const-wide/16 v16, 0x0

    cmp-long v6, v3, v16

    if-eqz v6, :cond_5

    .line 717
    iget-object v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->seekParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 718
    invoke-interface {v6, v3, v4, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getAdjustedSeekPositionUs(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)J

    move-result-wide v17
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .end local v3    # "newPeriodPositionUs":J
    .local v17, "newPeriodPositionUs":J
    goto :goto_2

    .line 721
    .end local v17    # "newPeriodPositionUs":J
    .restart local v3    # "newPeriodPositionUs":J
    :cond_5
    move-wide/from16 v17, v3

    .end local v3    # "newPeriodPositionUs":J
    .restart local v17    # "newPeriodPositionUs":J
    :goto_2
    :try_start_5
    invoke-static/range {v17 .. v18}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v3

    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-wide/from16 v19, v3

    iget-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    invoke-static {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v2

    cmp-long v0, v19, v2

    if-nez v0, :cond_7

    .line 723
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 732
    .end local v10    # "periodPositionUs":J
    .local v3, "periodPositionUs":J
    move-object v0, v5

    move-object v2, v9

    move-wide v5, v14

    .end local v9    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .end local v14    # "contentPositionUs":J
    .local v0, "playingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .local v2, "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .local v5, "contentPositionUs":J
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->copyWithNewPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v9

    .end local v5    # "contentPositionUs":J
    .restart local v14    # "contentPositionUs":J
    iput-object v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 733
    if-eqz v13, :cond_6

    .line 734
    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfoUpdate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;

    invoke-virtual {v5, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;->setPositionDiscontinuity(I)V

    .line 724
    :cond_6
    return-void

    .line 721
    .end local v0    # "playingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .end local v2    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .end local v3    # "periodPositionUs":J
    .local v5, "playingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .restart local v9    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .restart local v10    # "periodPositionUs":J
    :cond_7
    move-object v0, v5

    move-object v2, v9

    .end local v5    # "playingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .end local v9    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .restart local v0    # "playingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .restart local v2    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    move-wide/from16 v3, v17

    goto :goto_3

    .line 712
    .end local v0    # "playingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .end local v2    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .end local v17    # "newPeriodPositionUs":J
    .local v3, "newPeriodPositionUs":J
    .restart local v9    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    :cond_8
    move-object v2, v9

    .line 727
    .end local v9    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .restart local v2    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    :goto_3
    :try_start_6
    invoke-direct {v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->seekToPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;J)J

    move-result-wide v17
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 728
    .end local v3    # "newPeriodPositionUs":J
    .restart local v17    # "newPeriodPositionUs":J
    cmp-long v0, v10, v17

    if-eqz v0, :cond_9

    const/16 v16, 0x1

    goto :goto_4

    :cond_9
    const/16 v16, 0x0

    :goto_4
    or-int v13, v13, v16

    .line 729
    move-wide/from16 v10, v17

    move-wide v3, v10

    goto :goto_7

    .line 732
    .end local v17    # "newPeriodPositionUs":J
    :catchall_1
    move-exception v0

    move-wide v5, v14

    goto :goto_8

    .end local v2    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .restart local v9    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    :catchall_2
    move-exception v0

    move-object v2, v9

    move-wide v5, v14

    .end local v9    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .restart local v2    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    goto :goto_8

    .line 697
    .end local v2    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .restart local v9    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    :cond_a
    move-object v2, v9

    .line 699
    .end local v9    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .restart local v2    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    :goto_5
    :try_start_7
    iput-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingInitialSeekPosition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 732
    :goto_6
    move-wide v3, v10

    .end local v10    # "periodPositionUs":J
    .local v3, "periodPositionUs":J
    :goto_7
    move-wide v5, v14

    .end local v14    # "contentPositionUs":J
    .local v5, "contentPositionUs":J
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->copyWithNewPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v0

    iput-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 733
    if-eqz v13, :cond_b

    .line 734
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfoUpdate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;

    invoke-virtual {v0, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;->setPositionDiscontinuity(I)V

    .line 737
    :cond_b
    return-void

    .line 732
    .end local v3    # "periodPositionUs":J
    .end local v5    # "contentPositionUs":J
    .restart local v10    # "periodPositionUs":J
    .restart local v14    # "contentPositionUs":J
    :catchall_3
    move-exception v0

    move-wide v5, v14

    .end local v14    # "contentPositionUs":J
    .restart local v5    # "contentPositionUs":J
    goto :goto_8

    .end local v2    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .end local v5    # "contentPositionUs":J
    .restart local v9    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .restart local v14    # "contentPositionUs":J
    :catchall_4
    move-exception v0

    move-object v2, v9

    move-wide v5, v14

    .end local v9    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .end local v14    # "contentPositionUs":J
    .restart local v2    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .restart local v5    # "contentPositionUs":J
    :goto_8
    move-wide v3, v10

    .end local v10    # "periodPositionUs":J
    .restart local v3    # "periodPositionUs":J
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->copyWithNewPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v9

    iput-object v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 733
    if-eqz v13, :cond_c

    .line 734
    iget-object v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfoUpdate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;

    invoke-virtual {v9, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;->setPositionDiscontinuity(I)V

    .line 736
    :cond_c
    throw v0
.end method

.method private seekToPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;J)J
    .locals 2
    .param p1, "periodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p2, "periodPositionUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 742
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    .line 743
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getReadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 742
    :goto_0
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->seekToPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JZ)J

    move-result-wide v0

    return-wide v0
.end method

.method private seekToPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JZ)J
    .locals 11
    .param p1, "periodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p2, "periodPositionUs"    # J
    .param p4, "forceDisableRenderers"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 749
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->stopRenderers()V

    .line 750
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rebuffering:Z

    .line 751
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v1, v3, :cond_0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 752
    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setState(I)V

    .line 756
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v1

    .line 757
    .local v1, "oldPlayingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    move-object v4, v1

    .line 758
    .local v4, "newPlayingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    :goto_0
    if-eqz v4, :cond_2

    .line 759
    iget-object v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {p1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    iget-boolean v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    if-eqz v5, :cond_1

    .line 760
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v5, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->removeAfter(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)Z

    .line 761
    goto :goto_1

    .line 763
    :cond_1
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->advancePlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v4

    goto :goto_0

    .line 768
    :cond_2
    :goto_1
    const-wide/16 v5, 0x0

    if-nez p4, :cond_3

    if-ne v1, v4, :cond_3

    if-eqz v4, :cond_5

    .line 771
    invoke-virtual {v4, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->toRendererTime(J)J

    move-result-wide v7

    cmp-long v7, v7, v5

    if-gez v7, :cond_5

    .line 772
    :cond_3
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->enabledRenderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v8, v7

    move v9, v0

    :goto_2
    if-ge v9, v8, :cond_4

    aget-object v10, v7, v9

    .line 773
    .local v10, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-direct {p0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->disableRenderer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;)V

    .line 772
    .end local v10    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 775
    :cond_4
    new-array v7, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    iput-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->enabledRenderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    .line 776
    const/4 v1, 0x0

    .line 777
    if-eqz v4, :cond_5

    .line 778
    invoke-virtual {v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->setRendererOffset(J)V

    .line 783
    :cond_5
    if-eqz v4, :cond_7

    .line 784
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->updatePlayingPeriodRenderers(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)V

    .line 785
    iget-boolean v3, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->hasEnabledTracks:Z

    if-eqz v3, :cond_6

    .line 786
    iget-object v3, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v3, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->seekToUs(J)J

    move-result-wide p2

    .line 787
    iget-object v3, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->backBufferDurationUs:J

    sub-long v5, p2, v5

    iget-boolean v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->retainBackBufferFromKeyframe:Z

    invoke-interface {v3, v5, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->discardBuffer(JZ)V

    .line 790
    :cond_6
    invoke-direct {p0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resetRendererPosition(J)V

    .line 791
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->maybeContinueLoading()V

    goto :goto_3

    .line 793
    :cond_7
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v5, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->clear(Z)V

    .line 795
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->emptyTrackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 796
    invoke-virtual {v3, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->copyWithTrackInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v3

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 797
    invoke-direct {p0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resetRendererPosition(J)V

    .line 800
    :goto_3
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handleLoadingMediaPeriodChanged(Z)V

    .line 801
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    invoke-interface {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->sendEmptyMessage(I)Z

    .line 802
    return-wide p2
.end method

.method private sendMessageInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;)V
    .locals 4
    .param p1, "message"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 964
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->getPositionMs()J

    move-result-wide v0

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 966
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->sendMessageToTarget(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;)V

    goto :goto_1

    .line 967
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    if-eqz v0, :cond_3

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingPrepareCount:I

    if-lez v0, :cond_1

    goto :goto_0

    .line 971
    :cond_1
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;)V

    .line 972
    .local v0, "pendingMessageInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resolvePendingMessagePosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 973
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 975
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    goto :goto_1

    .line 977
    :cond_2
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->markAsProcessed(Z)V

    goto :goto_1

    .line 969
    .end local v0    # "pendingMessageInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;
    :cond_3
    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;

    invoke-direct {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 980
    :goto_1
    return-void
.end method

.method private sendMessageToTarget(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;)V
    .locals 3
    .param p1, "message"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 983
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 984
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->deliverMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;)V

    .line 985
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    const/4 v1, 0x3

    const/4 v2, 0x2

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    if-ne v0, v2, :cond_2

    .line 988
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    invoke-interface {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->sendEmptyMessage(I)Z

    goto :goto_0

    .line 991
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    const/16 v1, 0x10

    invoke-interface {v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 993
    :cond_2
    :goto_0
    return-void
.end method

.method private sendMessageToTargetThread(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;)V
    .locals 3
    .param p1, "message"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    .line 996
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->getHandler()Landroid/os/Handler;

    move-result-object v0

    .line 997
    .local v0, "handler":Landroid/os/Handler;
    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    move-result v1

    if-nez v1, :cond_0

    .line 998
    const-string v1, "TAG"

    const-string v2, "Trying to send message on a dead thread."

    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 999
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->markAsProcessed(Z)V

    .line 1000
    return-void

    .line 1002
    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1011
    return-void
.end method

.method private sendPlaybackParametersChangedInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;Z)V
    .locals 3
    .param p1, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    .param p2, "acknowledgeCommand"    # Z

    .line 1931
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    .line 1934
    nop

    .line 1932
    const/16 v1, 0x11

    const/4 v2, 0x0

    invoke-interface {v0, v1, p2, v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 1937
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 1938
    return-void
.end method

.method private setAllRendererStreamsFinal()V
    .locals 5

    .line 1708
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 1709
    .local v3, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getStream()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 1710
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->setCurrentStreamFinal()V

    .line 1708
    .end local v3    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1713
    :cond_1
    return-void
.end method

.method private setForegroundModeInternal(ZLjava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 5
    .param p1, "foregroundMode"    # Z
    .param p2, "processedFlag"    # Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 830
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->foregroundMode:Z

    if-eq v0, p1, :cond_1

    .line 831
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->foregroundMode:Z

    .line 832
    if-nez p1, :cond_1

    .line 833
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 834
    .local v3, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getState()I

    move-result v4

    if-nez v4, :cond_0

    .line 835
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->reset()V

    .line 833
    .end local v3    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 840
    :cond_1
    if-eqz p2, :cond_2

    .line 841
    monitor-enter p0

    .line 842
    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 843
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 844
    monitor-exit p0

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 846
    :cond_2
    :goto_1
    return-void
.end method

.method private setPlayWhenReadyInternal(Z)V
    .locals 3
    .param p1, "playWhenReady"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 465
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rebuffering:Z

    .line 466
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playWhenReady:Z

    .line 467
    if-nez p1, :cond_0

    .line 468
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->stopRenderers()V

    .line 469
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->updatePlaybackPositions()V

    goto :goto_0

    .line 471
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    const/4 v1, 0x3

    const/4 v2, 0x2

    if-ne v0, v1, :cond_1

    .line 472
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->startRenderers()V

    .line 473
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    invoke-interface {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->sendEmptyMessage(I)Z

    goto :goto_0

    .line 474
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    if-ne v0, v2, :cond_2

    .line 475
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    invoke-interface {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->sendEmptyMessage(I)Z

    .line 478
    :cond_2
    :goto_0
    return-void
.end method

.method private setPlaybackParametersInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V
    .locals 2
    .param p1, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 819
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    .line 820
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;

    .line 821
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v0

    .line 820
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->sendPlaybackParametersChangedInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;Z)V

    .line 822
    return-void
.end method

.method private setRepeatModeInternal(I)V
    .locals 1
    .param p1, "repeatMode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 482
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->repeatMode:I

    .line 483
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->updateRepeatMode(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 484
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->seekToCurrentPosition(Z)V

    .line 486
    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handleLoadingMediaPeriodChanged(Z)V

    .line 487
    return-void
.end method

.method private setSeekParametersInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)V
    .locals 0
    .param p1, "seekParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 825
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->seekParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 826
    return-void
.end method

.method private setShuffleModeEnabledInternal(Z)V
    .locals 1
    .param p1, "shuffleModeEnabled"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 491
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->shuffleModeEnabled:Z

    .line 492
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->updateShuffleModeEnabled(Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 493
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->seekToCurrentPosition(Z)V

    .line 495
    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handleLoadingMediaPeriodChanged(Z)V

    .line 496
    return-void
.end method

.method private setState(I)V
    .locals 1
    .param p1, "state"    # I

    .line 429
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    if-eq v0, p1, :cond_0

    .line 430
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->copyWithPlaybackState(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 432
    :cond_0
    return-void
.end method

.method private shouldAdvancePlayingPeriod()Z
    .locals 8

    .line 1672
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playWhenReady:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1673
    return v1

    .line 1675
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1676
    .local v0, "playingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    if-nez v0, :cond_1

    .line 1677
    return v1

    .line 1679
    :cond_1
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v2

    .line 1680
    .local v2, "nextPlayingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    if-nez v2, :cond_2

    .line 1681
    return v1

    .line 1683
    :cond_2
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getReadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v3

    .line 1684
    .local v3, "readingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    if-ne v0, v3, :cond_3

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->hasReadingPeriodFinishedReading()Z

    move-result v4

    if-nez v4, :cond_3

    .line 1685
    return v1

    .line 1687
    :cond_3
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererPositionUs:J

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getStartPositionRendererTime()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-ltz v4, :cond_4

    const/4 v1, 0x1

    :cond_4
    return v1
.end method

.method private shouldContinueLoading()Z
    .locals 4

    .line 1766
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->isLoadingPossible()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1767
    const/4 v0, 0x0

    return v0

    .line 1769
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    .line 1770
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getLoadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNextLoadPositionUs()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->getTotalBufferedDurationUs(J)J

    move-result-wide v0

    .line 1771
    .local v0, "bufferedDurationUs":J
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v2

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->speed:F

    .line 1772
    .local v2, "playbackSpeed":F
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->loadControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;

    invoke-interface {v3, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;->shouldContinueLoading(JF)Z

    move-result v3

    return v3
.end method

.method private shouldTransitionToReadyState(Z)Z
    .locals 9
    .param p1, "renderersReadyOrEnded"    # Z

    .line 1249
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->enabledRenderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v0, v0

    if-nez v0, :cond_0

    .line 1251
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->isTimelineReady()Z

    move-result v0

    return v0

    .line 1253
    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 1254
    return v0

    .line 1256
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-boolean v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->isLoading:Z

    const/4 v2, 0x1

    if-nez v1, :cond_2

    .line 1259
    return v2

    .line 1262
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getLoadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v1

    .line 1263
    .local v1, "loadingHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->isFullyBuffered()Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-boolean v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isFinal:Z

    if-eqz v3, :cond_3

    move v3, v2

    goto :goto_0

    :cond_3
    move v3, v0

    .line 1264
    .local v3, "bufferedToEnd":Z
    :goto_0
    if-nez v3, :cond_4

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->loadControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;

    .line 1266
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->getTotalBufferedDurationUs()J

    move-result-wide v5

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;

    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v7

    iget v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->speed:F

    iget-boolean v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rebuffering:Z

    .line 1265
    invoke-interface {v4, v5, v6, v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;->shouldStartPlayback(JFZ)Z

    move-result v4

    if-eqz v4, :cond_5

    :cond_4
    move v0, v2

    .line 1264
    :cond_5
    return v0
.end method

.method private startRenderers()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 513
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rebuffering:Z

    .line 514
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->start()V

    .line 515
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->enabledRenderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v2, v1

    :goto_0
    if-ge v0, v2, :cond_0

    aget-object v3, v1, v0

    .line 516
    .local v3, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->start()V

    .line 515
    .end local v3    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 518
    :cond_0
    return-void
.end method

.method private stopInternal(ZZZ)V
    .locals 9
    .param p1, "forceResetRenderers"    # Z
    .param p2, "resetPositionAndState"    # Z
    .param p3, "acknowledgeStop"    # Z

    .line 850
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_1

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->foregroundMode:Z

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    move v4, v0

    goto :goto_1

    :cond_1
    :goto_0
    move v4, v1

    :goto_1
    const/4 v5, 0x1

    move v7, p2

    move v8, p2

    move-object v3, p0

    move v6, p2

    .end local p2    # "resetPositionAndState":Z
    .local v6, "resetPositionAndState":Z
    invoke-direct/range {v3 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resetInternal(ZZZZZ)V

    .line 856
    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfoUpdate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingPrepareCount:I

    .line 857
    add-int/2addr v2, p3

    .line 856
    invoke-virtual {p2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;->incrementPendingOperationAcks(I)V

    .line 858
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingPrepareCount:I

    .line 859
    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->loadControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;

    invoke-interface {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;->onStopped()V

    .line 860
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setState(I)V

    .line 861
    return-void
.end method

.method private stopRenderers()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 521
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->stop()V

    .line 522
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->enabledRenderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 523
    .local v3, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->ensureStopped(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;)V

    .line 522
    .end local v3    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 525
    :cond_0
    return-void
.end method

.method private updateIsLoading()V
    .locals 3

    .line 1788
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getLoadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1789
    .local v0, "loadingPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->shouldContinueLoading:Z

    if-nez v1, :cond_1

    if-eqz v0, :cond_0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 1790
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->isLoading()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    .line 1791
    .local v1, "isLoading":Z
    :goto_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-boolean v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->isLoading:Z

    if-eq v1, v2, :cond_2

    .line 1792
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->copyWithIsLoading(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 1794
    :cond_2
    return-void
.end method

.method private updateLoadControlTrackSelection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)V
    .locals 3
    .param p1, "trackGroups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .param p2, "trackSelectorResult"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 1926
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->loadControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    iget-object v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    invoke-interface {v0, v1, p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;->onTracksSelected([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;)V

    .line 1927
    return-void
.end method

.method private updatePeriods()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1519
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    if-nez v0, :cond_0

    .line 1521
    return-void

    .line 1523
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->pendingPrepareCount:I

    if-lez v0, :cond_1

    .line 1525
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->maybeThrowSourceInfoRefreshError()V

    .line 1526
    return-void

    .line 1528
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->maybeUpdateLoadingPeriod()V

    .line 1529
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->maybeUpdateReadingPeriod()V

    .line 1530
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->maybeUpdatePlayingPeriod()V

    .line 1531
    return-void
.end method

.method private updatePlaybackPositions()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 528
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 529
    .local v0, "playingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    if-nez v0, :cond_0

    .line 530
    return-void

    .line 535
    :cond_0
    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v1, :cond_1

    .line 536
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->readDiscontinuity()J

    move-result-wide v4

    goto :goto_0

    .line 537
    :cond_1
    move-wide v4, v2

    :goto_0
    move-wide v8, v4

    .line 538
    .local v8, "discontinuityPositionUs":J
    cmp-long v1, v8, v2

    if-eqz v1, :cond_2

    .line 539
    invoke-direct {p0, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->resetRendererPosition(J)V

    .line 542
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    cmp-long v1, v8, v1

    if-eqz v1, :cond_4

    .line 543
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    .line 544
    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->copyWithNewPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 546
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfoUpdate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PlaybackInfoUpdate;->setPositionDiscontinuity(I)V

    goto :goto_2

    .line 549
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->mediaClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    .line 551
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getReadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v2

    if-eq v0, v2, :cond_3

    const/4 v2, 0x1

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    .line 550
    :goto_1
    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->syncAndGetPositionUs(Z)J

    move-result-wide v1

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererPositionUs:J

    .line 552
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->rendererPositionUs:J

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->toPeriodTime(J)J

    move-result-wide v1

    .line 553
    .local v1, "periodPositionUs":J
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    invoke-direct {p0, v3, v4, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->maybeTriggerPendingMessages(JJ)V

    .line 554
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iput-wide v1, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    .line 558
    .end local v1    # "periodPositionUs":J
    :cond_4
    :goto_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getLoadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v1

    .line 559
    .local v1, "loadingPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getBufferedPositionUs()J

    move-result-wide v3

    iput-wide v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->bufferedPositionUs:J

    .line 560
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->getTotalBufferedDurationUs()J

    move-result-wide v3

    iput-wide v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->totalBufferedDurationUs:J

    .line 561
    return-void
.end method

.method private updatePlayingPeriodRenderers(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)V
    .locals 7
    .param p1, "oldPlayingPeriodHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1806
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1807
    .local v0, "newPlayingPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    if-eqz v0, :cond_6

    if-ne p1, v0, :cond_0

    goto :goto_2

    .line 1810
    :cond_0
    const/4 v1, 0x0

    .line 1811
    .local v1, "enabledRendererCount":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v2, v2

    new-array v2, v2, [Z

    .line 1812
    .local v2, "rendererWasEnabledFlags":[Z
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v4, v4

    if-ge v3, v4, :cond_5

    .line 1813
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    aget-object v4, v4, v3

    .line 1814
    .local v4, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getState()I

    move-result v5

    if-eqz v5, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    :goto_1
    aput-boolean v5, v2, v3

    .line 1815
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackSelectorResult()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object v5

    invoke-virtual {v5, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1816
    add-int/lit8 v1, v1, 0x1

    .line 1818
    :cond_2
    aget-boolean v5, v2, v3

    if-eqz v5, :cond_4

    .line 1819
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackSelectorResult()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object v5

    invoke-virtual {v5, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1820
    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->isCurrentStreamFinal()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 1821
    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getStream()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    move-result-object v5

    iget-object v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    aget-object v6, v6, v3

    if-ne v5, v6, :cond_4

    .line 1825
    :cond_3
    invoke-direct {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->disableRenderer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;)V

    .line 1812
    .end local v4    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1828
    .end local v3    # "i":I
    :cond_5
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 1830
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v4

    .line 1831
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackSelectorResult()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object v5

    .line 1829
    invoke-virtual {v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->copyWithTrackInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v3

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 1832
    invoke-direct {p0, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->enableRenderers([ZI)V

    .line 1833
    return-void

    .line 1808
    .end local v1    # "enabledRendererCount":I
    .end local v2    # "rendererWasEnabledFlags":[Z
    :cond_6
    :goto_2
    return-void
.end method

.method private updateTrackSelectionPlaybackSpeed(F)V
    .locals 5
    .param p1, "playbackSpeed"    # F

    .line 1223
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->queue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1224
    .local v0, "periodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    :goto_0
    if-eqz v0, :cond_2

    .line 1225
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackSelectorResult()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object v1

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->getAll()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v1

    .line 1226
    .local v1, "trackSelections":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    array-length v2, v1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 1227
    .local v4, "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    if-eqz v4, :cond_0

    .line 1228
    invoke-interface {v4, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->onPlaybackSpeed(F)V

    .line 1226
    .end local v4    # "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1231
    :cond_1
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    .line 1232
    .end local v1    # "trackSelections":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    goto :goto_0

    .line 1233
    :cond_2
    return-void
.end method


# virtual methods
.method public getPlaybackLooper()Landroid/os/Looper;
    .locals 1

    .line 269
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->internalPlaybackThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 312
    const-string v0, "ExoPlayerImplInternal"

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_0
    iget v3, p1, Landroid/os/Message;->what:I

    packed-switch v3, :pswitch_data_0

    .line 377
    return v2

    .line 363
    :pswitch_0
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    iget v4, p1, Landroid/os/Message;->arg1:I

    if-eqz v4, :cond_0

    move v4, v1

    goto :goto_0

    :cond_0
    move v4, v2

    :goto_0
    invoke-direct {p0, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handlePlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;Z)V

    .line 365
    goto/16 :goto_7

    .line 370
    :pswitch_1
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->sendMessageToTargetThread(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;)V

    .line 371
    goto/16 :goto_7

    .line 367
    :pswitch_2
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->sendMessageInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;)V

    .line 368
    goto/16 :goto_7

    .line 341
    :pswitch_3
    iget v3, p1, Landroid/os/Message;->arg1:I

    if-eqz v3, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    move v3, v2

    :goto_1
    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p0, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setForegroundModeInternal(ZLjava/util/concurrent/atomic/AtomicBoolean;)V

    .line 343
    goto/16 :goto_7

    .line 326
    :pswitch_4
    iget v3, p1, Landroid/os/Message;->arg1:I

    if-eqz v3, :cond_2

    move v3, v1

    goto :goto_2

    :cond_2
    move v3, v2

    :goto_2
    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setShuffleModeEnabledInternal(Z)V

    .line 327
    goto/16 :goto_7

    .line 323
    :pswitch_5
    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setRepeatModeInternal(I)V

    .line 324
    goto/16 :goto_7

    .line 360
    :pswitch_6
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->reselectTracksInternal()V

    .line 361
    goto/16 :goto_7

    .line 357
    :pswitch_7
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handleContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    .line 358
    goto/16 :goto_7

    .line 351
    :pswitch_8
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handlePeriodPrepared(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    .line 352
    goto/16 :goto_7

    .line 354
    :pswitch_9
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$MediaSourceRefreshInfo;

    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handleSourceInfoRefreshed(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$MediaSourceRefreshInfo;)V

    .line 355
    goto :goto_7

    .line 373
    :pswitch_a
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->releaseInternal()V

    .line 375
    return v1

    .line 345
    :pswitch_b
    iget v3, p1, Landroid/os/Message;->arg1:I

    if-eqz v3, :cond_3

    move v3, v1

    goto :goto_3

    :cond_3
    move v3, v2

    :goto_3
    invoke-direct {p0, v2, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->stopInternal(ZZZ)V

    .line 349
    goto :goto_7

    .line 338
    :pswitch_c
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setSeekParametersInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)V

    .line 339
    goto :goto_7

    .line 335
    :pswitch_d
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setPlaybackParametersInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    .line 336
    goto :goto_7

    .line 332
    :pswitch_e
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;

    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->seekToInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;)V

    .line 333
    goto :goto_7

    .line 329
    :pswitch_f
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->doSomeWork()V

    .line 330
    goto :goto_7

    .line 320
    :pswitch_10
    iget v3, p1, Landroid/os/Message;->arg1:I

    if-eqz v3, :cond_4

    move v3, v1

    goto :goto_4

    :cond_4
    move v3, v2

    :goto_4
    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setPlayWhenReadyInternal(Z)V

    .line 321
    goto :goto_7

    .line 314
    :pswitch_11
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget v4, p1, Landroid/os/Message;->arg1:I

    if-eqz v4, :cond_5

    move v4, v1

    goto :goto_5

    :cond_5
    move v4, v2

    :goto_5
    iget v5, p1, Landroid/os/Message;->arg2:I

    if-eqz v5, :cond_6

    move v5, v1

    goto :goto_6

    :cond_6
    move v5, v2

    :goto_6
    invoke-direct {p0, v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->prepareInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;ZZ)V

    .line 318
    nop

    .line 379
    :goto_7
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->maybeNotifyPlaybackInfoChanged()V
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_a

    .line 396
    :catch_0
    move-exception v3

    goto :goto_8

    :catch_1
    move-exception v3

    .line 397
    .local v3, "e":Ljava/lang/Throwable;
    :goto_8
    const-string v4, "Internal runtime error"

    invoke-static {v0, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 399
    instance-of v0, v3, Ljava/lang/OutOfMemoryError;

    if-eqz v0, :cond_7

    .line 400
    move-object v0, v3

    check-cast v0, Ljava/lang/OutOfMemoryError;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->createForOutOfMemoryError(Ljava/lang/OutOfMemoryError;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v0

    goto :goto_9

    .line 401
    :cond_7
    move-object v0, v3

    check-cast v0, Ljava/lang/RuntimeException;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->createForUnexpected(Ljava/lang/RuntimeException;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v0

    :goto_9
    nop

    .line 402
    .local v0, "error":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
    invoke-direct {p0, v1, v2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->stopInternal(ZZZ)V

    .line 406
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    invoke-virtual {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->copyWithPlaybackError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 407
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->maybeNotifyPlaybackInfoChanged()V

    goto :goto_b

    .line 388
    .end local v0    # "error":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
    .end local v3    # "e":Ljava/lang/Throwable;
    :catch_2
    move-exception v3

    .line 389
    .local v3, "e":Ljava/io/IOException;
    const-string v4, "Source error"

    invoke-static {v0, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 390
    invoke-direct {p0, v2, v2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->stopInternal(ZZZ)V

    .line 394
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->createForSource(Ljava/io/IOException;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->copyWithPlaybackError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 395
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->maybeNotifyPlaybackInfoChanged()V

    .end local v3    # "e":Ljava/io/IOException;
    goto :goto_a

    .line 380
    :catch_3
    move-exception v3

    .line 381
    .local v3, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->getExoPlaybackExceptionMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 382
    invoke-direct {p0, v1, v2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->stopInternal(ZZZ)V

    .line 386
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->copyWithPlaybackError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 387
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->maybeNotifyPlaybackInfoChanged()V

    .line 408
    .end local v3    # "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
    :goto_a
    nop

    .line 409
    :goto_b
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method synthetic lambda$sendMessageToTargetThread$0$org-mozilla-thirdparty-com-google-android-exoplayer2-ExoPlayerImplInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;)V
    .locals 3
    .param p1, "message"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    .line 1005
    :try_start_0
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->deliverMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;)V
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1009
    nop

    .line 1010
    return-void

    .line 1006
    :catch_0
    move-exception v0

    .line 1007
    .local v0, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
    const-string v1, "ExoPlayerImplInternal"

    const-string v2, "Unexpected error delivering message on external thread."

    invoke-static {v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1008
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 2
    .param p1, "source"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 290
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    const/16 v1, 0xa

    invoke-interface {v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 291
    return-void
.end method

.method public bridge synthetic onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V
    .locals 0

    .line 50
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    return-void
.end method

.method public onPlaybackParametersChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V
    .locals 1
    .param p1, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 304
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->sendPlaybackParametersChangedInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;Z)V

    .line 305
    return-void
.end method

.method public onPrepared(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 2
    .param p1, "source"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 285
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    const/16 v1, 0x9

    invoke-interface {v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 286
    return-void
.end method

.method public onSourceInfoRefreshed(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 3
    .param p1, "source"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p2, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 276
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$MediaSourceRefreshInfo;

    invoke-direct {v1, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$MediaSourceRefreshInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    .line 277
    const/16 v2, 0x8

    invoke-interface {v0, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 278
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 279
    return-void
.end method

.method public onTrackSelectionsInvalidated()V
    .locals 2

    .line 297
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    const/16 v1, 0xb

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->sendEmptyMessage(I)Z

    .line 298
    return-void
.end method

.method public prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;ZZ)V
    .locals 2
    .param p1, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p2, "resetPosition"    # Z
    .param p3, "resetState"    # Z

    .line 178
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    .line 179
    const/4 v1, 0x0

    invoke-interface {v0, v1, p2, p3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 180
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 181
    return-void
.end method

.method public declared-synchronized release()V
    .locals 2

    monitor-enter p0

    .line 250
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->released:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->internalPlaybackThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 253
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    const/4 v1, 0x7

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->sendEmptyMessage(I)Z

    .line 254
    const/4 v0, 0x0

    .line 255
    .local v0, "wasInterrupted":Z
    :goto_0
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->released:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_1

    .line 257
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 260
    goto :goto_0

    .line 258
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;
    :catch_0
    move-exception v1

    .line 259
    .local v1, "e":Ljava/lang/InterruptedException;
    const/4 v0, 0x1

    .line 260
    .end local v1    # "e":Ljava/lang/InterruptedException;
    goto :goto_0

    .line 262
    :cond_1
    if-eqz v0, :cond_2

    .line 264
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 266
    :cond_2
    monitor-exit p0

    return-void

    .line 251
    .end local v0    # "wasInterrupted":Z
    :cond_3
    :goto_1
    monitor-exit p0

    return-void

    .line 249
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public seekTo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;IJ)V
    .locals 3
    .param p1, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .param p2, "windowIndex"    # I
    .param p3, "positionUs"    # J

    .line 196
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;

    invoke-direct {v1, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$SeekPosition;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;IJ)V

    .line 197
    const/4 v2, 0x3

    invoke-interface {v0, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 198
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 199
    return-void
.end method

.method public declared-synchronized sendMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;)V
    .locals 2
    .param p1, "message"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    monitor-enter p0

    .line 215
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->released:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->internalPlaybackThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 220
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    const/16 v1, 0xf

    invoke-interface {v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 221
    monitor-exit p0

    return-void

    .line 216
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;
    :cond_1
    :goto_0
    :try_start_1
    const-string v0, "ExoPlayerImplInternal"

    const-string v1, "Ignoring messages sent after release."

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;->markAsProcessed(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 218
    monitor-exit p0

    return-void

    .line 214
    .end local p1    # "message":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized setForegroundMode(Z)V
    .locals 4
    .param p1, "foregroundMode"    # Z

    monitor-enter p0

    .line 224
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->released:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->internalPlaybackThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    .line 227
    :cond_0
    const/16 v0, 0xe

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 228
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    const/4 v3, 0x1

    invoke-interface {v2, v0, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_2

    .line 230
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;
    :cond_1
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    .line 231
    .local v2, "processedFlag":Ljava/util/concurrent/atomic/AtomicBoolean;
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    .line 232
    invoke-interface {v3, v0, v1, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 233
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 234
    const/4 v0, 0x0

    .line 235
    .local v0, "wasInterrupted":Z
    :goto_0
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_2

    .line 237
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 240
    :goto_1
    goto :goto_0

    .line 238
    :catch_0
    move-exception v1

    .line 239
    .local v1, "e":Ljava/lang/InterruptedException;
    const/4 v0, 0x1

    .end local v1    # "e":Ljava/lang/InterruptedException;
    goto :goto_1

    .line 242
    :cond_2
    if-eqz v0, :cond_3

    .line 244
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 247
    .end local v0    # "wasInterrupted":Z
    .end local v2    # "processedFlag":Ljava/util/concurrent/atomic/AtomicBoolean;
    :cond_3
    :goto_2
    monitor-exit p0

    return-void

    .line 225
    :cond_4
    :goto_3
    monitor-exit p0

    return-void

    .line 223
    .end local p1    # "foregroundMode":Z
    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public setPlayWhenReady(Z)V
    .locals 3
    .param p1, "playWhenReady"    # Z

    .line 184
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-interface {v0, v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 185
    return-void
.end method

.method public setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V
    .locals 2
    .param p1, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 202
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    const/4 v1, 0x4

    invoke-interface {v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 203
    return-void
.end method

.method public setRepeatMode(I)V
    .locals 3
    .param p1, "repeatMode"    # I

    .line 188
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    const/16 v1, 0xc

    const/4 v2, 0x0

    invoke-interface {v0, v1, p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 189
    return-void
.end method

.method public setSeekParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)V
    .locals 2
    .param p1, "seekParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 206
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    const/4 v1, 0x5

    invoke-interface {v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 207
    return-void
.end method

.method public setShuffleModeEnabled(Z)V
    .locals 3
    .param p1, "shuffleModeEnabled"    # Z

    .line 192
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    const/4 v1, 0x0

    const/16 v2, 0xd

    invoke-interface {v0, v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 193
    return-void
.end method

.method public stop(Z)V
    .locals 3
    .param p1, "reset"    # Z

    .line 210
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->handler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;

    const/4 v1, 0x0

    const/4 v2, 0x6

    invoke-interface {v0, v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/HandlerWrapper;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 211
    return-void
.end method
