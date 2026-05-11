.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;
.super Ljava/lang/Object;
.source "PlaybackStatsListener.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$Callback;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;
    }
.end annotation


# instance fields
.field private activeAdPlayback:Ljava/lang/String;

.field private activeContentPlayback:Ljava/lang/String;

.field private final callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$Callback;

.field private finishedPlaybackStats:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;

.field private isSuppressed:Z

.field private final keepHistory:Z

.field private final period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

.field private playWhenReady:Z

.field private playbackSpeed:F

.field private playbackState:I

.field private final playbackStatsTrackers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;",
            ">;"
        }
    .end annotation
.end field

.field private final sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

.field private final sessionStartEventTimes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$Callback;)V
    .locals 1
    .param p1, "keepHistory"    # Z
    .param p2, "callback"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$Callback;

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$Callback;

    .line 96
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->keepHistory:Z

    .line 97
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    .line 98
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    .line 99
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionStartEventTimes:Ljava/util/Map;

    .line 100
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->finishedPlaybackStats:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;

    .line 101
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playWhenReady:Z

    .line 102
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackState:I

    .line 103
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackSpeed:F

    .line 104
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 105
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->setListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;)V

    .line 106
    return-void
.end method


# virtual methods
.method public finishAllSessions()V
    .locals 13

    .line 151
    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 152
    .local v0, "trackerCopy":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;>;"
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 154
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sget-object v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    invoke-direct/range {v1 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;-><init>(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)V

    .line 161
    .local v1, "dummyEventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 162
    .local v3, "session":Ljava/lang/String;
    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->onSessionFinished(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Z)V

    .line 163
    .end local v3    # "session":Ljava/lang/String;
    goto :goto_0

    .line 164
    :cond_0
    return-void
.end method

.method public getCombinedPlaybackStats()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;
    .locals 7

    .line 117
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;

    .line 118
    .local v0, "allPendingPlaybackStats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->finishedPlaybackStats:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 119
    const/4 v1, 0x1

    .line 120
    .local v1, "index":I
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    .line 121
    .local v4, "tracker":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;
    add-int/lit8 v5, v1, 0x1

    .end local v1    # "index":I
    .local v5, "index":I
    invoke-virtual {v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->build(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;

    move-result-object v6

    aput-object v6, v0, v1

    .line 122
    .end local v4    # "tracker":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;
    move v1, v5

    goto :goto_0

    .line 123
    .end local v5    # "index":I
    .restart local v1    # "index":I
    :cond_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;->merge([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;

    move-result-object v2

    return-object v2
.end method

.method public getPlaybackStats()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;
    .locals 3

    .line 135
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->activeAdPlayback:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 136
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->activeAdPlayback:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    goto :goto_0

    .line 137
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->activeContentPlayback:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 138
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->activeContentPlayback:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    goto :goto_0

    .line 139
    :cond_1
    move-object v0, v1

    :goto_0
    nop

    .line 140
    .local v0, "activeStatsTracker":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;
    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->build(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;

    move-result-object v1

    :goto_1
    return-object v1
.end method

.method public onAdPlaybackStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V
    .locals 16
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "contentSession"    # Ljava/lang/String;
    .param p3, "adSession"    # Ljava/lang/String;

    .line 191
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v2

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 192
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 195
    invoke-virtual {v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v2

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    .line 196
    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdGroupTimeUs(I)J

    move-result-wide v2

    .line 197
    .local v2, "contentPositionUs":J
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    iget-wide v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->realtimeMs:J

    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->windowIndex:I

    new-instance v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v10, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v11, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    iget-object v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget v13, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    invoke-direct {v9, v10, v11, v12, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;-><init>(Ljava/lang/Object;JI)V

    .line 206
    invoke-static {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v10

    iget-wide v12, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->currentPlaybackPositionMs:J

    iget-wide v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->totalBufferedDurationMs:J

    invoke-direct/range {v4 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;-><init>(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)V

    .line 209
    .local v4, "contentEventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    move-object/from16 v6, p2

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    .line 210
    invoke-virtual {v5, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onInterruptedByAd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 211
    return-void
.end method

.method public onAudioUnderrun(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;IJJ)V
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "bufferSize"    # I
    .param p3, "bufferSizeMs"    # J
    .param p5, "elapsedSinceLastFeedMs"    # J

    .line 387
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 388
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 389
    .local v1, "session":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->belongsToSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 390
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onAudioUnderrun()V

    .line 392
    .end local v1    # "session":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 393
    :cond_1
    return-void
.end method

.method public onBandwidthEstimate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;IJJ)V
    .locals 5
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "totalLoadTimeMs"    # I
    .param p3, "totalBytesLoaded"    # J
    .param p5, "bitrateEstimate"    # J

    .line 376
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 377
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 378
    .local v1, "session":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->belongsToSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 379
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    int-to-long v3, p2

    invoke-virtual {v2, v3, v4, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onBandwidthData(JJ)V

    .line 381
    .end local v1    # "session":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 382
    :cond_1
    return-void
.end method

.method public onDownstreamFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    .line 350
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 351
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 352
    .local v1, "session":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->belongsToSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 353
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    invoke-virtual {v2, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onDownstreamFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V

    .line 355
    .end local v1    # "session":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 356
    :cond_1
    return-void
.end method

.method public onDrmSessionManagerError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/Exception;)V
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "error"    # Ljava/lang/Exception;

    .line 422
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 423
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 424
    .local v1, "session":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->belongsToSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 425
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    invoke-virtual {v2, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onNonFatalError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/Exception;)V

    .line 427
    .end local v1    # "session":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 428
    :cond_1
    return-void
.end method

.method public onDroppedVideoFrames(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;IJ)V
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "droppedFrames"    # I
    .param p3, "elapsedMs"    # J

    .line 397
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 398
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 399
    .local v1, "session":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->belongsToSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 400
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    invoke-virtual {v2, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onDroppedVideoFrames(I)V

    .line 402
    .end local v1    # "session":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 403
    :cond_1
    return-void
.end method

.method public onLoadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;Ljava/io/IOException;Z)V
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "loadEventInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .param p3, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;
    .param p4, "error"    # Ljava/io/IOException;
    .param p5, "wasCanceled"    # Z

    .line 412
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 413
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 414
    .local v1, "session":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->belongsToSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 415
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    invoke-virtual {v2, p1, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onNonFatalError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/Exception;)V

    .line 417
    .end local v1    # "session":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 418
    :cond_1
    return-void
.end method

.method public onLoadStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "loadEventInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .param p3, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    .line 340
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 341
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 342
    .local v1, "session":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->belongsToSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 343
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    invoke-virtual {v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onLoadStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 345
    .end local v1    # "session":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 346
    :cond_1
    return-void
.end method

.method public onPlaybackParametersChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 319
    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->speed:F

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackSpeed:F

    .line 320
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 321
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    .line 322
    .local v1, "tracker":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackSpeed:F

    invoke-virtual {v1, p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onPlaybackSpeedChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;F)V

    .line 323
    .end local v1    # "tracker":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;
    goto :goto_0

    .line 324
    :cond_0
    return-void
.end method

.method public onPlaybackSuppressionReasonChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;I)V
    .locals 5
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "playbackSuppressionReason"    # I

    .line 254
    if-eqz p2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->isSuppressed:Z

    .line 255
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 256
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 257
    .local v1, "session":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->belongsToSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)Z

    move-result v2

    .line 258
    .local v2, "belongsToPlayback":Z
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    .line 259
    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    iget-boolean v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->isSuppressed:Z

    .line 260
    invoke-virtual {v3, p1, v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onIsSuppressedChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ZZ)V

    .line 261
    .end local v1    # "session":Ljava/lang/String;
    .end local v2    # "belongsToPlayback":Z
    goto :goto_1

    .line 262
    :cond_1
    return-void
.end method

.method public onPlayerError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;)V
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "error"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    .line 308
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 309
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 310
    .local v1, "session":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->belongsToSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 311
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    invoke-virtual {v2, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onFatalError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/Exception;)V

    .line 313
    .end local v1    # "session":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 314
    :cond_1
    return-void
.end method

.method public onPlayerStateChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ZI)V
    .locals 4
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "playWhenReady"    # Z
    .param p3, "playbackState"    # I

    .line 240
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playWhenReady:Z

    .line 241
    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackState:I

    .line 242
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 243
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 244
    .local v1, "session":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->belongsToSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)Z

    move-result v2

    .line 245
    .local v2, "belongsToPlayback":Z
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    .line 246
    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    .line 247
    invoke-virtual {v3, p1, p2, p3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onPlayerStateChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ZIZ)V

    .line 248
    .end local v1    # "session":Ljava/lang/String;
    .end local v2    # "belongsToPlayback":Z
    goto :goto_0

    .line 249
    :cond_0
    return-void
.end method

.method public onPositionDiscontinuity(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;I)V
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "reason"    # I

    .line 277
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->handlePositionDiscontinuity(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;I)V

    .line 278
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 279
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 280
    .local v1, "session":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->belongsToSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 281
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    invoke-virtual {v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onPositionDiscontinuity(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 283
    .end local v1    # "session":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 284
    :cond_1
    return-void
.end method

.method public onSeekProcessed(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 298
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 299
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 300
    .local v1, "session":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->belongsToSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 301
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    invoke-virtual {v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onSeekProcessed(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 303
    .end local v1    # "session":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 304
    :cond_1
    return-void
.end method

.method public onSeekStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 288
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 289
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 290
    .local v1, "session":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->belongsToSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 291
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    invoke-virtual {v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onSeekStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 293
    .end local v1    # "session":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 294
    :cond_1
    return-void
.end method

.method public onSessionActive(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "session"    # Ljava/lang/String;

    .line 181
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onForeground(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 182
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 183
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->activeAdPlayback:Ljava/lang/String;

    goto :goto_0

    .line 185
    :cond_0
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->activeContentPlayback:Ljava/lang/String;

    .line 187
    :goto_0
    return-void
.end method

.method public onSessionCreated(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)V
    .locals 4
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "session"    # Ljava/lang/String;

    .line 170
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->keepHistory:Z

    invoke-direct {v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;-><init>(ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 171
    .local v0, "tracker":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playWhenReady:Z

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackState:I

    const/4 v3, 0x1

    invoke-virtual {v0, p1, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onPlayerStateChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ZIZ)V

    .line 173
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->isSuppressed:Z

    invoke-virtual {v0, p1, v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onIsSuppressedChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ZZ)V

    .line 174
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackSpeed:F

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onPlaybackSpeedChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;F)V

    .line 175
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionStartEventTimes:Ljava/util/Map;

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    return-void
.end method

.method public onSessionFinished(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Z)V
    .locals 7
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "session"    # Ljava/lang/String;
    .param p3, "automaticTransition"    # Z

    .line 215
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->activeAdPlayback:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 216
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->activeAdPlayback:Ljava/lang/String;

    goto :goto_0

    .line 217
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->activeContentPlayback:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 218
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->activeContentPlayback:Ljava/lang/String;

    .line 220
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    .line 221
    .local v0, "tracker":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionStartEventTimes:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 222
    .local v1, "startEventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p3, :cond_2

    .line 224
    const/4 v4, 0x4

    invoke-virtual {v0, p1, v3, v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onPlayerStateChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ZIZ)V

    .line 227
    :cond_2
    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onFinished(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 228
    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->build(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;

    move-result-object v4

    .line 229
    .local v4, "playbackStats":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;
    const/4 v5, 0x2

    new-array v5, v5, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->finishedPlaybackStats:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;

    aput-object v6, v5, v2

    aput-object v4, v5, v3

    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;->merge([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->finishedPlaybackStats:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;

    .line 230
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$Callback;

    if-eqz v2, :cond_3

    .line 231
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$Callback;

    invoke-interface {v2, v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$Callback;->onPlaybackStatsReady(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStats;)V

    .line 233
    :cond_3
    return-void
.end method

.method public onTimelineChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;I)V
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "reason"    # I

    .line 266
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->handleTimelineUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 267
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 268
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 269
    .local v1, "session":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->belongsToSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 270
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    invoke-virtual {v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onPositionDiscontinuity(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 272
    .end local v1    # "session":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 273
    :cond_1
    return-void
.end method

.method public onTracksChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;)V
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "trackGroups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .param p3, "trackSelections"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    .line 329
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 330
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 331
    .local v1, "session":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->belongsToSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 332
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    invoke-virtual {v2, p1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onTracksChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;)V

    .line 334
    .end local v1    # "session":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 335
    :cond_1
    return-void
.end method

.method public onVideoSizeChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;IIIF)V
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "width"    # I
    .param p3, "height"    # I
    .param p4, "unappliedRotationDegrees"    # I
    .param p5, "pixelWidthHeightRatio"    # F

    .line 365
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 366
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 367
    .local v1, "session":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->sessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;

    invoke-interface {v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;->belongsToSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 368
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener;->playbackStatsTrackers:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;

    invoke-virtual {v2, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackStatsListener$PlaybackStatsTracker;->onVideoSizeChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;II)V

    .line 370
    .end local v1    # "session":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 371
    :cond_1
    return-void
.end method
