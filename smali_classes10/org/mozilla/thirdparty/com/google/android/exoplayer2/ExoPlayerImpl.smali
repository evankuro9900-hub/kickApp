.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;
.source "ExoPlayerImpl.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ExoPlayerImpl"


# instance fields
.field final emptyTrackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

.field private final eventHandler:Landroid/os/Handler;

.field private foregroundMode:Z

.field private hasPendingPrepare:Z

.field private hasPendingSeek:Z

.field private final internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

.field private final internalPlayerHandler:Landroid/os/Handler;

.field private final listeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;",
            ">;"
        }
    .end annotation
.end field

.field private maskingPeriodIndex:I

.field private maskingWindowIndex:I

.field private maskingWindowPositionMs:J

.field private mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

.field private final pendingListenerNotifications:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private pendingOperationAcks:I

.field private pendingSetPlaybackParametersAcks:I

.field private final period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

.field private playWhenReady:Z

.field private playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

.field private playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

.field private playbackSuppressionReason:I

.field private final renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

.field private repeatMode:I

.field private seekParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

.field private shuffleModeEnabled:Z

.field private final trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;


# direct methods
.method public constructor <init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;Landroid/os/Looper;)V
    .locals 12
    .param p1, "renderers"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .param p2, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p3, "loadControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .param p4, "bandwidthMeter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .param p5, "clock"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;
    .param p6, "looper"    # Landroid/os/Looper;

    .line 104
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;-><init>()V

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Init "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "ExoPlayerLib/2.11.4"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "] ["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE_DEBUG_INFO:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ExoPlayerImpl"

    invoke-static {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    array-length v0, p1

    const/4 v2, 0x0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 108
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    .line 109
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

    .line 110
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playWhenReady:Z

    .line 111
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->repeatMode:I

    .line 112
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shuffleModeEnabled:Z

    .line 113
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 114
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    array-length v3, p1

    new-array v3, v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    array-length v4, p1

    new-array v4, v4, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    const/4 v5, 0x0

    invoke-direct {v0, v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->emptyTrackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 119
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 120
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 121
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->seekParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 122
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackSuppressionReason:I

    .line 123
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$1;

    move-object/from16 v11, p6

    invoke-direct {v0, p0, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$1;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->eventHandler:Landroid/os/Handler;

    .line 130
    const-wide/16 v2, 0x0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->emptyTrackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    invoke-static {v2, v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->createDummy(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 131
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingListenerNotifications:Ljava/util/ArrayDeque;

    .line 132
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->emptyTrackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playWhenReady:Z

    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->repeatMode:I

    iget-boolean v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shuffleModeEnabled:Z

    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->eventHandler:Landroid/os/Handler;

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object/from16 v5, p4

    move-object/from16 v10, p5

    invoke-direct/range {v0 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;ZIZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    .line 144
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->getPlaybackLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayerHandler:Landroid/os/Handler;

    .line 145
    return-void
.end method

.method static synthetic access$000(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V
    .locals 0
    .param p0, "x0"    # Ljava/util/concurrent/CopyOnWriteArrayList;
    .param p1, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;

    .line 43
    invoke-static {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->invokeAll(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    return-void
.end method

.method private getResetPlaybackInfo(ZZZI)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    .locals 24
    .param p1, "resetPosition"    # Z
    .param p2, "resetState"    # Z
    .param p3, "resetError"    # Z
    .param p4, "playbackState"    # I

    .line 666
    move-object/from16 v0, p0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    if-eqz p1, :cond_0

    .line 667
    iput v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowIndex:I

    .line 668
    iput v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingPeriodIndex:I

    .line 669
    iput-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowPositionMs:J

    goto :goto_0

    .line 671
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentWindowIndex()I

    move-result v4

    iput v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowIndex:I

    .line 672
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentPeriodIndex()I

    move-result v4

    iput v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingPeriodIndex:I

    .line 673
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentPosition()J

    move-result-wide v4

    iput-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowPositionMs:J

    .line 676
    :goto_0
    if-nez p1, :cond_1

    if-eqz p2, :cond_2

    :cond_1
    const/4 v3, 0x1

    .line 678
    .end local p1    # "resetPosition":Z
    .local v3, "resetPosition":Z
    :cond_2
    nop

    .line 680
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 678
    if-eqz v3, :cond_3

    .line 679
    iget-boolean v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shuffleModeEnabled:Z

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v4, v5, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->getDummyFirstMediaPeriodId(ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object v4

    goto :goto_1

    .line 680
    :cond_3
    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    :goto_1
    move-object v7, v4

    .line 681
    .local v7, "mediaPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    if-eqz v3, :cond_4

    goto :goto_2

    :cond_4
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    :goto_2
    move-wide v8, v1

    .line 682
    .local v8, "startPositionUs":J
    if-eqz v3, :cond_5

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_3

    :cond_5
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    :goto_3
    move-wide v10, v1

    .line 683
    .local v10, "contentPositionUs":J
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 684
    if-eqz p2, :cond_6

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    goto :goto_4

    :cond_6
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    :goto_4
    move-object v6, v1

    .line 689
    if-eqz p3, :cond_7

    const/4 v1, 0x0

    goto :goto_5

    :cond_7
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    :goto_5
    move-object v13, v1

    .line 691
    if-eqz p2, :cond_8

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    goto :goto_6

    :cond_8
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    :goto_6
    move-object v15, v1

    .line 692
    if-eqz p2, :cond_9

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->emptyTrackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    goto :goto_7

    :cond_9
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    :goto_7
    move-object/from16 v16, v1

    const-wide/16 v20, 0x0

    const/4 v14, 0x0

    move-object/from16 v17, v7

    move-wide/from16 v18, v8

    move-wide/from16 v22, v8

    move/from16 v12, p4

    invoke-direct/range {v5 .. v23}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJILorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)V

    .line 683
    return-object v5
.end method

.method private handlePlaybackInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;IZI)V
    .locals 9
    .param p1, "playbackInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    .param p2, "operationAcks"    # I
    .param p3, "positionDiscontinuity"    # Z
    .param p4, "positionDiscontinuityReason"    # I

    .line 627
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    sub-int/2addr v0, p2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    .line 628
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    if-nez v0, :cond_3

    .line 629
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->startPositionUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 631
    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    iget-wide v7, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->totalBufferedDurationUs:J

    .line 632
    const-wide/16 v3, 0x0

    move-object v1, p1

    .end local p1    # "playbackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    .local v1, "playbackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    invoke-virtual/range {v1 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->copyWithNewPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object p1

    move-object v1, p1

    .end local v1    # "playbackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    .restart local p1    # "playbackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    goto :goto_0

    .line 629
    :cond_0
    move-object v1, p1

    .line 638
    .end local p1    # "playbackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    .restart local v1    # "playbackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    :goto_0
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_1

    iget-object p1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 640
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingPeriodIndex:I

    .line 641
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowIndex:I

    .line 642
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowPositionMs:J

    .line 646
    :cond_1
    iget-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->hasPendingPrepare:Z

    if-eqz p1, :cond_2

    .line 647
    move v4, v0

    goto :goto_1

    .line 648
    :cond_2
    const/4 p1, 0x2

    move v4, p1

    :goto_1
    nop

    .line 649
    .local v4, "timelineChangeReason":I
    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->hasPendingSeek:Z

    .line 650
    .local v5, "seekProcessed":Z
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->hasPendingPrepare:Z

    .line 651
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->hasPendingSeek:Z

    .line 652
    move-object v0, p0

    move v2, p3

    move v3, p4

    .end local p3    # "positionDiscontinuity":Z
    .end local p4    # "positionDiscontinuityReason":I
    .local v2, "positionDiscontinuity":Z
    .local v3, "positionDiscontinuityReason":I
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->updatePlaybackInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;ZIIZ)V

    move-object p1, v1

    goto :goto_2

    .line 628
    .end local v1    # "playbackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    .end local v2    # "positionDiscontinuity":Z
    .end local v3    # "positionDiscontinuityReason":I
    .end local v4    # "timelineChangeReason":I
    .end local v5    # "seekProcessed":Z
    .restart local p1    # "playbackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    .restart local p3    # "positionDiscontinuity":Z
    .restart local p4    # "positionDiscontinuityReason":I
    :cond_3
    move-object v1, p1

    move v2, p3

    move v3, p4

    .line 659
    .end local p3    # "positionDiscontinuity":Z
    .end local p4    # "positionDiscontinuityReason":I
    .restart local v2    # "positionDiscontinuity":Z
    .restart local v3    # "positionDiscontinuityReason":I
    :goto_2
    return-void
.end method

.method private handlePlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;Z)V
    .locals 1
    .param p1, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    .param p2, "operationAck"    # Z

    .line 611
    if-eqz p2, :cond_0

    .line 612
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingSetPlaybackParametersAcks:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingSetPlaybackParametersAcks:I

    .line 614
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingSetPlaybackParametersAcks:I

    if-nez v0, :cond_1

    .line 615
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 616
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 617
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda6;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda6;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->notifyListeners(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    .line 620
    :cond_1
    return-void
.end method

.method private static invokeAll(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V
    .locals 2
    .param p1, "listenerInvocation"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;",
            ")V"
        }
    .end annotation

    .line 844
    .local p0, "listeners":Ljava/util/concurrent/CopyOnWriteArrayList;, "Ljava/util/concurrent/CopyOnWriteArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;>;"
    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;

    .line 845
    .local v1, "listenerHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;
    invoke-virtual {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;->invoke(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    .line 846
    .end local v1    # "listenerHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;
    goto :goto_0

    .line 847
    :cond_0
    return-void
.end method

.method static synthetic lambda$handlePlaybackParameters$5(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 0
    .param p0, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

    .line 617
    invoke-interface {p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onPlaybackParametersChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    return-void
.end method

.method static synthetic lambda$notifyListeners$6(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V
    .locals 0
    .param p0, "listenerSnapshot"    # Ljava/util/concurrent/CopyOnWriteArrayList;
    .param p1, "listenerInvocation"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;

    .line 726
    invoke-static {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->invokeAll(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    return-void
.end method

.method static synthetic lambda$seekTo$3(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 1
    .param p0, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

    .line 362
    const/4 v0, 0x1

    invoke-interface {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onPositionDiscontinuity(I)V

    return-void
.end method

.method static synthetic lambda$setPlayWhenReady$0(ZZIZIZZLorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 0
    .param p0, "playWhenReadyChanged"    # Z
    .param p1, "playWhenReady"    # Z
    .param p2, "playbackState"    # I
    .param p3, "suppressionReasonChanged"    # Z
    .param p4, "playbackSuppressionReason"    # I
    .param p5, "isPlayingChanged"    # Z
    .param p6, "isPlaying"    # Z
    .param p7, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

    .line 276
    if-eqz p0, :cond_0

    .line 277
    invoke-interface {p7, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onPlayerStateChanged(ZI)V

    .line 279
    :cond_0
    if-eqz p3, :cond_1

    .line 280
    invoke-interface {p7, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onPlaybackSuppressionReasonChanged(I)V

    .line 282
    :cond_1
    if-eqz p5, :cond_2

    .line 283
    invoke-interface {p7, p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onIsPlayingChanged(Z)V

    .line 285
    :cond_2
    return-void
.end method

.method static synthetic lambda$setPlaybackParameters$4(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 0
    .param p0, "playbackParametersToNotify"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

    .line 377
    invoke-interface {p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onPlaybackParametersChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    return-void
.end method

.method static synthetic lambda$setRepeatMode$1(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 0
    .param p0, "repeatMode"    # I
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

    .line 299
    invoke-interface {p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onRepeatModeChanged(I)V

    return-void
.end method

.method static synthetic lambda$setShuffleModeEnabled$2(ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 0
    .param p0, "shuffleModeEnabled"    # Z
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

    .line 313
    invoke-interface {p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onShuffleModeEnabledChanged(Z)V

    return-void
.end method

.method private notifyListeners(Ljava/lang/Runnable;)V
    .locals 2
    .param p1, "listenerNotificationRunnable"    # Ljava/lang/Runnable;

    .line 730
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingListenerNotifications:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 731
    .local v0, "isRunningRecursiveListenerNotification":Z
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingListenerNotifications:Ljava/util/ArrayDeque;

    invoke-virtual {v1, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 732
    if-eqz v0, :cond_0

    .line 733
    return-void

    .line 735
    :cond_0
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingListenerNotifications:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 736
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingListenerNotifications:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 737
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingListenerNotifications:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    goto :goto_0

    .line 739
    :cond_1
    return-void
.end method

.method private notifyListeners(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V
    .locals 2
    .param p1, "listenerInvocation"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;

    .line 725
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V

    .line 726
    .local v0, "listenerSnapshot":Ljava/util/concurrent/CopyOnWriteArrayList;, "Ljava/util/concurrent/CopyOnWriteArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;>;"
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda5;

    invoke-direct {v1, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda5;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->notifyListeners(Ljava/lang/Runnable;)V

    .line 727
    return-void
.end method

.method private periodPositionUsToWindowPositionMs(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;J)J
    .locals 5
    .param p1, "periodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p2, "positionUs"    # J

    .line 742
    invoke-static {p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v0

    .line 743
    .local v0, "positionMs":J
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 744
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getPositionInWindowMs()J

    move-result-wide v2

    add-long/2addr v0, v2

    .line 745
    return-wide v0
.end method

.method private shouldMaskPosition()Z
    .locals 1

    .line 749
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private updatePlaybackInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;ZIIZ)V
    .locals 13
    .param p1, "playbackInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    .param p2, "positionDiscontinuity"    # Z
    .param p3, "positionDiscontinuityReason"    # I
    .param p4, "timelineChangeReason"    # I
    .param p5, "seekProcessed"    # Z

    .line 705
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlaying()Z

    move-result v0

    .line 707
    .local v0, "previousIsPlaying":Z
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 708
    .local v3, "previousPlaybackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 709
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlaying()Z

    move-result v12

    .line 710
    .local v12, "isPlaying":Z
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

    iget-boolean v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playWhenReady:Z

    if-eq v0, v12, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    move v11, v2

    move-object v2, p1

    move v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    move/from16 v9, p5

    invoke-direct/range {v1 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$PlaybackInfoUpdate;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;Ljava/util/concurrent/CopyOnWriteArrayList;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;ZIIZZZ)V

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->notifyListeners(Ljava/lang/Runnable;)V

    .line 722
    return-void
.end method


# virtual methods
.method public addListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 2
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

    .line 183
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;

    invoke-direct {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    .line 184
    return-void
.end method

.method public createMessage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;
    .locals 6
    .param p1, "target"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;

    .line 452
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 456
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentWindowIndex()I

    move-result v4

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayerHandler:Landroid/os/Handler;

    move-object v2, p1

    .end local p1    # "target":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;
    .local v2, "target":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Sender;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage$Target;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;ILandroid/os/Handler;)V

    .line 452
    return-object v0
.end method

.method public getApplicationLooper()Landroid/os/Looper;
    .locals 1

    .line 178
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->eventHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0
.end method

.method public getAudioComponent()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$AudioComponent;
    .locals 1

    .line 150
    const/4 v0, 0x0

    return-object v0
.end method

.method public getBufferedPosition()J
    .locals 2

    .line 503
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlayingAd()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 504
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 505
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->bufferedPositionUs:J

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v0

    goto :goto_0

    .line 506
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getDuration()J

    move-result-wide v0

    .line 504
    :goto_0
    return-wide v0

    .line 508
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getContentBufferedPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public getContentBufferedPosition()J
    .locals 5

    .line 545
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shouldMaskPosition()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 546
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowPositionMs:J

    return-wide v0

    .line 548
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    cmp-long v0, v0, v2

    .line 552
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 548
    if-eqz v0, :cond_1

    .line 550
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentWindowIndex()I

    move-result v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->getDurationMs()J

    move-result-wide v0

    return-wide v0

    .line 552
    :cond_1
    iget-wide v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->bufferedPositionUs:J

    .line 553
    .local v0, "contentBufferedPositionUs":J
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 554
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 555
    invoke-virtual {v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v2

    .line 556
    .local v2, "loadingPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    .line 557
    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdGroupTimeUs(I)J

    move-result-wide v0

    .line 558
    const-wide/high16 v3, -0x8000000000000000L

    cmp-long v3, v0, v3

    if-nez v3, :cond_2

    .line 559
    iget-wide v0, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->durationUs:J

    .line 562
    .end local v2    # "loadingPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    :cond_2
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->loadingMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-direct {p0, v2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->periodPositionUsToWindowPositionMs(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;J)J

    move-result-wide v2

    return-wide v2
.end method

.method public getContentPosition()J
    .locals 4

    .line 533
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlayingAd()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 534
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 535
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 536
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentWindowIndex()I

    move-result v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->getDefaultPositionMs()J

    move-result-wide v0

    goto :goto_0

    .line 537
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getPositionInWindowMs()J

    move-result-wide v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    invoke-static {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v2

    add-long/2addr v0, v2

    .line 535
    :goto_0
    return-wide v0

    .line 539
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getCurrentPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public getCurrentAdGroupIndex()I
    .locals 1

    .line 523
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlayingAd()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

.method public getCurrentAdIndexInAdGroup()I
    .locals 1

    .line 528
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlayingAd()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

.method public getCurrentPeriodIndex()I
    .locals 2

    .line 462
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shouldMaskPosition()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 463
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingPeriodIndex:I

    return v0

    .line 465
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public getCurrentPosition()J
    .locals 3

    .line 492
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shouldMaskPosition()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 493
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowPositionMs:J

    return-wide v0

    .line 494
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v0

    .line 497
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 494
    if-eqz v0, :cond_1

    .line 495
    iget-wide v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v0

    return-wide v0

    .line 497
    :cond_1
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->positionUs:J

    invoke-direct {p0, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->periodPositionUsToWindowPositionMs(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getCurrentTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .locals 1

    .line 588
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    return-object v0
.end method

.method public getCurrentTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .locals 1

    .line 578
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    return-object v0
.end method

.method public getCurrentTrackSelections()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;
    .locals 1

    .line 583
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    return-object v0
.end method

.method public getCurrentWindowIndex()I
    .locals 3

    .line 471
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shouldMaskPosition()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 472
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowIndex:I

    return v0

    .line 474
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v0

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    return v0
.end method

.method public getDuration()J
    .locals 5

    .line 481
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlayingAd()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 482
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 483
    .local v0, "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 484
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdDurationUs(II)J

    move-result-wide v1

    .line 485
    .local v1, "adDurationUs":J
    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v3

    return-wide v3

    .line 487
    .end local v0    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .end local v1    # "adDurationUs":J
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getContentDuration()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMetadataComponent()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$MetadataComponent;
    .locals 1

    .line 168
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPlayWhenReady()Z
    .locals 1

    .line 291
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playWhenReady:Z

    return v0
.end method

.method public getPlaybackError()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
    .locals 1

    .line 211
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    return-object v0
.end method

.method public getPlaybackLooper()Landroid/os/Looper;
    .locals 1

    .line 173
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->getPlaybackLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0
.end method

.method public getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    .locals 1

    .line 382
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    return-object v0
.end method

.method public getPlaybackState()I
    .locals 1

    .line 199
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    return v0
.end method

.method public getPlaybackSuppressionReason()I
    .locals 1

    .line 205
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackSuppressionReason:I

    return v0
.end method

.method public getRendererCount()I
    .locals 1

    .line 568
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    array-length v0, v0

    return v0
.end method

.method public getRendererType(I)I
    .locals 1
    .param p1, "index"    # I

    .line 573
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->renderers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    aget-object v0, v0, p1

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getTrackType()I

    move-result v0

    return v0
.end method

.method public getRepeatMode()I
    .locals 1

    .line 305
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->repeatMode:I

    return v0
.end method

.method public getSeekParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;
    .locals 1

    .line 398
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->seekParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    return-object v0
.end method

.method public getShuffleModeEnabled()Z
    .locals 1

    .line 319
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shuffleModeEnabled:Z

    return v0
.end method

.method public getTextComponent()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$TextComponent;
    .locals 1

    .line 162
    const/4 v0, 0x0

    return-object v0
.end method

.method public getTotalBufferedDuration()J
    .locals 2

    .line 513
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->totalBufferedDurationUs:J

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getVideoComponent()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$VideoComponent;
    .locals 1

    .line 156
    const/4 v0, 0x0

    return-object v0
.end method

.method handleEvent(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 593
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    .line 605
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 602
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    iget v3, p1, Landroid/os/Message;->arg1:I

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->handlePlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;Z)V

    .line 603
    goto :goto_2

    .line 595
    :pswitch_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v3, p1, Landroid/os/Message;->arg1:I

    iget v4, p1, Landroid/os/Message;->arg2:I

    const/4 v5, -0x1

    if-eq v4, v5, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    iget v2, p1, Landroid/os/Message;->arg2:I

    invoke-direct {p0, v0, v3, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->handlePlaybackInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;IZI)V

    .line 600
    nop

    .line 607
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public isLoading()Z
    .locals 1

    .line 324
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-boolean v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->isLoading:Z

    return v0
.end method

.method public isPlayingAd()Z
    .locals 1

    .line 518
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shouldMaskPosition()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V
    .locals 1
    .param p1, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 223
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;ZZ)V

    .line 224
    return-void
.end method

.method public prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;ZZ)V
    .locals 8
    .param p1, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p2, "resetPosition"    # Z
    .param p3, "resetState"    # Z

    .line 228
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 229
    nop

    .line 230
    const/4 v0, 0x1

    const/4 v1, 0x2

    invoke-direct {p0, p2, p3, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getResetPlaybackInfo(ZZZI)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v3

    .line 239
    .local v3, "playbackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->hasPendingPrepare:Z

    .line 240
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    .line 241
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;ZZ)V

    .line 242
    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x4

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->updatePlaybackInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;ZIIZ)V

    .line 248
    return-void
.end method

.method public release()V
    .locals 3

    .line 436
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Release "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ExoPlayerLib/2.11.4"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE_DEBUG_INFO:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 438
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerLibraryInfo;->registeredModules()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 436
    const-string v1, "ExoPlayerImpl"

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 439
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 440
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->release()V

    .line 441
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->eventHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 442
    nop

    .line 443
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getResetPlaybackInfo(ZZZI)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 448
    return-void
.end method

.method public removeListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 3
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

    .line 188
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;

    .line 189
    .local v1, "listenerHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 190
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;->release()V

    .line 191
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 193
    .end local v1    # "listenerHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;
    :cond_0
    goto :goto_0

    .line 194
    :cond_1
    return-void
.end method

.method public retry()V
    .locals 2

    .line 216
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 217
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;ZZ)V

    .line 219
    :cond_0
    return-void
.end method

.method public seekTo(IJ)V
    .locals 7
    .param p1, "windowIndex"    # I
    .param p2, "positionMs"    # J

    .line 329
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 330
    .local v1, "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    if-ltz p1, :cond_6

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    goto :goto_0

    :cond_0
    move v4, p1

    goto/16 :goto_4

    .line 333
    :cond_1
    :goto_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->hasPendingSeek:Z

    .line 334
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    add-int/2addr v2, v0

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    .line 335
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlayingAd()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 339
    const-string v2, "ExoPlayerImpl"

    const-string v4, "seekTo ignored because an ad is playing"

    invoke-static {v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->eventHandler:Landroid/os/Handler;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 341
    const/4 v5, -0x1

    invoke-virtual {v2, v3, v0, v5, v4}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 346
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 347
    return-void

    .line 349
    :cond_2
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowIndex:I

    .line 350
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v0

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v0, :cond_4

    .line 351
    cmp-long v0, p2, v4

    if-nez v0, :cond_3

    const-wide/16 v4, 0x0

    goto :goto_1

    :cond_3
    move-wide v4, p2

    :goto_1
    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowPositionMs:J

    .line 352
    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingPeriodIndex:I

    move v4, p1

    goto :goto_3

    .line 354
    :cond_4
    cmp-long v0, p2, v4

    if-nez v0, :cond_5

    .line 355
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v1, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->getDefaultPositionUs()J

    move-result-wide v2

    goto :goto_2

    :cond_5
    invoke-static {p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->msToUs(J)J

    move-result-wide v2

    :goto_2
    move-wide v5, v2

    .line 356
    .local v5, "windowPositionUs":J
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 357
    move v4, p1

    .end local p1    # "windowIndex":I
    .local v4, "windowIndex":I
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;IJ)Landroid/util/Pair;

    move-result-object p1

    .line 358
    .local p1, "periodUidAndPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    invoke-static {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v2

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingWindowPositionMs:J

    .line 359
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->maskingPeriodIndex:I

    .line 361
    .end local v5    # "windowPositionUs":J
    .end local p1    # "periodUidAndPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    :goto_3
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-static {p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->msToUs(J)J

    move-result-wide v2

    invoke-virtual {p1, v1, v4, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->seekTo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;IJ)V

    .line 362
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda3;

    invoke-direct {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda3;-><init>()V

    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->notifyListeners(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    .line 363
    return-void

    .line 330
    .end local v4    # "windowIndex":I
    .local p1, "windowIndex":I
    :cond_6
    move v4, p1

    .line 331
    .end local p1    # "windowIndex":I
    .restart local v4    # "windowIndex":I
    :goto_4
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/IllegalSeekPositionException;

    invoke-direct {p1, v1, v4, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/IllegalSeekPositionException;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;IJ)V

    throw p1
.end method

.method public setForegroundMode(Z)V
    .locals 1
    .param p1, "foregroundMode"    # Z

    .line 403
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->foregroundMode:Z

    if-eq v0, p1, :cond_0

    .line 404
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->foregroundMode:Z

    .line 405
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setForegroundMode(Z)V

    .line 407
    :cond_0
    return-void
.end method

.method public setPlayWhenReady(Z)V
    .locals 1
    .param p1, "playWhenReady"    # Z

    .line 253
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->setPlayWhenReady(ZI)V

    .line 254
    return-void
.end method

.method public setPlayWhenReady(ZI)V
    .locals 11
    .param p1, "playWhenReady"    # Z
    .param p2, "playbackSuppressionReason"    # I

    .line 258
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlaying()Z

    move-result v8

    .line 259
    .local v8, "oldIsPlaying":Z
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playWhenReady:Z

    const/4 v1, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackSuppressionReason:I

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    move v9, v0

    .line 261
    .local v9, "oldInternalPlayWhenReady":Z
    if-eqz p1, :cond_1

    if-nez p2, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    move v0, v3

    :goto_1
    move v10, v0

    .line 263
    .local v10, "internalPlayWhenReady":Z
    if-eq v9, v10, :cond_2

    .line 264
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setPlayWhenReady(Z)V

    .line 266
    :cond_2
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playWhenReady:Z

    if-eq v0, p1, :cond_3

    move v0, v1

    goto :goto_2

    :cond_3
    move v0, v3

    .line 267
    .local v0, "playWhenReadyChanged":Z
    :goto_2
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackSuppressionReason:I

    if-eq v4, p2, :cond_4

    move v4, v1

    goto :goto_3

    :cond_4
    move v4, v3

    .line 268
    .local v4, "suppressionReasonChanged":Z
    :goto_3
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playWhenReady:Z

    .line 269
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackSuppressionReason:I

    .line 270
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->isPlaying()Z

    move-result v7

    .line 271
    .local v7, "isPlaying":Z
    if-eq v8, v7, :cond_5

    move v6, v1

    goto :goto_4

    :cond_5
    move v6, v3

    .line 272
    .local v6, "isPlayingChanged":Z
    :goto_4
    if-nez v0, :cond_7

    if-nez v4, :cond_7

    if-eqz v6, :cond_6

    goto :goto_5

    :cond_6
    move v1, v0

    goto :goto_6

    .line 273
    :cond_7
    :goto_5
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    iget v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->playbackState:I

    .line 274
    .local v3, "playbackState":I
    move v1, v0

    .end local v0    # "playWhenReadyChanged":Z
    .local v1, "playWhenReadyChanged":Z
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;

    move v2, p1

    move v5, p2

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda2;-><init>(ZZIZIZZ)V

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->notifyListeners(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    .line 287
    .end local v3    # "playbackState":I
    :goto_6
    return-void
.end method

.method public setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V
    .locals 2
    .param p1, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 367
    if-nez p1, :cond_0

    .line 368
    sget-object p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 370
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 371
    return-void

    .line 373
    :cond_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingSetPlaybackParametersAcks:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingSetPlaybackParametersAcks:I

    .line 374
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 375
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    .line 376
    move-object v0, p1

    .line 377
    .local v0, "playbackParametersToNotify":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->notifyListeners(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    .line 378
    return-void
.end method

.method public setRepeatMode(I)V
    .locals 1
    .param p1, "repeatMode"    # I

    .line 296
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->repeatMode:I

    if-eq v0, p1, :cond_0

    .line 297
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->repeatMode:I

    .line 298
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setRepeatMode(I)V

    .line 299
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->notifyListeners(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    .line 301
    :cond_0
    return-void
.end method

.method public setSeekParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)V
    .locals 1
    .param p1, "seekParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 387
    if-nez p1, :cond_0

    .line 388
    sget-object p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 390
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->seekParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 391
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->seekParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 392
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setSeekParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)V

    .line 394
    :cond_1
    return-void
.end method

.method public setShuffleModeEnabled(Z)V
    .locals 1
    .param p1, "shuffleModeEnabled"    # Z

    .line 310
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shuffleModeEnabled:Z

    if-eq v0, p1, :cond_0

    .line 311
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->shuffleModeEnabled:Z

    .line 312
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->setShuffleModeEnabled(Z)V

    .line 313
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda4;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda4;-><init>(Z)V

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->notifyListeners(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V

    .line 315
    :cond_0
    return-void
.end method

.method public stop(Z)V
    .locals 7
    .param p1, "reset"    # Z

    .line 411
    if-eqz p1, :cond_0

    .line 412
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 414
    :cond_0
    nop

    .line 415
    const/4 v0, 0x1

    invoke-direct {p0, p1, p1, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->getResetPlaybackInfo(ZZZI)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    move-result-object v2

    .line 424
    .local v2, "playbackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->pendingOperationAcks:I

    .line 425
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->internalPlayer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;->stop(Z)V

    .line 426
    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x4

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->updatePlaybackInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;ZIIZ)V

    .line 432
    return-void
.end method
