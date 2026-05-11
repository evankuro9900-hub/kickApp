.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;
.super Ljava/lang/Object;
.source "PlaybackStatsListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PlaybackStatsTracker"
.end annotation


# instance fields
.field private audioFormatBitrateTimeProduct:J

.field private final audioFormatHistory:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;>;"
        }
    .end annotation
.end field

.field private audioFormatTimeMs:J

.field private audioUnderruns:J

.field private bandwidthBytes:J

.field private bandwidthTimeMs:J

.field private currentAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private currentPlaybackSpeed:F

.field private currentPlaybackState:I

.field private currentPlaybackStateStartTimeMs:J

.field private currentVideoFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private droppedFrames:J

.field private fatalErrorCount:I

.field private final fatalErrorHistory:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;",
            "Ljava/lang/Exception;",
            ">;>;"
        }
    .end annotation
.end field

.field private firstReportedTimeMs:J

.field private hasBeenReady:Z

.field private hasEnded:Z

.field private hasFatalError:Z

.field private initialAudioFormatBitrate:J

.field private initialVideoFormatBitrate:J

.field private initialVideoFormatHeight:I

.field private final isAd:Z

.field private isFinished:Z

.field private isForeground:Z

.field private isInterruptedByAd:Z

.field private isJoinTimeInvalid:Z

.field private isSeeking:Z

.field private isSuppressed:Z

.field private final keepHistory:Z

.field private lastAudioFormatStartTimeMs:J

.field private lastRebufferStartTimeMs:J

.field private lastVideoFormatStartTimeMs:J

.field private maxRebufferTimeMs:J

.field private final mediaTimeHistory:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[J>;"
        }
    .end annotation
.end field

.field private nonFatalErrorCount:I

.field private final nonFatalErrorHistory:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;",
            "Ljava/lang/Exception;",
            ">;>;"
        }
    .end annotation
.end field

.field private pauseBufferCount:I

.field private pauseCount:I

.field private playWhenReady:Z

