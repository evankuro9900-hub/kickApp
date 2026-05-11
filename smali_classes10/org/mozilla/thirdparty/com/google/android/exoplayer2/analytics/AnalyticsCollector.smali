.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;
.super Ljava/lang/Object;
.source "AnalyticsCollector.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter$EventListener;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;
    }
.end annotation


# instance fields
.field private final clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

.field private final listeners:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

.field private player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;

.field private final window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V
    .locals 1
    .param p1, "clock"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    .line 85
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 86
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    .line 87
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    .line 88
    return-void
.end method

.method private generateEventTime(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .locals 5
    .param p1, "mediaPeriodInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    .line 625
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 626
    if-nez p1, :cond_2

    .line 627
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;->getCurrentWindowIndex()I

    move-result v0

    .line 628
    .local v0, "windowIndex":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->tryResolveWindowIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    move-result-object p1

    .line 629
    if-nez p1, :cond_2

    .line 630
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;->getCurrentTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v1

    .line 631
    .local v1, "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v2

    if-ge v0, v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 632
    .local v2, "windowIsInTimeline":Z
    :goto_0
    nop

    .line 633
    if-eqz v2, :cond_1

    move-object v3, v1

    goto :goto_1

    :cond_1
    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 632
    :goto_1
    const/4 v4, 0x0

    invoke-virtual {p0, v3, v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateEventTime(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v3

    return-object v3

    .line 636
    .end local v0    # "windowIndex":I
    .end local v1    # "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .end local v2    # "windowIsInTimeline":Z
    :cond_2
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;->windowIndex:I

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateEventTime(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    return-object v0
.end method

.method private generateLastReportedPlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .locals 1

    .line 641
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->getLastReportedPlayingMediaPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateEventTime(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    return-object v0
.end method

.method private generateLoadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .locals 1

    .line 653
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->getLoadingMediaPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateEventTime(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    return-object v0
.end method

.method private generateMediaPeriodEventTime(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .locals 4
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 658
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 659
    if-eqz p2, :cond_1

    .line 660
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    invoke-virtual {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->getMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    move-result-object v0

    .line 661
    .local v0, "mediaPeriodInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;
    if-eqz v0, :cond_0

    .line 662
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateEventTime(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v1

    goto :goto_0

    .line 663
    :cond_0
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {p0, v1, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateEventTime(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v1

    .line 661
    :goto_0
    return-object v1

    .line 665
    .end local v0    # "mediaPeriodInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;->getCurrentTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v0

    .line 666
    .local v0, "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v1

    if-ge p1, v1, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    .line 667
    .local v1, "windowIsInTimeline":Z
    :goto_1
    nop

    .line 668
    if-eqz v1, :cond_3

    move-object v2, v0

    goto :goto_2

    :cond_3
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 667
    :goto_2
    const/4 v3, 0x0

    invoke-virtual {p0, v2, p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateEventTime(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v2

    return-object v2
.end method

.method private generatePlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .locals 1

    .line 645
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->getPlayingMediaPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateEventTime(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    return-object v0
.end method

.method private generateReadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .locals 1

    .line 649
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->getReadingMediaPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateEventTime(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public addListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 96
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    .line 97
    return-void
.end method

.method protected generateEventTime(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .locals 12
    .param p1, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .param p2, "windowIndex"    # I
    .param p3, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "player"
        }
    .end annotation

    .line 591
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 593
    const/4 p3, 0x0

    move-object v5, p3

    goto :goto_0

    .line 591
    :cond_0
    move-object v5, p3

    .line 595
    .end local p3    # "mediaPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .local v5, "mediaPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    :goto_0
    iget-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    invoke-interface {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->elapsedRealtime()J

    move-result-wide v1

    .line 597
    .local v1, "realtimeMs":J
    iget-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;

    .line 598
    invoke-interface {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;->getCurrentTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object p3

    const/4 v0, 0x1

    const/4 v3, 0x0

    if-ne p1, p3, :cond_1

    iget-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;

    invoke-interface {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;->getCurrentWindowIndex()I

    move-result p3

    if-ne p2, p3, :cond_1

    move p3, v0

    goto :goto_1

    :cond_1
    move p3, v3

    .line 599
    .local p3, "isInCurrentWindow":Z
    :goto_1
    const-wide/16 v6, 0x0

    if-eqz v5, :cond_4

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 600
    if-eqz p3, :cond_2

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;

    .line 602
    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;->getCurrentAdGroupIndex()I

    move-result v4

    iget v8, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    if-ne v4, v8, :cond_2

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;

    .line 603
    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;->getCurrentAdIndexInAdGroup()I

    move-result v4

    iget v8, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    if-ne v4, v8, :cond_2

    goto :goto_2

    :cond_2
    move v0, v3

    .line 605
    .local v0, "isCurrentAd":Z
    :goto_2
    if-eqz v0, :cond_3

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;

    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;->getCurrentPosition()J

    move-result-wide v6

    .line 606
    .end local v0    # "isCurrentAd":Z
    .local v6, "eventPositionMs":J
    :cond_3
    goto :goto_3

    .end local v6    # "eventPositionMs":J
    :cond_4
    if-eqz p3, :cond_5

    .line 607
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;->getContentPosition()J

    move-result-wide v6

    .restart local v6    # "eventPositionMs":J
    goto :goto_3

    .line 612
    .end local v6    # "eventPositionMs":J
    :cond_5
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_3

    :cond_6
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->getDefaultPositionMs()J

    move-result-wide v6

    .line 614
    .restart local v6    # "eventPositionMs":J
    :goto_3
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;

    .line 620
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;->getCurrentPosition()J

    move-result-wide v8

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;

    .line 621
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;->getTotalBufferedDuration()J

    move-result-wide v10

    move-object v3, p1

    move v4, p2

    .end local p1    # "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .end local p2    # "windowIndex":I
    .local v3, "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .local v4, "windowIndex":I
    invoke-direct/range {v0 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;-><init>(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJ)V

    .line 614
    return-object v0
.end method

.method protected getListeners()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;",
            ">;"
        }
    .end annotation

    .line 584
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public final notifySeekStarted()V
    .locals 3

    .line 127
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->isSeeking()Z

    move-result v0

    if-nez v0, :cond_0

    .line 128
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generatePlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 129
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->onSeekStarted()V

    .line 130
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 131
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onSeekStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 132
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 134
    .end local v0    # "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    :cond_0
    return-void
.end method

.method public onAudioAttributesChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)V
    .locals 3
    .param p1, "audioAttributes"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    .line 219
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateReadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 220
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 221
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onAudioAttributesChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)V

    .line 222
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 223
    :cond_0
    return-void
.end method

.method public final onAudioDecoderInitialized(Ljava/lang/String;JJ)V
    .locals 7
    .param p1, "decoderName"    # Ljava/lang/String;
    .param p2, "initializedTimestampMs"    # J
    .param p4, "initializationDurationMs"    # J

    .line 173
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateReadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v1

    .line 174
    .local v1, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 175
    .local v0, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    const/4 v2, 0x1

    move-object v3, p1

    move-wide v4, p4

    .end local p1    # "decoderName":Ljava/lang/String;
    .end local p4    # "initializationDurationMs":J
    .local v3, "decoderName":Ljava/lang/String;
    .local v4, "initializationDurationMs":J
    invoke-interface/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onDecoderInitialized(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ILjava/lang/String;J)V

    .line 177
    .end local v0    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 178
    .end local v3    # "decoderName":Ljava/lang/String;
    .end local v4    # "initializationDurationMs":J
    .restart local p1    # "decoderName":Ljava/lang/String;
    .restart local p4    # "initializationDurationMs":J
    :cond_0
    return-void
.end method

.method public final onAudioDisabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 4
    .param p1, "counters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 201
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateLastReportedPlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 202
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 203
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    const/4 v3, 0x1

    invoke-interface {v2, v0, v3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onDecoderDisabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 204
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 205
    :cond_0
    return-void
.end method

.method public final onAudioEnabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 4
    .param p1, "counters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 164
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generatePlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 165
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 166
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    const/4 v3, 0x1

    invoke-interface {v2, v0, v3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onDecoderEnabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 167
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 168
    :cond_0
    return-void
.end method

.method public final onAudioInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 4
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 182
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateReadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 183
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 184
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    const/4 v3, 0x1

    invoke-interface {v2, v0, v3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onDecoderInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 185
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 186
    :cond_0
    return-void
.end method

.method public final onAudioSessionId(I)V
    .locals 3
    .param p1, "audioSessionId"    # I

    .line 211
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateReadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 212
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 213
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onAudioSessionId(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;I)V

    .line 214
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 215
    :cond_0
    return-void
.end method

.method public final onAudioSinkUnderrun(IJJ)V
    .locals 8
    .param p1, "bufferSize"    # I
    .param p2, "bufferSizeMs"    # J
    .param p4, "elapsedSinceLastFeedMs"    # J

    .line 191
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateReadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v1

    .line 192
    .local v1, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 193
    .local v0, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    move v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .end local p1    # "bufferSize":I
    .end local p2    # "bufferSizeMs":J
    .end local p4    # "elapsedSinceLastFeedMs":J
    .local v2, "bufferSize":I
    .local v3, "bufferSizeMs":J
    .local v5, "elapsedSinceLastFeedMs":J
    invoke-interface/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onAudioUnderrun(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;IJJ)V

    .line 194
    .end local v0    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 195
    .end local v2    # "bufferSize":I
    .end local v3    # "bufferSizeMs":J
    .end local v5    # "elapsedSinceLastFeedMs":J
    .restart local p1    # "bufferSize":I
    .restart local p2    # "bufferSizeMs":J
    .restart local p4    # "elapsedSinceLastFeedMs":J
    :cond_0
    return-void
.end method

.method public final onBandwidthSample(IJJ)V
    .locals 8
    .param p1, "elapsedMs"    # I
    .param p2, "bytes"    # J
    .param p4, "bitrate"    # J

    .line 524
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateLoadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v1

    .line 525
    .local v1, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 526
    .local v0, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    move v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .end local p1    # "elapsedMs":I
    .end local p2    # "bytes":J
    .end local p4    # "bitrate":J
    .local v2, "elapsedMs":I
    .local v3, "bytes":J
    .local v5, "bitrate":J
    invoke-interface/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onBandwidthEstimate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;IJJ)V

    .line 527
    .end local v0    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 528
    .end local v2    # "elapsedMs":I
    .end local v3    # "bytes":J
    .end local v5    # "bitrate":J
    .restart local p1    # "elapsedMs":I
    .restart local p2    # "bytes":J
    .restart local p4    # "bitrate":J
    :cond_0
    return-void
.end method

.method public final onDownstreamFormatChanged(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 3
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p3, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    .line 405
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateMediaPeriodEventTime(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 406
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 407
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onDownstreamFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V

    .line 408
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 409
    :cond_0
    return-void
.end method

.method public final onDrmKeysLoaded()V
    .locals 3

    .line 542
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateReadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 543
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 544
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onDrmKeysLoaded(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 545
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 546
    :cond_0
    return-void
.end method

.method public final onDrmKeysRemoved()V
    .locals 3

    .line 566
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateReadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 567
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 568
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onDrmKeysRemoved(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 569
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 570
    :cond_0
    return-void
.end method

.method public final onDrmKeysRestored()V
    .locals 3

    .line 558
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateReadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 559
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 560
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onDrmKeysRestored(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 561
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 562
    :cond_0
    return-void
.end method

.method public final onDrmSessionAcquired()V
    .locals 3

    .line 534
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateReadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 535
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 536
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onDrmSessionAcquired(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 537
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 538
    :cond_0
    return-void
.end method

.method public final onDrmSessionManagerError(Ljava/lang/Exception;)V
    .locals 3
    .param p1, "error"    # Ljava/lang/Exception;

    .line 550
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateReadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 551
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 552
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onDrmSessionManagerError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/Exception;)V

    .line 553
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 554
    :cond_0
    return-void
.end method

.method public final onDrmSessionReleased()V
    .locals 3

    .line 574
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateLastReportedPlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 575
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 576
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onDrmSessionReleased(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 577
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 578
    :cond_0
    return-void
.end method

.method public final onDroppedFrames(IJ)V
    .locals 3
    .param p1, "count"    # I
    .param p2, "elapsedMs"    # J

    .line 264
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateLastReportedPlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 265
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 266
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onDroppedVideoFrames(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;IJ)V

    .line 267
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 268
    :cond_0
    return-void
.end method

.method public onIsPlayingChanged(Z)V
    .locals 3
    .param p1, "isPlaying"    # Z

    .line 462
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generatePlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 463
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 464
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onIsPlayingChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Z)V

    .line 465
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 466
    :cond_0
    return-void
.end method

.method public final onLoadCanceled(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 3
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p3, "loadEventInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .param p4, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    .line 364
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateMediaPeriodEventTime(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 365
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 366
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onLoadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V

    .line 367
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 368
    :cond_0
    return-void
.end method

.method public final onLoadCompleted(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 3
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p3, "loadEventInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .param p4, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    .line 352
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateMediaPeriodEventTime(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 353
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 354
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V

    .line 355
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 356
    :cond_0
    return-void
.end method

.method public final onLoadError(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;Ljava/io/IOException;Z)V
    .locals 7
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p3, "loadEventInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .param p4, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;
    .param p5, "error"    # Ljava/io/IOException;
    .param p6, "wasCanceled"    # Z

    .line 378
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateMediaPeriodEventTime(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v1

    .line 379
    .local v1, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 380
    .local v0, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move v5, p6

    .end local p3    # "loadEventInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .end local p4    # "mediaLoadData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;
    .end local p5    # "error":Ljava/io/IOException;
    .end local p6    # "wasCanceled":Z
    .local v2, "loadEventInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .local v3, "mediaLoadData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;
    .local v4, "error":Ljava/io/IOException;
    .local v5, "wasCanceled":Z
    invoke-interface/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onLoadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;Ljava/io/IOException;Z)V

    .line 381
    .end local v0    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 382
    .end local v2    # "loadEventInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .end local v3    # "mediaLoadData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;
    .end local v4    # "error":Ljava/io/IOException;
    .end local v5    # "wasCanceled":Z
    .restart local p3    # "loadEventInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .restart local p4    # "mediaLoadData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;
    .restart local p5    # "error":Ljava/io/IOException;
    .restart local p6    # "wasCanceled":Z
    :cond_0
    return-void
.end method

.method public final onLoadStarted(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 3
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p3, "loadEventInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .param p4, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    .line 340
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateMediaPeriodEventTime(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 341
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 342
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onLoadStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V

    .line 343
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 344
    :cond_0
    return-void
.end method

.method public final onLoadingChanged(Z)V
    .locals 3
    .param p1, "isLoading"    # Z

    .line 437
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generatePlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 438
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 439
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onLoadingChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Z)V

    .line 440
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 441
    :cond_0
    return-void
.end method

.method public final onMediaPeriodCreated(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V
    .locals 3
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 317
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->onMediaPeriodCreated(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V

    .line 318
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateMediaPeriodEventTime(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 319
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 320
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onMediaPeriodCreated(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 321
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 322
    :cond_0
    return-void
.end method

.method public final onMediaPeriodReleased(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V
    .locals 3
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 326
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateMediaPeriodEventTime(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 327
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    invoke-virtual {v1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->onMediaPeriodReleased(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 328
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 329
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onMediaPeriodReleased(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 330
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 332
    :cond_0
    return-void
.end method

.method public final onMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)V
    .locals 3
    .param p1, "metadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 153
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generatePlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 154
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 155
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)V

    .line 156
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 157
    :cond_0
    return-void
.end method

.method public final onPlaybackParametersChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V
    .locals 3
    .param p1, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 503
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generatePlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 504
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 505
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onPlaybackParametersChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    .line 506
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 507
    :cond_0
    return-void
.end method

.method public onPlaybackSuppressionReasonChanged(I)V
    .locals 3
    .param p1, "playbackSuppressionReason"    # I

    .line 454
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generatePlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 455
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 456
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onPlaybackSuppressionReasonChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;I)V

    .line 457
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 458
    :cond_0
    return-void
.end method

.method public final onPlayerError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;)V
    .locals 3
    .param p1, "error"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    .line 486
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateLastReportedPlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 487
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 488
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onPlayerError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;)V

    .line 489
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 490
    :cond_0
    return-void
.end method

.method public final onPlayerStateChanged(ZI)V
    .locals 3
    .param p1, "playWhenReady"    # Z
    .param p2, "playbackState"    # I

    .line 445
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generatePlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 446
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 447
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onPlayerStateChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ZI)V

    .line 448
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 449
    :cond_0
    return-void
.end method

.method public final onPositionDiscontinuity(I)V
    .locals 3
    .param p1, "reason"    # I

    .line 494
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->onPositionDiscontinuity(I)V

    .line 495
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generatePlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 496
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 497
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onPositionDiscontinuity(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;I)V

    .line 498
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 499
    :cond_0
    return-void
.end method

.method public final onReadingStarted(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V
    .locals 3
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 386
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    invoke-virtual {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->onReadingStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V

    .line 387
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateMediaPeriodEventTime(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 388
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 389
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onReadingStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 390
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 391
    :cond_0
    return-void
.end method

.method public final onRenderedFirstFrame()V
    .locals 0

    .line 293
    return-void
.end method

.method public final onRenderedFirstFrame(Landroid/view/Surface;)V
    .locals 3
    .param p1, "surface"    # Landroid/view/Surface;

    .line 282
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateReadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 283
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 284
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onRenderedFirstFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Landroid/view/Surface;)V

    .line 285
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 286
    :cond_0
    return-void
.end method

.method public final onRepeatModeChanged(I)V
    .locals 3
    .param p1, "repeatMode"    # I

    .line 470
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generatePlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 471
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 472
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onRepeatModeChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;I)V

    .line 473
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 474
    :cond_0
    return-void
.end method

.method public final onSeekProcessed()V
    .locals 3

    .line 511
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->isSeeking()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 512
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->onSeekProcessed()V

    .line 513
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generatePlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 514
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 515
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onSeekProcessed(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V

    .line 516
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 518
    .end local v0    # "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    :cond_0
    return-void
.end method

.method public final onShuffleModeEnabledChanged(Z)V
    .locals 3
    .param p1, "shuffleModeEnabled"    # Z

    .line 478
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generatePlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 479
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 480
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onShuffleModeChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Z)V

    .line 481
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 482
    :cond_0
    return-void
.end method

.method public onSurfaceSizeChanged(II)V
    .locals 3
    .param p1, "width"    # I
    .param p2, "height"    # I

    .line 307
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateReadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 308
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 309
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onSurfaceSizeChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;II)V

    .line 310
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 311
    :cond_0
    return-void
.end method

.method public final onTimelineChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;I)V
    .locals 3
    .param p1, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .param p2, "reason"    # I

    .line 419
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->onTimelineChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    .line 420
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generatePlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 421
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 422
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onTimelineChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;I)V

    .line 423
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 424
    :cond_0
    return-void
.end method

.method public final onTracksChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;)V
    .locals 3
    .param p1, "trackGroups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .param p2, "trackSelections"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    .line 429
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generatePlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 430
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 431
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onTracksChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;)V

    .line 432
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 433
    :cond_0
    return-void
.end method

.method public final onUpstreamDiscarded(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 3
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p3, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    .line 396
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateMediaPeriodEventTime(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 397
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 398
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onUpstreamDiscarded(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V

    .line 399
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 400
    :cond_0
    return-void
.end method

.method public final onVideoDecoderInitialized(Ljava/lang/String;JJ)V
    .locals 7
    .param p1, "decoderName"    # Ljava/lang/String;
    .param p2, "initializedTimestampMs"    # J
    .param p4, "initializationDurationMs"    # J

    .line 247
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateReadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v1

    .line 248
    .local v1, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 249
    .local v0, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    const/4 v2, 0x2

    move-object v3, p1

    move-wide v4, p4

    .end local p1    # "decoderName":Ljava/lang/String;
    .end local p4    # "initializationDurationMs":J
    .local v3, "decoderName":Ljava/lang/String;
    .local v4, "initializationDurationMs":J
    invoke-interface/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onDecoderInitialized(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ILjava/lang/String;J)V

    .line 251
    .end local v0    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 252
    .end local v3    # "decoderName":Ljava/lang/String;
    .end local v4    # "initializationDurationMs":J
    .restart local p1    # "decoderName":Ljava/lang/String;
    .restart local p4    # "initializationDurationMs":J
    :cond_0
    return-void
.end method

.method public final onVideoDisabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 4
    .param p1, "counters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 274
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateLastReportedPlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 275
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 276
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    const/4 v3, 0x2

    invoke-interface {v2, v0, v3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onDecoderDisabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 277
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 278
    :cond_0
    return-void
.end method

.method public final onVideoEnabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 4
    .param p1, "counters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 238
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generatePlayingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 239
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 240
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    const/4 v3, 0x2

    invoke-interface {v2, v0, v3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onDecoderEnabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 241
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 242
    :cond_0
    return-void
.end method

.method public final onVideoInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 4
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 256
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateReadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 257
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 258
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    const/4 v3, 0x2

    invoke-interface {v2, v0, v3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onDecoderInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 259
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 260
    :cond_0
    return-void
.end method

.method public final onVideoSizeChanged(IIIF)V
    .locals 7
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "unappliedRotationDegrees"    # I
    .param p4, "pixelWidthHeightRatio"    # F

    .line 298
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateReadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v1

    .line 299
    .local v1, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 300
    .local v0, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    .end local p1    # "width":I
    .end local p2    # "height":I
    .end local p3    # "unappliedRotationDegrees":I
    .end local p4    # "pixelWidthHeightRatio":F
    .local v2, "width":I
    .local v3, "height":I
    .local v4, "unappliedRotationDegrees":I
    .local v5, "pixelWidthHeightRatio":F
    invoke-interface/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onVideoSizeChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;IIIF)V

    .line 302
    .end local v0    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 303
    .end local v2    # "width":I
    .end local v3    # "height":I
    .end local v4    # "unappliedRotationDegrees":I
    .end local v5    # "pixelWidthHeightRatio":F
    .restart local p1    # "width":I
    .restart local p2    # "height":I
    .restart local p3    # "unappliedRotationDegrees":I
    .restart local p4    # "pixelWidthHeightRatio":F
    :cond_0
    return-void
.end method

.method public onVolumeChanged(F)V
    .locals 3
    .param p1, "audioVolume"    # F

    .line 227
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->generateReadingMediaPeriodEventTime()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    move-result-object v0

    .line 228
    .local v0, "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 229
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    invoke-interface {v2, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;->onVolumeChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;F)V

    .line 230
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;
    goto :goto_0

    .line 231
    :cond_0
    return-void
.end method

.method public removeListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;

    .line 105
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    .line 106
    return-void
.end method

.method public final resetForNewMediaSource()V
    .locals 5

    .line 142
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    .line 143
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 144
    .local v0, "mediaPeriodInfos":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;

    .line 145
    .local v2, "mediaPeriodInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;
    iget v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;->windowIndex:I

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {p0, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->onMediaPeriodReleased(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V

    .line 146
    .end local v2    # "mediaPeriodInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodInfo;
    goto :goto_0

    .line 147
    :cond_0
    return-void
.end method

.method public setPlayer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;)V
    .locals 1
    .param p1, "player"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;

    .line 115
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->mediaPeriodQueueTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;

    .line 116
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector$MediaPeriodQueueTracker;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 115
    :goto_1
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 117
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;->player:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;

    .line 118
    return-void
.end method
