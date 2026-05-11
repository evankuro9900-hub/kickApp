.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;
.super Ljava/lang/Object;
.source "EventLogger.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener;


# static fields
.field private static final DEFAULT_TAG:Ljava/lang/String; = "EventLogger"

.field private static final MAX_TIMELINE_ITEM_LINES:I = 0x3

.field private static final TIME_FORMAT:Ljava/text/NumberFormat;


# instance fields
.field private final period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

.field private final startTimeMs:J

.field private final tag:Ljava/lang/String;

.field private final trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;

.field private final window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 55
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0}, Ljava/text/NumberFormat;->getInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->TIME_FORMAT:Ljava/text/NumberFormat;

    .line 56
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->TIME_FORMAT:Ljava/text/NumberFormat;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/text/NumberFormat;->setMinimumFractionDigits(I)V

    .line 57
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->TIME_FORMAT:Ljava/text/NumberFormat;

    invoke-virtual {v0, v1}, Ljava/text/NumberFormat;->setMaximumFractionDigits(I)V

    .line 58
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->TIME_FORMAT:Ljava/text/NumberFormat;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/text/NumberFormat;->setGroupingUsed(Z)V

    .line 59
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;)V
    .locals 1
    .param p1, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;

    .line 74
    const-string v0, "EventLogger"

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;Ljava/lang/String;)V

    .line 75
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;Ljava/lang/String;)V
    .locals 2
    .param p1, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;
    .param p2, "tag"    # Ljava/lang/String;

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;

    .line 86
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->tag:Ljava/lang/String;

    .line 87
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    .line 88
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 89
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->startTimeMs:J

    .line 90
    return-void
.end method

.method private static getAdaptiveSupportString(II)Ljava/lang/String;
    .locals 1
    .param p0, "trackCount"    # I
    .param p1, "adaptiveSupport"    # I

    .line 569
    const/4 v0, 0x2

    if-ge p0, v0, :cond_0

    .line 570
    const-string v0, "N/A"

    return-object v0

    .line 572
    :cond_0
    sparse-switch p1, :sswitch_data_0

    .line 580
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 574
    :sswitch_0
    const-string v0, "YES"

    return-object v0

    .line 576
    :sswitch_1
    const-string v0, "YES_NOT_SEAMLESS"

    return-object v0

    .line 578
    :sswitch_2
    const-string v0, "NO"

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_2
        0x8 -> :sswitch_1
        0x10 -> :sswitch_0
    .end sparse-switch
.end method