.field private final playbackStateDurationsMs:[J

.field private final playbackStateHistory:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private playerPlaybackState:I

.field private rebufferCount:I

.field private seekCount:I

.field private startedLoading:Z

.field private videoFormatBitrateTimeMs:J

.field private videoFormatBitrateTimeProduct:J

.field private videoFormatHeightTimeMs:J

.field private videoFormatHeightTimeProduct:J

.field private final videoFormatHistory:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 4
    .param p1, "keepHistory"    # Z
    .param p2, "startTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 494
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 495
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->keepHistory:Z

    .line 496
    const/16 v0, 0x10

    new-array v0, v0, [J

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->playbackStateDurationsMs:[J

    .line 497
    if-eqz p1, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->playbackStateHistory:Ljava/util/List;

    .line 498
    if-eqz p1, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_1

    :cond_1
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_1
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->mediaTimeHistory:Ljava/util/List;

    .line 499
    if-eqz p1, :cond_2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_2

    :cond_2
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_2
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->videoFormatHistory:Ljava/util/List;

    .line 500
    if-eqz p1, :cond_3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_3

    :cond_3
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_3
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->audioFormatHistory:Ljava/util/List;

    .line 501
    if-eqz p1, :cond_4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_4

    :cond_4
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_4
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->fatalErrorHistory:Ljava/util/List;

    .line 502
    if-eqz p1, :cond_5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_5

    :cond_5
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_5
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->nonFatalErrorHistory:Ljava/util/List;

    .line 503
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    .line 504
    iget-wide v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->realtimeMs:J

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackStateStartTimeMs:J

    .line 505
    const/4 v1, 0x1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->playerPlaybackState:I

    .line 506
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->firstReportedTimeMs:J

    .line 507
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maxRebufferTimeMs:J

    .line 508
    iget-object v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    if-eqz v2, :cond_6

    iget-object v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v2

    if-eqz v2, :cond_6

    move v0, v1

    :cond_6
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isAd:Z

    .line 509
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->initialAudioFormatBitrate:J

    .line 510
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->initialVideoFormatBitrate:J

    .line 511
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->initialVideoFormatHeight:I

    .line 512
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackSpeed:F

    .line 513
    return-void
.end method

.method private guessMediaTimeBasedOnElapsedRealtime(J)[J
    .locals 12
    .param p1, "realtimeMs"    # J

    .line 955
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->mediaTimeHistory:Ljava/util/List;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->mediaTimeHistory:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 956
    .local v0, "previousKnownMediaTimeHistory":[J
    const/4 v1, 0x0

    aget-wide v3, v0, v1

    .line 957
    .local v3, "previousRealtimeMs":J
    aget-wide v5, v0, v2

    .line 958
    .local v5, "previousMediaTimeMs":J
    sub-long v7, p1, v3

    long-to-float v7, v7

    iget v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackSpeed:F

    mul-float/2addr v7, v8

    float-to-long v7, v7

    .line 960
    .local v7, "elapsedMediaTimeEstimateMs":J
    add-long v9, v5, v7

    .line 961
    .local v9, "mediaTimeEstimateMs":J
    const/4 v11, 0x2

    new-array v11, v11, [J

    aput-wide p1, v11, v1

    aput-wide v9, v11, v2

    return-object v11
.end method

.method private static isInvalidJoinTransition(II)Z
    .locals 4
    .param p0, "oldState"    # I
    .param p1, "newState"    # I

    .line 1045
    const/16 v0, 0xe

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq p0, v3, :cond_0

    if-eq p0, v2, :cond_0

    if-eq p0, v0, :cond_0

    .line 1048
    return v1

    .line 1050
    :cond_0
    if-eq p1, v3, :cond_1

    if-eq p1, v2, :cond_1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/16 v0, 0x9

    if-eq p1, v0, :cond_1

    const/16 v0, 0xb

    if-eq p1, v0, :cond_1

    move v1, v3

    :cond_1
    return v1
.end method

.method private static isPausedState(I)Z
    .locals 1
    .param p0, "state"    # I

    .line 1033
    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/4 v0, 0x7

    if-ne p0, v0, :cond_0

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

.method private static isReadyState(I)Z
    .locals 1
    .param p0, "state"    # I

    .line 1027
    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/16 v0, 0x9

    if-ne p0, v0, :cond_0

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

.method private static isRebufferingState(I)Z
    .locals 1
    .param p0, "state"    # I

    .line 1038
    const/4 v0, 0x6

    if-eq p0, v0, :cond_1

    const/4 v0, 0x7

    if-eq p0, v0, :cond_1

    const/16 v0, 0xa

    if-ne p0, v0, :cond_0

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

.method private maybeRecordAudioFormatTime(J)V
    .locals 6
    .param p1, "nowMs"    # J

    .line 1016
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 1019
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->lastAudioFormatStartTimeMs:J

    sub-long v0, p1, v0

    long-to-float v0, v0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackSpeed:F

    mul-float/2addr v0, v1

    float-to-long v0, v0

    .line 1020
    .local v0, "mediaDurationMs":J
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->audioFormatTimeMs:J

    add-long/2addr v2, v0

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->audioFormatTimeMs:J

    .line 1021
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->audioFormatBitrateTimeProduct:J

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    int-to-long v4, v4

    mul-long/2addr v4, v0

    add-long/2addr v2, v4

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->audioFormatBitrateTimeProduct:J

    .line 1023
    .end local v0    # "mediaDurationMs":J
    :cond_0
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->lastAudioFormatStartTimeMs:J

    .line 1024
    return-void
.end method

.method private maybeRecordVideoFormatTime(J)V
    .locals 8
    .param p1, "nowMs"    # J

    .line 1000
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentVideoFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-eqz v0, :cond_1

    .line 1002
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->lastVideoFormatStartTimeMs:J

    sub-long v0, p1, v0

    long-to-float v0, v0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackSpeed:F

    mul-float/2addr v0, v1

    float-to-long v0, v0

    .line 1003
    .local v0, "mediaDurationMs":J
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentVideoFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    .line 1004
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->videoFormatHeightTimeMs:J

    add-long/2addr v4, v0

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->videoFormatHeightTimeMs:J

    .line 1005
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->videoFormatHeightTimeProduct:J

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentVideoFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    int-to-long v6, v2

    mul-long/2addr v6, v0

    add-long/2addr v4, v6

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->videoFormatHeightTimeProduct:J

    .line 1007
    :cond_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentVideoFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    if-eq v2, v3, :cond_1

    .line 1008
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->videoFormatBitrateTimeMs:J

    add-long/2addr v2, v0

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->videoFormatBitrateTimeMs:J

    .line 1009
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->videoFormatBitrateTimeProduct:J

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentVideoFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    int-to-long v4, v4

    mul-long/2addr v4, v0

    add-long/2addr v2, v4

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->videoFormatBitrateTimeProduct:J

    .line 1012
    .end local v0    # "mediaDurationMs":J
    :cond_1
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->lastVideoFormatStartTimeMs:J

    .line 1013
    return-void
.end method

.method private maybeUpdateAudioFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 4
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "newFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 984
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 985
    return-void

    .line 987
    :cond_0
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->realtimeMs:J

    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeRecordAudioFormatTime(J)V

    .line 988
    if-eqz p2, :cond_1

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->initialAudioFormatBitrate:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 991
    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    int-to-long v0, v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->initialAudioFormatBitrate:J

    .line 993
    :cond_1
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 994
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->keepHistory:Z

    if-eqz v0, :cond_2

    .line 995
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->audioFormatHistory:Ljava/util/List;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {p1, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 997
    :cond_2
    return-void
.end method

.method private maybeUpdateMaxRebufferTimeMs(J)V
    .locals 6
    .param p1, "nowMs"    # J

    .line 925
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isRebufferingState(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 926
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->lastRebufferStartTimeMs:J

    sub-long v0, p1, v0

    .line 927
    .local v0, "rebufferDurationMs":J
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maxRebufferTimeMs:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, v2, v4

    if-eqz v2, :cond_0

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maxRebufferTimeMs:J

    cmp-long v2, v0, v2

    if-lez v2, :cond_1

    .line 928
    :cond_0
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maxRebufferTimeMs:J

    .line 931
    .end local v0    # "rebufferDurationMs":J
    :cond_1
    return-void
.end method

.method private maybeUpdateMediaTimeHistory(JJ)V
    .locals 9
    .param p1, "realtimeMs"    # J
    .param p3, "mediaTimeMs"    # J

    .line 934
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->keepHistory:Z

    if-nez v0, :cond_0

    .line 935
    return-void

    .line 937
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x2

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v6, 0x1

    if-eq v0, v1, :cond_2

    .line 938
    cmp-long v0, p3, v4

    if-nez v0, :cond_1

    .line 939
    return-void

    .line 941
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->mediaTimeHistory:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 942
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->mediaTimeHistory:Ljava/util/List;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->mediaTimeHistory:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v6

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    aget-wide v7, v0, v6

    .line 943
    .local v7, "previousMediaTimeMs":J
    cmp-long v0, v7, p3

    if-eqz v0, :cond_2

    .line 944
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->mediaTimeHistory:Ljava/util/List;

    new-array v1, v3, [J

    aput-wide p1, v1, v2

    aput-wide v7, v1, v6

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 948
    .end local v7    # "previousMediaTimeMs":J
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->mediaTimeHistory:Ljava/util/List;

    .line 949
    cmp-long v1, p3, v4

    if-nez v1, :cond_3

    .line 950
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->guessMediaTimeBasedOnElapsedRealtime(J)[J

    move-result-object v1

    goto :goto_0

    .line 951
    :cond_3
    new-array v1, v3, [J

    aput-wide p1, v1, v2

    aput-wide p3, v1, v6

    .line 948
    :goto_0
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 952
    return-void
.end method

.method private maybeUpdatePlaybackState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Z)V
    .locals 10
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "belongsToPlayback"    # Z

    .line 827
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->resolveNewPlaybackState()I

    move-result v0

    .line 828
    .local v0, "newPlaybackState":I
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    if-ne v0, v1, :cond_0

    .line 829
    return-void

    .line 831
    :cond_0
    iget-wide v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->realtimeMs:J

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackStateStartTimeMs:J

    cmp-long v1, v1, v3

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ltz v1, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 833
    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->realtimeMs:J

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackStateStartTimeMs:J

    sub-long/2addr v4, v6

    .line 834
    .local v4, "stateDurationMs":J
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->playbackStateDurationsMs:[J

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    aget-wide v7, v1, v6

    add-long/2addr v7, v4

    aput-wide v7, v1, v6

    .line 835
    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->firstReportedTimeMs:J

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v6, v8

    if-nez v1, :cond_2

    .line 836
    iget-wide v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->realtimeMs:J

    iput-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->firstReportedTimeMs:J

    .line 838
    :cond_2
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isJoinTimeInvalid:Z

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    invoke-static {v6, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isInvalidJoinTransition(II)Z

    move-result v6

    or-int/2addr v1, v6

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isJoinTimeInvalid:Z

    .line 839
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->hasBeenReady:Z

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isReadyState(I)Z

    move-result v6

    or-int/2addr v1, v6

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->hasBeenReady:Z

    .line 840
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->hasEnded:Z

    const/16 v6, 0xb

    if-ne v0, v6, :cond_3

    move v2, v3

    :cond_3
    or-int/2addr v1, v2

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->hasEnded:Z

    .line 841
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isPausedState(I)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isPausedState(I)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 842
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->pauseCount:I

    add-int/2addr v1, v3

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->pauseCount:I

    .line 844
    :cond_4
    const/4 v1, 0x5

    if-ne v0, v1, :cond_5

    .line 845
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->seekCount:I

    add-int/2addr v1, v3

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->seekCount:I

    .line 847
    :cond_5
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isRebufferingState(I)Z

    move-result v1

    if-nez v1, :cond_6

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isRebufferingState(I)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 848
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->rebufferCount:I

    add-int/2addr v1, v3

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->rebufferCount:I

    .line 849
    iget-wide v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->realtimeMs:J

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->lastRebufferStartTimeMs:J

    .line 851
    :cond_6
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isRebufferingState(I)Z

    move-result v1

    if-eqz v1, :cond_7

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    const/4 v2, 0x7

    if-eq v1, v2, :cond_7

    if-ne v0, v2, :cond_7

    .line 854
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->pauseBufferCount:I

    add-int/2addr v1, v3

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->pauseBufferCount:I

    .line 857
    :cond_7
    iget-wide v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->realtimeMs:J

    .line 859
    if-eqz p2, :cond_8

    iget-wide v8, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->eventPlaybackPositionMs:J

    .line 857
    :cond_8
    invoke-direct {p0, v1, v2, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdateMediaTimeHistory(JJ)V

    .line 860
    iget-wide v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->realtimeMs:J

    invoke-direct {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdateMaxRebufferTimeMs(J)V

    .line 861
    iget-wide v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->realtimeMs:J

    invoke-direct {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeRecordVideoFormatTime(J)V

    .line 862
    iget-wide v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->realtimeMs:J

    invoke-direct {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeRecordAudioFormatTime(J)V

    .line 864
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    .line 865
    iget-wide v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->realtimeMs:J

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackStateStartTimeMs:J

    .line 866
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->keepHistory:Z

    if-eqz v1, :cond_9

    .line 867
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->playbackStateHistory:Ljava/util/List;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1, v2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 869
    :cond_9
    return-void
.end method

.method private maybeUpdateVideoFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 6
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "newFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 965
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentVideoFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 966
    return-void

    .line 968
    :cond_0
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->realtimeMs:J

    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeRecordVideoFormatTime(J)V

    .line 969
    if-eqz p2, :cond_2

    .line 970
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->initialVideoFormatHeight:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    if-eq v0, v1, :cond_1

    .line 971
    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->initialVideoFormatHeight:I

    .line 973
    :cond_1
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->initialVideoFormatBitrate:J

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-nez v0, :cond_2

    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    if-eq v0, v1, :cond_2

    .line 974
    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    int-to-long v0, v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->initialVideoFormatBitrate:J

    .line 977
    :cond_2
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentVideoFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 978
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->keepHistory:Z

    if-eqz v0, :cond_3

    .line 979
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->videoFormatHistory:Ljava/util/List;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentVideoFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {p1, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 981
    :cond_3
    return-void
.end method

.method private resolveNewPlaybackState()I
    .locals 6

    .line 872
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isFinished:Z

    const/16 v1, 0xb

    if-eqz v0, :cond_1

    .line 874
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    if-ne v0, v1, :cond_0

    .line 875
    goto :goto_0

    .line 876
    :cond_0
    const/16 v1, 0xf

    .line 874
    :goto_0
    return v1

    .line 877
    :cond_1
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isSeeking:Z

    const/4 v2, 0x5

    if-eqz v0, :cond_2

    .line 879
    return v2

    .line 880
    :cond_2
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->hasFatalError:Z

    if-eqz v0, :cond_3

    .line 881
    const/16 v0, 0xd

    return v0

    .line 882
    :cond_3
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isForeground:Z

    const/4 v3, 0x1

    if-nez v0, :cond_5

    .line 884
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->startedLoading:Z

    if-eqz v0, :cond_4

    .line 885
    goto :goto_1

    .line 886
    :cond_4
    const/4 v3, 0x0

    .line 884
    :goto_1
    return v3

    .line 887
    :cond_5
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isInterruptedByAd:Z

    const/16 v4, 0xe

    if-eqz v0, :cond_6

    .line 888
    return v4

    .line 889
    :cond_6
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->playerPlaybackState:I

    const/4 v5, 0x4

    if-ne v0, v5, :cond_7

    .line 890
    return v1

    .line 891
    :cond_7
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->playerPlaybackState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_e

    .line 892
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    if-eqz v0, :cond_d

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    if-eq v0, v3, :cond_d

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    if-eq v0, v1, :cond_d

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    if-ne v0, v4, :cond_8

    goto :goto_4

    .line 898
    :cond_8
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    const/16 v1, 0x8

    if-eq v0, v2, :cond_c

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    if-ne v0, v1, :cond_9

    goto :goto_3

    .line 902
    :cond_9
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->playWhenReady:Z

    if-nez v0, :cond_a

    .line 903
    const/4 v0, 0x7

    return v0

    .line 905
    :cond_a
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isSuppressed:Z

    if-eqz v0, :cond_b

    .line 906
    const/16 v0, 0xa

    goto :goto_2

    .line 907
    :cond_b
    const/4 v0, 0x6

    .line 905
    :goto_2
    return v0

    .line 900
    :cond_c
    :goto_3
    return v1

    .line 896
    :cond_d
    :goto_4
    return v1

    .line 908
    :cond_e
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->playerPlaybackState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_11

    .line 909
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->playWhenReady:Z

    if-nez v0, :cond_f

    .line 910
    return v5

    .line 912
    :cond_f
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isSuppressed:Z

    if-eqz v0, :cond_10

    .line 913
    const/16 v1, 0x9

    goto :goto_5

    .line 914
    :cond_10
    nop

    .line 912
    :goto_5
    return v1

    .line 915
    :cond_11
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->playerPlaybackState:I

    if-ne v0, v3, :cond_12

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    if-eqz v0, :cond_12

    .line 919
    const/16 v0, 0xc

    return v0

    .line 921
    :cond_12
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    return v0
.end method


# virtual methods
.method public build(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;
    .locals 67
    .param p1, "isFinal"    # Z

    .line 756
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->playbackStateDurationsMs:[J

    .line 757
    .local v1, "playbackStateDurationsMs":[J
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->mediaTimeHistory:Ljava/util/List;

    .line 758
    .local v2, "mediaTimeHistory":Ljava/util/List;, "Ljava/util/List<[J>;"
    const-wide/16 v3, 0x0

    if-nez p1, :cond_1

    .line 759
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 760
    .local v5, "buildTimeMs":J
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->playbackStateDurationsMs:[J

    .line 761
    const/16 v8, 0x10

    invoke-static {v7, v8}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v1

    .line 762
    iget-wide v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackStateStartTimeMs:J

    sub-long v7, v5, v7

    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    .line 763
    .local v7, "lastStateDurationMs":J
    iget v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    aget-wide v10, v1, v9

    add-long/2addr v10, v7

    aput-wide v10, v1, v9

    .line 764
    invoke-direct {v0, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdateMaxRebufferTimeMs(J)V

    .line 765
    invoke-direct {v0, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeRecordVideoFormatTime(J)V

    .line 766
    invoke-direct {v0, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeRecordAudioFormatTime(J)V

    .line 767
    new-instance v9, Ljava/util/ArrayList;

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->mediaTimeHistory:Ljava/util/List;

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v2, v9

    .line 768
    iget-boolean v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->keepHistory:Z

    if-eqz v9, :cond_0

    iget v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackState:I

    const/4 v10, 0x3

    if-ne v9, v10, :cond_0

    .line 769
    invoke-direct {v0, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->guessMediaTimeBasedOnElapsedRealtime(J)[J

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 772
    .end local v5    # "buildTimeMs":J
    .end local v7    # "lastStateDurationMs":J
    :cond_0
    move-object v12, v1

    move-object v14, v2

    goto :goto_0

    .line 758
    :cond_1
    move-object v12, v1

    move-object v14, v2

    .line 772
    .end local v1    # "playbackStateDurationsMs":[J
    .end local v2    # "mediaTimeHistory":Ljava/util/List;, "Ljava/util/List<[J>;"
    .local v12, "playbackStateDurationsMs":[J
    .local v14, "mediaTimeHistory":Ljava/util/List;, "Ljava/util/List<[J>;"
    :goto_0
    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isJoinTimeInvalid:Z

    const/4 v5, 0x1

    if-nez v1, :cond_3

    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->hasBeenReady:Z

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    move v1, v5

    .line 774
    .local v1, "isJoinTimeInvalid":Z
    :goto_2
    if-eqz v1, :cond_4

    .line 775
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    move-wide/from16 v21, v6

    goto :goto_3

    .line 776
    :cond_4
    const/4 v6, 0x2

    aget-wide v6, v12, v6

    move-wide/from16 v21, v6

    :goto_3
    nop

    .line 777
    .local v21, "validJoinTimeMs":J
    aget-wide v6, v12, v5

    cmp-long v3, v6, v3

    if-lez v3, :cond_5

    move v3, v5

    goto :goto_4

    :cond_5
    const/4 v3, 0x0

    .line 780
    .local v3, "hasBackgroundJoin":Z
    :goto_4
    if-eqz p1, :cond_6

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->videoFormatHistory:Ljava/util/List;

    goto :goto_5

    :cond_6
    new-instance v4, Ljava/util/ArrayList;

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->videoFormatHistory:Ljava/util/List;

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_5
    move-object/from16 v31, v4

    .line 782
    .local v31, "videoHistory":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;>;"
    if-eqz p1, :cond_7

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->audioFormatHistory:Ljava/util/List;

    goto :goto_6

    :cond_7
    new-instance v4, Ljava/util/ArrayList;

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->audioFormatHistory:Ljava/util/List;

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_6
    move-object/from16 v32, v4

    .line 783
    .local v32, "audioHistory":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;>;"
    new-instance v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;

    .line 786
    if-eqz p1, :cond_8

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->playbackStateHistory:Ljava/util/List;

    goto :goto_7

    :cond_8
    new-instance v4, Ljava/util/ArrayList;

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->playbackStateHistory:Ljava/util/List;

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_7
    move-object v13, v4

    iget-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->firstReportedTimeMs:J

    .line 789
    iget-boolean v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isForeground:Z

    .line 790
    iget-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->hasBeenReady:Z

    .line 791
    xor-int/lit8 v18, v8, 0x1

    iget-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->hasEnded:Z

    .line 792
    if-eqz v3, :cond_9

    move/from16 v20, v5

    goto :goto_8

    :cond_9
    const/16 v20, 0x0

    .line 794
    :goto_8
    if-eqz v1, :cond_a

    const/16 v23, 0x0

    goto :goto_9

    :cond_a
    move/from16 v23, v5

    :goto_9
    iget v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->pauseCount:I

    iget v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->pauseBufferCount:I

    iget v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->seekCount:I

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->rebufferCount:I

    move-wide/from16 v24, v6

    iget-wide v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maxRebufferTimeMs:J

    .line 800
    iget-boolean v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isAd:Z

    move/from16 v66, v1

    move/from16 v27, v2

    .end local v1    # "isJoinTimeInvalid":Z
    .local v66, "isJoinTimeInvalid":Z
    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->videoFormatHeightTimeMs:J

    move-wide/from16 v33, v1

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->videoFormatHeightTimeProduct:J

    move-wide/from16 v35, v1

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->videoFormatBitrateTimeMs:J

    move-wide/from16 v37, v1

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->videoFormatBitrateTimeProduct:J

    move-wide/from16 v39, v1

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->audioFormatTimeMs:J

    move-wide/from16 v41, v1

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->audioFormatBitrateTimeProduct:J

    .line 809
    move-wide/from16 v43, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->initialVideoFormatHeight:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_b

    const/16 v45, 0x0

    goto :goto_a

    :cond_b
    const/16 v45, 0x1

    .line 810
    :goto_a
    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->initialVideoFormatBitrate:J

    const-wide/16 v28, -0x1

    cmp-long v1, v1, v28

    if-nez v1, :cond_c

    const/16 v46, 0x0

    goto :goto_b

    :cond_c
    const/16 v46, 0x1

    :goto_b
    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->initialVideoFormatHeight:I

    move/from16 v47, v1

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->initialVideoFormatBitrate:J

    .line 813
    move-wide/from16 v48, v1

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->initialAudioFormatBitrate:J

    cmp-long v1, v1, v28

    if-nez v1, :cond_d

    const/16 v50, 0x0

    goto :goto_c

    :cond_d
    const/16 v50, 0x1

    :goto_c
    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->initialAudioFormatBitrate:J

    move-wide/from16 v51, v1

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->bandwidthTimeMs:J

    move-wide/from16 v53, v1

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->bandwidthBytes:J

    move-wide/from16 v55, v1

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->droppedFrames:J

    move-wide/from16 v57, v1

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->audioUnderruns:J

    .line 819
    move-wide/from16 v59, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->fatalErrorCount:I

    if-lez v1, :cond_e

    const/16 v61, 0x1

    goto :goto_d

    :cond_e
    const/16 v61, 0x0

    :goto_d
    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->fatalErrorCount:I

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->nonFatalErrorCount:I

    move/from16 v62, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->fatalErrorHistory:Ljava/util/List;

    move-object/from16 v64, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->nonFatalErrorHistory:Ljava/util/List;

    move/from16 v26, v15

    move-wide/from16 v15, v24

    move/from16 v25, v11

    const/4 v11, 0x1

    move-object/from16 v65, v1

    move/from16 v63, v2

    move/from16 v17, v4

    move-wide/from16 v28, v5

    move/from16 v30, v7

    move/from16 v19, v8

    move/from16 v24, v9

    invoke-direct/range {v10 .. v65}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;-><init>(I[JLjava/util/List;Ljava/util/List;JIIIIJIIIIIJILjava/util/List;Ljava/util/List;JJJJJJIIIJIJJJJJIIILjava/util/List;Ljava/util/List;)V

    .line 783
    return-object v10
.end method

.method public onAudioUnderrun()V
    .locals 4

    .line 714
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->audioUnderruns:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->audioUnderruns:J

    .line 715
    return-void
.end method

.method public onBandwidthData(JJ)V
    .locals 2
    .param p1, "timeMs"    # J
    .param p3, "bytes"    # J

    .line 733
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->bandwidthTimeMs:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->bandwidthTimeMs:J

    .line 734
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->bandwidthBytes:J

    add-long/2addr v0, p3

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->bandwidthBytes:J

    .line 735
    return-void
.end method

.method public onDownstreamFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    .line 676
    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;->trackType:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;->trackType:I

    if-nez v0, :cond_0

    goto :goto_0

    .line 679
    :cond_0
    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;->trackType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 680
    iget-object v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdateAudioFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    goto :goto_1

    .line 678
    :cond_1
    :goto_0
    iget-object v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdateVideoFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 682
    :cond_2
    :goto_1
    return-void
.end method

.method public onDroppedVideoFrames(I)V
    .locals 4
    .param p1, "droppedFrames"    # I

    .line 723
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->droppedFrames:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->droppedFrames:J

    .line 724
    return-void
.end method

.method public onFatalError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/Exception;)V
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "error"    # Ljava/lang/Exception;

    .line 590
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->fatalErrorCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->fatalErrorCount:I

    .line 591
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->keepHistory:Z

    if-eqz v0, :cond_0

    .line 592
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->fatalErrorHistory:Ljava/util/List;

    invoke-static {p1, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 594
    :cond_0
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->hasFatalError:Z

    .line 595
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isInterruptedByAd:Z

    .line 596
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isSeeking:Z

    .line 597
    invoke-direct {p0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdatePlaybackState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Z)V

    .line 598
    return-void
.end method

.method public onFinished(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 637
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isFinished:Z

    .line 638
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdatePlaybackState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Z)V

    .line 639
    return-void
.end method

.method public onForeground(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 616
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isForeground:Z

    .line 617
    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdatePlaybackState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Z)V

    .line 618
    return-void
.end method

.method public onInterruptedByAd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 626
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isInterruptedByAd:Z

    .line 627
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isSeeking:Z

    .line 628
    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdatePlaybackState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Z)V

    .line 629
    return-void
.end method

.method public onIsSuppressedChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ZZ)V
    .locals 0
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "isSuppressed"    # Z
    .param p3, "belongsToPlayback"    # Z

    .line 550
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isSuppressed:Z

    .line 551
    invoke-direct {p0, p1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdatePlaybackState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Z)V

    .line 552
    return-void
.end method

.method public onLoadStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 606
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->startedLoading:Z

    .line 607
    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdatePlaybackState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Z)V

    .line 608
    return-void
.end method

.method public onNonFatalError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/Exception;)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "error"    # Ljava/lang/Exception;

    .line 744
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->nonFatalErrorCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->nonFatalErrorCount:I

    .line 745
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->keepHistory:Z

    if-eqz v0, :cond_0

    .line 746
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->nonFatalErrorHistory:Ljava/util/List;

    invoke-static {p1, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 748
    :cond_0
    return-void
.end method

.method public onPlaybackSpeedChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;F)V
    .locals 4
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "playbackSpeed"    # F

    .line 706
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->realtimeMs:J

    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->eventPlaybackPositionMs:J

    invoke-direct {p0, v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdateMediaTimeHistory(JJ)V

    .line 707
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->realtimeMs:J

    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeRecordVideoFormatTime(J)V

    .line 708
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->realtimeMs:J

    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeRecordAudioFormatTime(J)V

    .line 709
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentPlaybackSpeed:F

    .line 710
    return-void
.end method

.method public onPlayerStateChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ZIZ)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "playWhenReady"    # Z
    .param p3, "playbackState"    # I
    .param p4, "belongsToPlayback"    # Z

    .line 529
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->playWhenReady:Z

    .line 530
    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->playerPlaybackState:I

    .line 531
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p3, v1, :cond_0

    .line 532
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->hasFatalError:Z

    .line 534
    :cond_0
    if-eq p3, v1, :cond_1

    const/4 v1, 0x4

    if-ne p3, v1, :cond_2

    .line 535
    :cond_1
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isInterruptedByAd:Z

    .line 537
    :cond_2
    invoke-direct {p0, p1, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdatePlaybackState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Z)V

    .line 538
    return-void
.end method

.method public onPositionDiscontinuity(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 560
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isInterruptedByAd:Z

    .line 561
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdatePlaybackState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Z)V

    .line 562
    return-void
.end method

.method public onSeekProcessed(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 580
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isSeeking:Z

    .line 581
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdatePlaybackState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Z)V

    .line 582
    return-void
.end method

.method public onSeekStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 570
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->isSeeking:Z

    .line 571
    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdatePlaybackState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Z)V

    .line 572
    return-void
.end method

.method public onTracksChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;)V
    .locals 9
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "trackSelections"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    .line 648
    const/4 v0, 0x0

    .line 649
    .local v0, "videoEnabled":Z
    const/4 v1, 0x0

    .line 650
    .local v1, "audioEnabled":Z
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->getAll()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_2

    aget-object v6, v2, v5

    .line 651
    .local v6, "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    if-eqz v6, :cond_1

    invoke-interface {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->length()I

    move-result v7

    if-lez v7, :cond_1

    .line 652
    invoke-interface {v6, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v7

    iget-object v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->getTrackType(Ljava/lang/String;)I

    move-result v7

    .line 653
    .local v7, "trackType":I
    const/4 v8, 0x2

    if-ne v7, v8, :cond_0

    .line 654
    const/4 v0, 0x1

    goto :goto_1

    .line 655
    :cond_0
    const/4 v8, 0x1

    if-ne v7, v8, :cond_1

    .line 656
    const/4 v1, 0x1

    .line 650
    .end local v6    # "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .end local v7    # "trackType":I
    :cond_1
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 660
    :cond_2
    const/4 v2, 0x0

    if-nez v0, :cond_3

    .line 661
    invoke-direct {p0, p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdateVideoFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 663
    :cond_3
    if-nez v1, :cond_4

    .line 664
    invoke-direct {p0, p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdateAudioFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 666
    :cond_4
    return-void
.end method

.method public onVideoSizeChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;II)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .line 692
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentVideoFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentVideoFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 693
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->currentVideoFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->copyWithVideoSize(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    .line 694
    .local v0, "formatWithHeight":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->maybeUpdateVideoFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 696
    .end local v0    # "formatWithHeight":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :cond_0
    return-void
.end method