.method private static getDiscontinuityReasonString(I)Ljava/lang/String;
    .locals 1
    .param p0, "reason"    # I

    .line 611
    packed-switch p0, :pswitch_data_0

    .line 623
    const-string v0, "?"

    return-object v0

    .line 621
    :pswitch_0
    const-string v0, "INTERNAL"

    return-object v0

    .line 619
    :pswitch_1
    const-string v0, "AD_INSERTION"

    return-object v0

    .line 617
    :pswitch_2
    const-string v0, "SEEK_ADJUSTMENT"

    return-object v0

    .line 615
    :pswitch_3
    const-string v0, "SEEK"

    return-object v0

    .line 613
    :pswitch_4
    const-string v0, "PERIOD_TRANSITION"

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private getEventString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 5
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "eventName"    # Ljava/lang/String;
    .param p3, "eventDescription"    # Ljava/lang/String;
    .param p4, "throwable"    # Ljava/lang/Throwable;

    .line 518
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getEventTimeString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 519
    .local v0, "eventString":Ljava/lang/String;
    if-eqz p3, :cond_0

    .line 520
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 522
    :cond_0
    invoke-static {p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->getThrowableString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    .line 523
    .local v1, "throwableString":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 524
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\n"

    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 526
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 527
    return-object v0
.end method

.method private getEventTimeString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)Ljava/lang/String;
    .locals 6
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 531
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "window="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->windowIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 532
    .local v0, "windowPeriodString":Ljava/lang/String;
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    if-eqz v1, :cond_0

    .line 533
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", period="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    .line 534
    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 535
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 536
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", adGroup="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 537
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", ad="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 540
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "eventTime="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->realtimeMs:J

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->startTimeMs:J

    sub-long/2addr v2, v4

    .line 541
    invoke-static {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getTimeString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mediaPos="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->currentPlaybackPositionMs:J

    .line 543
    invoke-static {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getTimeString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 540
    return-object v1
.end method

.method private static getPlaybackSuppressionReasonString(I)Ljava/lang/String;
    .locals 1
    .param p0, "playbackSuppressionReason"    # I

    .line 642
    packed-switch p0, :pswitch_data_0

    .line 648
    const-string v0, "?"

    return-object v0

    .line 646
    :pswitch_0
    const-string v0, "TRANSIENT_AUDIO_FOCUS_LOSS"

    return-object v0

    .line 644
    :pswitch_1
    const-string v0, "NONE"

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getRepeatModeString(I)Ljava/lang/String;
    .locals 1
    .param p0, "repeatMode"    # I

    .line 598
    packed-switch p0, :pswitch_data_0

    .line 606
    const-string v0, "?"

    return-object v0

    .line 604
    :pswitch_0
    const-string v0, "ALL"

    return-object v0

    .line 602
    :pswitch_1
    const-string v0, "ONE"

    return-object v0

    .line 600
    :pswitch_2
    const-string v0, "OFF"

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getStateString(I)Ljava/lang/String;
    .locals 1
    .param p0, "state"    # I

    .line 553
    packed-switch p0, :pswitch_data_0

    .line 563
    const-string v0, "?"

    return-object v0

    .line 557
    :pswitch_0
    const-string v0, "ENDED"

    return-object v0

    .line 561
    :pswitch_1
    const-string v0, "READY"

    return-object v0

    .line 555
    :pswitch_2
    const-string v0, "BUFFERING"

    return-object v0

    .line 559
    :pswitch_3
    const-string v0, "IDLE"

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getTimeString(J)Ljava/lang/String;
    .locals 3
    .param p0, "timeMs"    # J

    .line 549
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, p0, v0

    if-nez v0, :cond_0

    const-string v0, "?"

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->TIME_FORMAT:Ljava/text/NumberFormat;

    long-to-float v1, p0

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    float-to-double v1, v1

    invoke-virtual {v0, v1, v2}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private static getTimelineChangeReasonString(I)Ljava/lang/String;
    .locals 1
    .param p0, "reason"    # I

    .line 628
    packed-switch p0, :pswitch_data_0

    .line 636
    const-string v0, "?"

    return-object v0

    .line 634
    :pswitch_0
    const-string v0, "DYNAMIC"

    return-object v0

    .line 632
    :pswitch_1
    const-string v0, "RESET"

    return-object v0

    .line 630
    :pswitch_2
    const-string v0, "PREPARED"

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getTrackStatusString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;I)Ljava/lang/String;
    .locals 2
    .param p0, "selection"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .param p1, "group"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .param p2, "trackIndex"    # I

    .line 589
    if-eqz p0, :cond_0

    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getTrackGroup()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v0

    if-ne v0, p1, :cond_0

    .line 590
    invoke-interface {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 589
    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getTrackStatusString(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getTrackStatusString(Z)Ljava/lang/String;
    .locals 1
    .param p0, "enabled"    # Z

    .line 594
    if-eqz p0, :cond_0

    const-string v0, "[X]"

    goto :goto_0

    :cond_0
    const-string v0, "[ ]"

    :goto_0
    return-object v0
.end method

.method private logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "eventName"    # Ljava/lang/String;

    .line 484
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getEventString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 485
    return-void
.end method

.method private logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "eventName"    # Ljava/lang/String;
    .param p3, "eventDescription"    # Ljava/lang/String;

    .line 488
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getEventString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 489
    return-void
.end method

.method private loge(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "eventName"    # Ljava/lang/String;
    .param p3, "eventDescription"    # Ljava/lang/String;
    .param p4, "throwable"    # Ljava/lang/Throwable;

    .line 500
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getEventString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->loge(Ljava/lang/String;)V

    .line 501
    return-void
.end method

.method private loge(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "eventName"    # Ljava/lang/String;
    .param p3, "throwable"    # Ljava/lang/Throwable;

    .line 492
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getEventString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->loge(Ljava/lang/String;)V

    .line 493
    return-void
.end method

.method private printInternalError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "type"    # Ljava/lang/String;
    .param p3, "e"    # Ljava/lang/Exception;

    .line 504
    const-string v0, "internalError"

    invoke-direct {p0, p1, v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->loge(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 505
    return-void
.end method

.method private printMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;)V
    .locals 3
    .param p1, "metadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 508
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 509
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 508
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 511
    .end local v0    # "i":I
    :cond_0
    return-void
.end method


# virtual methods
.method protected logd(Ljava/lang/String;)V
    .locals 1
    .param p1, "msg"    # Ljava/lang/String;

    .line 469
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->tag:Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 470
    return-void
.end method

.method protected loge(Ljava/lang/String;)V
    .locals 1
    .param p1, "msg"    # Ljava/lang/String;

    .line 478
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->tag:Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 479
    return-void
.end method

.method public onAudioAttributesChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)V
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "audioAttributes"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;->contentType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;->flags:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;->usage:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;->allowedCapturePolicy:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "audioAttributes"

    invoke-direct {p0, p1, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    return-void
.end method

.method public onAudioSessionId(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;I)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "audioSessionId"    # I

    .line 298
    const-string v0, "audioSessionId"

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    return-void
.end method

.method public onAudioUnderrun(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;IJJ)V
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "bufferSize"    # I
    .param p3, "bufferSizeMs"    # J
    .param p5, "elapsedSinceLastFeedMs"    # J

    .line 342
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p5, p6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "audioTrackUnderrun"

    invoke-direct {p0, p1, v2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->loge(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 347
    return-void
.end method

.method public onBandwidthEstimate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;IJJ)V
    .locals 0
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "totalLoadTimeMs"    # I
    .param p3, "totalBytesLoaded"    # J
    .param p5, "bitrateEstimate"    # J

    .line 416
    return-void
.end method

.method public onDecoderDisabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "trackType"    # I
    .param p3, "counters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 336
    const-string v0, "decoderDisabled"

    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getTrackTypeString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    return-void
.end method

.method public onDecoderEnabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "trackType"    # I
    .param p3, "counters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 293
    const-string v0, "decoderEnabled"

    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getTrackTypeString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 294
    return-void
.end method

.method public onDecoderInitialized(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ILjava/lang/String;J)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "trackType"    # I
    .param p3, "decoderName"    # Ljava/lang/String;
    .param p4, "initializationDurationMs"    # J

    .line 323
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getTrackTypeString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "decoderInitialized"

    invoke-direct {p0, p1, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    return-void
.end method

.method public onDecoderInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "trackType"    # I
    .param p3, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 328
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 331
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getTrackTypeString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->toLogString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 328
    const-string v1, "decoderInputFormat"

    invoke-direct {p0, p1, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    return-void
.end method

.method public onDownstreamFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    .line 430
    iget-object v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->toLogString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "downstreamFormat"

    invoke-direct {p0, p1, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 431
    return-void
.end method

.method public onDrmKeysLoaded(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 455
    const-string v0, "drmKeysLoaded"

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)V

    .line 456
    return-void
.end method

.method public onDrmKeysRemoved(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 450
    const-string v0, "drmKeysRemoved"

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)V

    .line 451
    return-void
.end method

.method public onDrmKeysRestored(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 445
    const-string v0, "drmKeysRestored"

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)V

    .line 446
    return-void
.end method

.method public onDrmSessionAcquired(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 435
    const-string v0, "drmSessionAcquired"

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)V

    .line 436
    return-void
.end method

.method public onDrmSessionManagerError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/Exception;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "e"    # Ljava/lang/Exception;

    .line 440
    const-string v0, "drmSessionManagerError"

    invoke-direct {p0, p1, v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->printInternalError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 441
    return-void
.end method

.method public onDrmSessionReleased(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 460
    const-string v0, "drmSessionReleased"

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)V

    .line 461
    return-void
.end method

.method public onDroppedVideoFrames(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;IJ)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "count"    # I
    .param p3, "elapsedMs"    # J

    .line 351
    const-string v0, "droppedFrames"

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 352
    return-void
.end method

.method public onIsPlayingChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Z)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "isPlaying"    # Z

    .line 116
    const-string v0, "isPlaying"

    invoke-static {p2}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    return-void
.end method

.method public onLoadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 0
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "loadEventInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .param p3, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    .line 399
    return-void
.end method

.method public onLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 0
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "loadEventInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .param p3, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    .line 405
    return-void
.end method

.method public onLoadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;Ljava/io/IOException;Z)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "loadEventInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .param p3, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;
    .param p4, "error"    # Ljava/io/IOException;
    .param p5, "wasCanceled"    # Z

    .line 392
    const-string v0, "loadError"

    invoke-direct {p0, p1, v0, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->printInternalError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 393
    return-void
.end method

.method public onLoadStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 0
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "loadEventInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .param p3, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    .line 383
    return-void
.end method

.method public onLoadingChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Z)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "isLoading"    # Z

    .line 96
    const-string v0, "loading"

    invoke-static {p2}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    return-void
.end method

.method public onMediaPeriodCreated(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 371
    const-string v0, "mediaPeriodCreated"

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)V

    .line 372
    return-void
.end method

.method public onMediaPeriodReleased(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 376
    const-string v0, "mediaPeriodReleased"

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)V

    .line 377
    return-void
.end method

.method public onMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "metadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 286
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "metadata ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getEventTimeString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 287
    const-string v0, "  "

    invoke-direct {p0, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->printMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;)V

    .line 288
    const-string v0, "]"

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 289
    return-void
.end method

.method public onPlaybackParametersChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 142
    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->speed:F

    .line 147
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->pitch:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget-boolean v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->skipSilence:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    .line 145
    const-string/jumbo v1, "speed=%.2f, pitch=%.2f, skipSilence=%s"

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->formatInvariant(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 142
    const-string v1, "playbackParameters"

    invoke-direct {p0, p1, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    return-void
.end method

.method public onPlaybackSuppressionReasonChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;I)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "playbackSuppressionReason"    # I

    .line 108
    nop

    .line 111
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getPlaybackSuppressionReasonString(I)Ljava/lang/String;

    move-result-object v0

    .line 108
    const-string v1, "playbackSuppressionReason"

    invoke-direct {p0, p1, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    return-void
.end method

.method public onPlayerError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "e"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    .line 190
    const-string v0, "playerFailed"

    invoke-direct {p0, p1, v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->loge(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 191
    return-void
.end method

.method public onPlayerStateChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;ZI)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "playWhenReady"    # Z
    .param p3, "state"    # I

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getStateString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "state"

    invoke-direct {p0, p1, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    return-void
.end method

.method public onPositionDiscontinuity(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;I)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "reason"    # I

    .line 131
    const-string v0, "positionDiscontinuity"

    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getDiscontinuityReasonString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    return-void
.end method

.method public onReadingStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 409
    const-string v0, "mediaPeriodReadingStarted"

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)V

    .line 410
    return-void
.end method

.method public onRenderedFirstFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Landroid/view/Surface;)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "surface"    # Landroid/view/Surface;

    .line 366
    const-string v0, "renderedFirstFrame"

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 367
    return-void
.end method

.method public onRepeatModeChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;I)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "repeatMode"    # I

    .line 121
    const-string v0, "repeatMode"

    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getRepeatModeString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    return-void
.end method

.method public onSeekProcessed(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 281
    const-string v0, "seekProcessed"

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)V

    .line 282
    return-void
.end method

.method public onSeekStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 1
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    .line 136
    const-string v0, "seekStarted"

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)V

    .line 137
    return-void
.end method

.method public onShuffleModeChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Z)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "shuffleModeEnabled"    # Z

    .line 126
    const-string/jumbo v0, "shuffleModeEnabled"

    invoke-static {p2}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    return-void
.end method

.method public onSurfaceSizeChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;II)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .line 420
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "surfaceSize"

    invoke-direct {p0, p1, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 421
    return-void
.end method

.method public onTimelineChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;I)V
    .locals 9
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "reason"    # I

    .line 152
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodCount()I

    move-result v0

    .line 153
    .local v0, "periodCount":I
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v1

    .line 154
    .local v1, "windowCount":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "timeline ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 156
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getEventTimeString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", periodCount="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", windowCount="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", reason="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 162
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getTimelineChangeReasonString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 154
    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 163
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v4

    const-string v5, "]"

    if-ge v2, v4, :cond_0

    .line 164
    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v3, v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 165
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "  period ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getDurationMs()J

    move-result-wide v6

    invoke-static {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getTimeString(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 163
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 167
    .end local v2    # "i":I
    :cond_0
    const-string v2, "  ..."

    if-le v0, v3, :cond_1

    .line 168
    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 170
    :cond_1
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-ge v4, v6, :cond_2

    .line 171
    iget-object v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v6, v4, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    .line 172
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "  window ["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    .line 175
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->getDurationMs()J

    move-result-wide v7

    invoke-static {v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getTimeString(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget-boolean v8, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->isSeekable:Z

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget-boolean v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->isDynamic:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 172
    invoke-virtual {p0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 170
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 182
    .end local v4    # "i":I
    :cond_2
    if-le v1, v3, :cond_3

    .line 183
    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 185
    :cond_3
    invoke-virtual {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 186
    return-void
.end method

.method public onTracksChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;)V
    .locals 24
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "ignored"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .param p3, "trackSelections"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    .line 197
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;

    if-eqz v1, :cond_0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;->getCurrentMappedTrackInfo()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 198
    .local v1, "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    :goto_0
    if-nez v1, :cond_1

    .line 199
    const-string/jumbo v2, "tracks"

    const-string v3, "[]"

    move-object/from16 v4, p1

    invoke-direct {v0, v4, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    return-void

    .line 202
    :cond_1
    move-object/from16 v4, p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "tracks ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct/range {p0 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getEventTimeString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 204
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getRendererCount()I

    move-result v2

    .line 205
    .local v2, "rendererCount":I
    const/4 v3, 0x0

    .local v3, "rendererIndex":I
    :goto_1
    const-string v5, ", supported="

    const-string v6, ", "

    const-string v7, " Track:"

    const-string v8, "    Group:"

    const-string v9, "  ]"

    const-string v10, "      "

    const-string v11, "    ]"

    const-string v13, " ["

    if-ge v3, v2, :cond_7

    .line 206
    invoke-virtual {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getTrackGroups(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v14

    .line 207
    .local v14, "rendererTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    move-object/from16 v15, p3

    invoke-virtual {v15, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v12

    .line 208
    .local v12, "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    move/from16 v17, v2

    .end local v2    # "rendererCount":I
    .local v17, "rendererCount":I
    iget v2, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    if-lez v2, :cond_6

    .line 209
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "  Renderer:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 210
    const/4 v2, 0x0

    .local v2, "groupIndex":I
    :goto_2
    iget v4, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    if-ge v2, v4, :cond_3

    .line 211
    invoke-virtual {v14, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v4

    .line 212
    .local v4, "trackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    move-object/from16 v18, v14

    .end local v14    # "rendererTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .local v18, "rendererTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    iget v14, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    .line 215
    move-object/from16 v19, v9

    const/4 v15, 0x0

    invoke-virtual {v1, v3, v2, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getAdaptiveSupport(IIZ)I

    move-result v9

    .line 213
    invoke-static {v14, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getAdaptiveSupportString(II)Ljava/lang/String;

    move-result-object v9

    .line 217
    .local v9, "adaptiveSupport":Ljava/lang/String;
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, ", adaptive_supported="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 218
    const/4 v14, 0x0

    .local v14, "trackIndex":I
    :goto_3
    iget v15, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    if-ge v14, v15, :cond_2

    .line 219
    invoke-static {v12, v4, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getTrackStatusString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;I)Ljava/lang/String;

    move-result-object v15

    .line 220
    .local v15, "status":Ljava/lang/String;
    nop

    .line 222
    invoke-virtual {v1, v3, v2, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getTrackSupport(III)I

    move-result v20

    .line 221
    move-object/from16 v21, v1

    .end local v1    # "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .local v21, "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    invoke-static/range {v20 .. v20}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->getFormatSupportString(I)Ljava/lang/String;

    move-result-object v1

    .line 223
    .local v1, "formatSupport":Ljava/lang/String;
    move/from16 v20, v2

    .end local v2    # "groupIndex":I
    .local v20, "groupIndex":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 229
    invoke-virtual {v4, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v22

    move/from16 v23, v3

    .end local v3    # "rendererIndex":I
    .local v23, "rendererIndex":I
    invoke-static/range {v22 .. v22}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->toLogString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 223
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 218
    .end local v1    # "formatSupport":Ljava/lang/String;
    .end local v15    # "status":Ljava/lang/String;
    add-int/lit8 v14, v14, 0x1

    move/from16 v2, v20

    move-object/from16 v1, v21

    move/from16 v3, v23

    goto :goto_3

    .end local v20    # "groupIndex":I
    .end local v21    # "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .end local v23    # "rendererIndex":I
    .local v1, "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .restart local v2    # "groupIndex":I
    .restart local v3    # "rendererIndex":I
    :cond_2
    move-object/from16 v21, v1

    move/from16 v20, v2

    move/from16 v23, v3

    .line 233
    .end local v1    # "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .end local v2    # "groupIndex":I
    .end local v3    # "rendererIndex":I
    .end local v14    # "trackIndex":I
    .restart local v20    # "groupIndex":I
    .restart local v21    # "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .restart local v23    # "rendererIndex":I
    invoke-virtual {v0, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 210
    .end local v4    # "trackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .end local v9    # "adaptiveSupport":Ljava/lang/String;
    add-int/lit8 v2, v20, 0x1

    move-object/from16 v15, p3

    move-object/from16 v14, v18

    move-object/from16 v9, v19

    .end local v20    # "groupIndex":I
    .restart local v2    # "groupIndex":I
    goto/16 :goto_2

    .end local v18    # "rendererTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .end local v21    # "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .end local v23    # "rendererIndex":I
    .restart local v1    # "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .restart local v3    # "rendererIndex":I
    .local v14, "rendererTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    :cond_3
    move-object/from16 v21, v1

    move/from16 v20, v2

    move/from16 v23, v3

    move-object/from16 v19, v9

    move-object/from16 v18, v14

    .line 236
    .end local v1    # "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .end local v2    # "groupIndex":I
    .end local v3    # "rendererIndex":I
    .end local v14    # "rendererTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .restart local v18    # "rendererTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .restart local v21    # "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .restart local v23    # "rendererIndex":I
    if-eqz v12, :cond_5

    .line 237
    const/4 v1, 0x0

    .local v1, "selectionIndex":I
    :goto_4
    invoke-interface {v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->length()I

    move-result v2

    if-ge v1, v2, :cond_5

    .line 238
    invoke-interface {v12, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v2

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 239
    .local v2, "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    if-eqz v2, :cond_4

    .line 240
    const-string v3, "    Metadata ["

    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 241
    invoke-direct {v0, v2, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->printMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;)V

    .line 242
    invoke-virtual {v0, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 243
    goto :goto_5

    .line 237
    .end local v2    # "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 247
    .end local v1    # "selectionIndex":I
    :cond_5
    :goto_5
    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    goto :goto_6

    .line 208
    .end local v18    # "rendererTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .end local v21    # "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .end local v23    # "rendererIndex":I
    .local v1, "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .restart local v3    # "rendererIndex":I
    .restart local v14    # "rendererTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    :cond_6
    move-object/from16 v21, v1

    move/from16 v23, v3

    move-object/from16 v18, v14

    .line 205
    .end local v1    # "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .end local v3    # "rendererIndex":I
    .end local v12    # "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .end local v14    # "rendererTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .restart local v21    # "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .restart local v23    # "rendererIndex":I
    :goto_6
    add-int/lit8 v3, v23, 0x1

    move-object/from16 v4, p1

    move/from16 v2, v17

    move-object/from16 v1, v21

    .end local v23    # "rendererIndex":I
    .restart local v3    # "rendererIndex":I
    goto/16 :goto_1

    .end local v17    # "rendererCount":I
    .end local v21    # "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .restart local v1    # "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .local v2, "rendererCount":I
    :cond_7
    move-object/from16 v21, v1

    move/from16 v17, v2

    move/from16 v23, v3

    move-object v1, v9

    .line 251
    .end local v1    # "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .end local v2    # "rendererCount":I
    .end local v3    # "rendererIndex":I
    .restart local v17    # "rendererCount":I
    .restart local v21    # "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    invoke-virtual/range {v21 .. v21}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getUnmappedTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v2

    .line 252
    .local v2, "unassociatedTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    iget v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    if-lez v3, :cond_a

    .line 253
    const-string v3, "  Renderer:None ["

    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 254
    const/4 v3, 0x0

    .local v3, "groupIndex":I
    :goto_7
    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    if-ge v3, v4, :cond_9

    .line 255
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 256
    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v4

    .line 257
    .restart local v4    # "trackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    const/4 v9, 0x0

    .local v9, "trackIndex":I
    :goto_8
    iget v12, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    if-ge v9, v12, :cond_8

    .line 258
    const/16 v16, 0x0

    invoke-static/range {v16 .. v16}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->getTrackStatusString(Z)Ljava/lang/String;

    move-result-object v12

    .line 259
    .local v12, "status":Ljava/lang/String;
    nop

    .line 260
    invoke-static/range {v16 .. v16}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->getFormatSupportString(I)Ljava/lang/String;

    move-result-object v14

    .line 262
    .local v14, "formatSupport":Ljava/lang/String;
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    .line 268
    invoke-virtual {v4, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v18

    move-object/from16 v19, v2

    .end local v2    # "unassociatedTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .local v19, "unassociatedTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    invoke-static/range {v18 .. v18}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->toLogString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 262
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 257
    .end local v12    # "status":Ljava/lang/String;
    .end local v14    # "formatSupport":Ljava/lang/String;
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v2, v19

    goto :goto_8

    .end local v19    # "unassociatedTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .restart local v2    # "unassociatedTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    :cond_8
    move-object/from16 v19, v2

    const/16 v16, 0x0

    .line 272
    .end local v2    # "unassociatedTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .end local v9    # "trackIndex":I
    .restart local v19    # "unassociatedTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    invoke-virtual {v0, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 254
    .end local v4    # "trackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .end local v19    # "unassociatedTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .restart local v2    # "unassociatedTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    :cond_9
    move-object/from16 v19, v2

    .line 274
    .end local v2    # "unassociatedTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .end local v3    # "groupIndex":I
    .restart local v19    # "unassociatedTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    goto :goto_9

    .line 252
    .end local v19    # "unassociatedTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .restart local v2    # "unassociatedTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    :cond_a
    move-object/from16 v19, v2

    .line 276
    .end local v2    # "unassociatedTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .restart local v19    # "unassociatedTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    :goto_9
    const-string v1, "]"

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Ljava/lang/String;)V

    .line 277
    return-void
.end method

.method public onUpstreamDiscarded(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    .line 425
    iget-object v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->toLogString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "upstreamDiscarded"

    invoke-direct {p0, p1, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 426
    return-void
.end method

.method public onVideoSizeChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;IIIF)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "width"    # I
    .param p3, "height"    # I
    .param p4, "unappliedRotationDegrees"    # I
    .param p5, "pixelWidthHeightRatio"    # F

    .line 361
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "videoSize"

    invoke-direct {p0, p1, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 362
    return-void
.end method

.method public onVolumeChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;F)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "volume"    # F

    .line 317
    const-string/jumbo v0, "volume"

    invoke-static {p2}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventLogger;->logd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 318
    return-void
.end method
