.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/BaseTrackSelection;
.source "AdaptiveTrackSelection.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$BandwidthProvider;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;
    }
.end annotation


# static fields
.field public static final DEFAULT_BANDWIDTH_FRACTION:F = 0.7f

.field public static final DEFAULT_BUFFERED_FRACTION_TO_LIVE_EDGE_FOR_QUALITY_INCREASE:F = 0.75f

.field public static final DEFAULT_MAX_DURATION_FOR_QUALITY_DECREASE_MS:I = 0x61a8

.field public static final DEFAULT_MIN_DURATION_FOR_QUALITY_INCREASE_MS:I = 0x2710

.field public static final DEFAULT_MIN_DURATION_TO_RETAIN_AFTER_DISCARD_MS:I = 0x61a8

.field public static final DEFAULT_MIN_TIME_BETWEEN_BUFFER_REEVALUTATION_MS:J = 0x7d0L


# instance fields
.field private final bandwidthProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$BandwidthProvider;

.field private final bufferedFractionToLiveEdgeForQualityIncrease:F

.field private final clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

.field private lastBufferEvaluationMs:J

.field private final maxDurationForQualityDecreaseUs:J

.field private final minDurationForQualityIncreaseUs:J

.field private final minDurationToRetainAfterDiscardUs:J

.field private final minTimeBetweenBufferReevaluationMs:J

.field private playbackSpeed:F

.field private reason:I

.field private selectedIndex:I


# direct methods
.method private constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$BandwidthProvider;JJJFJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V
    .locals 6
    .param p1, "group"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .param p2, "tracks"    # [I
    .param p3, "bandwidthProvider"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$BandwidthProvider;
    .param p4, "minDurationForQualityIncreaseMs"    # J
    .param p6, "maxDurationForQualityDecreaseMs"    # J
    .param p8, "minDurationToRetainAfterDiscardMs"    # J
    .param p10, "bufferedFractionToLiveEdgeForQualityIncrease"    # F
    .param p11, "minTimeBetweenBufferReevaluationMs"    # J
    .param p13, "clock"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    .line 391
    invoke-direct/range {p0 .. p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/BaseTrackSelection;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[I)V

    .line 392
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->bandwidthProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$BandwidthProvider;

    .line 393
    const-wide/16 v0, 0x3e8

    mul-long v2, p4, v0

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->minDurationForQualityIncreaseUs:J

    .line 394
    mul-long v2, p6, v0

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->maxDurationForQualityDecreaseUs:J

    .line 395
    mul-long/2addr v0, p8

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->minDurationToRetainAfterDiscardUs:J

    .line 396
    move/from16 v0, p10

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->bufferedFractionToLiveEdgeForQualityIncrease:F

    .line 398
    move-wide/from16 v1, p11

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->minTimeBetweenBufferReevaluationMs:J

    .line 399
    move-object/from16 v3, p13

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    .line 400
    const/high16 v4, 0x3f800000    # 1.0f

    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->playbackSpeed:F

    .line 401
    const/4 v4, 0x0

    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->reason:I

    .line 402
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->lastBufferEvaluationMs:J

    .line 403
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$BandwidthProvider;JJJFJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$1;)V
    .locals 0
    .param p1, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .param p2, "x1"    # [I
    .param p3, "x2"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$BandwidthProvider;
    .param p4, "x3"    # J
    .param p6, "x4"    # J
    .param p8, "x5"    # J
    .param p10, "x6"    # F
    .param p11, "x7"    # J
    .param p13, "x8"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;
    .param p14, "x9"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$1;

    .line 37
    invoke-direct/range {p0 .. p13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$BandwidthProvider;JJJFJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;)V
    .locals 17
    .param p1, "group"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .param p2, "tracks"    # [I
    .param p3, "bandwidthMeter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

    .line 314
    const-wide/16 v14, 0x7d0

    sget-object v16, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x2710

    const-wide/16 v8, 0x61a8

    const-wide/16 v10, 0x61a8

    const v12, 0x3f333333    # 0.7f

    const/high16 v13, 0x3f400000    # 0.75f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    invoke-direct/range {v0 .. v16}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;JJJJFFJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V

    .line 326
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;JJJJFFJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V
    .locals 16
    .param p1, "group"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .param p2, "tracks"    # [I
    .param p3, "bandwidthMeter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .param p4, "reservedBandwidth"    # J
    .param p6, "minDurationForQualityIncreaseMs"    # J
    .param p8, "maxDurationForQualityDecreaseMs"    # J
    .param p10, "minDurationToRetainAfterDiscardMs"    # J
    .param p12, "bandwidthFraction"    # F
    .param p13, "bufferedFractionToLiveEdgeForQualityIncrease"    # F
    .param p14, "minTimeBetweenBufferReevaluationMs"    # J
    .param p16, "clock"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    .line 369
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;

    move-object/from16 v14, p3

    move-wide/from16 v0, p4

    move/from16 v15, p12

    invoke-direct {v3, v14, v15, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;FJ)V

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v4, p6

    move-wide/from16 v6, p8

    move-wide/from16 v8, p10

    move/from16 v10, p13

    move-wide/from16 v11, p14

    move-object/from16 v13, p16

    invoke-direct/range {v0 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$BandwidthProvider;JJJFJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V

    .line 379
    return-void
.end method

.method static synthetic access$000([[J)[[[J
    .locals 1
    .param p0, "x0"    # [[J

    .line 37
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->getAllocationCheckpoints([[J)[[[J

    move-result-object v0

    return-object v0
.end method

.method private static countArrayElements([[D)I
    .locals 5
    .param p0, "array"    # [[D

    .line 734
    const/4 v0, 0x0

    .line 735
    .local v0, "count":I
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p0, v2

    .line 736
    .local v3, "subArray":[D
    array-length v4, v3

    add-int/2addr v0, v4

    .line 735
    .end local v3    # "subArray":[D
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 738
    :cond_0
    return v0
.end method

.method private determineIdealSelectedIndex(J)I
    .locals 8
    .param p1, "nowMs"    # J

    .line 575
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->bandwidthProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$BandwidthProvider;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$BandwidthProvider;->getAllocatedBandwidth()J

    move-result-wide v5

    .line 576
    .local v5, "effectiveBitrate":J
    const/4 v0, 0x0

    .line 577
    .local v0, "lowestBitrateNonBlacklistedIndex":I
    const/4 v1, 0x0

    move v7, v1

    .local v7, "i":I
    :goto_0
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->length:I

    if-ge v7, v1, :cond_3

    .line 578
    const-wide/high16 v1, -0x8000000000000000L

    cmp-long v1, p1, v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, v7, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->isBlacklisted(IJ)Z

    move-result v1

    if-nez v1, :cond_2

    .line 579
    :cond_0
    invoke-virtual {p0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v2

    .line 580
    .local v2, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->playbackSpeed:F

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->canSelectFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;IFJ)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 581
    return v7

    .line 583
    :cond_1
    move v0, v7

    .line 577
    .end local v2    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 587
    .end local v7    # "i":I
    :cond_3
    return v0
.end method

.method private static getAllocationCheckpoints([[J)[[[J
    .locals 17
    .param p0, "trackBitrates"    # [[J

    .line 664
    move-object/from16 v0, p0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->getLogArrayValues([[J)[[D

    move-result-object v1

    .line 665
    .local v1, "logBitrates":[[D
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->getSwitchPoints([[D)[[D

    move-result-object v2

    .line 670
    .local v2, "switchPoints":[[D
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->countArrayElements([[D)I

    move-result v3

    const/4 v4, 0x3

    add-int/2addr v3, v4

    .line 671
    .local v3, "checkpointCount":I
    array-length v5, v1

    new-array v4, v4, [I

    const/4 v6, 0x2

    aput v6, v4, v6

    const/4 v6, 0x1

    aput v3, v4, v6

    const/4 v7, 0x0

    aput v5, v4, v7

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[[J

    .line 672
    .local v4, "checkpoints":[[[J
    array-length v5, v1

    new-array v5, v5, [I

    .line 673
    .local v5, "currentSelection":[I
    invoke-static {v4, v6, v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->setCheckpointValues([[[JI[[J[I)V

    .line 674
    const/4 v8, 0x2

    .local v8, "checkpointIndex":I
    :goto_0
    add-int/lit8 v9, v3, -0x1

    if-ge v8, v9, :cond_3

    .line 675
    const/4 v9, 0x0

    .line 676
    .local v9, "nextUpdateIndex":I
    const-wide v10, 0x7fefffffffffffffL    # Double.MAX_VALUE

    .line 677
    .local v10, "nextUpdateSwitchPoint":D
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_1
    array-length v13, v1

    if-ge v12, v13, :cond_2

    .line 678
    aget v13, v5, v12

    add-int/2addr v13, v6

    aget-object v14, v1, v12

    array-length v14, v14

    if-ne v13, v14, :cond_0

    .line 679
    goto :goto_2

    .line 681
    :cond_0
    aget-object v13, v2, v12

    aget v14, v5, v12

    aget-wide v14, v13, v14

    .line 682
    .local v14, "switchPoint":D
    cmpg-double v13, v14, v10

    if-gez v13, :cond_1

    .line 683
    move-wide v10, v14

    .line 684
    move v9, v12

    .line 677
    .end local v14    # "switchPoint":D
    :cond_1
    :goto_2
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 687
    .end local v12    # "i":I
    :cond_2
    aget v12, v5, v9

    add-int/2addr v12, v6

    aput v12, v5, v9

    .line 688
    invoke-static {v4, v8, v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->setCheckpointValues([[[JI[[J[I)V

    .line 674
    .end local v9    # "nextUpdateIndex":I
    .end local v10    # "nextUpdateSwitchPoint":D
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 690
    .end local v8    # "checkpointIndex":I
    :cond_3
    array-length v8, v4

    move v9, v7

    :goto_3
    if-ge v9, v8, :cond_4

    aget-object v10, v4, v9

    .line 691
    .local v10, "points":[[J
    add-int/lit8 v11, v3, -0x1

    aget-object v11, v10, v11

    add-int/lit8 v12, v3, -0x2

    aget-object v12, v10, v12

    aget-wide v13, v12, v7

    const-wide/16 v15, 0x2

    mul-long/2addr v13, v15

    aput-wide v13, v11, v7

    .line 692
    add-int/lit8 v11, v3, -0x1

    aget-object v11, v10, v11

    add-int/lit8 v12, v3, -0x2

    aget-object v12, v10, v12

    aget-wide v13, v12, v6

    mul-long/2addr v13, v15

    aput-wide v13, v11, v6

    .line 690
    .end local v10    # "points":[[J
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 694
    :cond_4
    return-object v4
.end method

.method private static getLogArrayValues([[J)[[D
    .locals 9
    .param p0, "values"    # [[J

    .line 699
    array-length v0, p0

    new-array v0, v0, [[D

    .line 700
    .local v0, "logValues":[[D
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    .line 701
    aget-object v2, p0, v1

    array-length v2, v2

    new-array v2, v2, [D

    aput-object v2, v0, v1

    .line 702
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_1
    aget-object v3, p0, v1

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 703
    aget-object v3, v0, v1

    aget-object v4, p0, v1

    aget-wide v5, v4, v2

    const-wide/16 v7, -0x1

    cmp-long v4, v5, v7

    if-nez v4, :cond_0

    const-wide/16 v4, 0x0

    goto :goto_2

    :cond_0
    aget-object v4, p0, v1

    aget-wide v5, v4, v2

    long-to-double v4, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->log(D)D

    move-result-wide v4

    :goto_2
    aput-wide v4, v3, v2

    .line 702
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 700
    .end local v2    # "j":I
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 706
    .end local v1    # "i":I
    :cond_2
    return-object v0
.end method

.method private static getSwitchPoints([[D)[[D
    .locals 12
    .param p0, "logBitrates"    # [[D

    .line 716
    array-length v0, p0

    new-array v0, v0, [[D

    .line 717
    .local v0, "switchPoints":[[D
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_3

    .line 718
    aget-object v2, p0, v1

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    new-array v2, v2, [D

    aput-object v2, v0, v1

    .line 719
    aget-object v2, v0, v1

    array-length v2, v2

    if-nez v2, :cond_0

    .line 720
    goto :goto_3

    .line 722
    :cond_0
    aget-object v2, p0, v1

    aget-object v3, p0, v1

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    aget-wide v3, v2, v3

    aget-object v2, p0, v1

    const/4 v5, 0x0

    aget-wide v6, v2, v5

    sub-double/2addr v3, v6

    .line 723
    .local v3, "totalBitrateDiff":D
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_1
    aget-object v6, p0, v1

    array-length v6, v6

    add-int/lit8 v6, v6, -0x1

    if-ge v2, v6, :cond_2

    .line 724
    aget-object v6, p0, v1

    aget-wide v7, v6, v2

    aget-object v6, p0, v1

    add-int/lit8 v9, v2, 0x1

    aget-wide v9, v6, v9

    add-double/2addr v7, v9

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v7, v9

    .line 725
    .local v7, "switchBitrate":D
    aget-object v6, v0, v1

    .line 726
    const-wide/16 v9, 0x0

    cmpl-double v9, v3, v9

    if-nez v9, :cond_1

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    goto :goto_2

    :cond_1
    aget-object v9, p0, v1

    aget-wide v10, v9, v5

    sub-double v9, v7, v10

    div-double/2addr v9, v3

    :goto_2
    aput-wide v9, v6, v2

    .line 723
    .end local v7    # "switchBitrate":D
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 717
    .end local v2    # "j":I
    .end local v3    # "totalBitrateDiff":D
    :cond_2
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 729
    .end local v1    # "i":I
    :cond_3
    return-object v0
.end method

.method private minDurationForQualityIncreaseUs(J)J
    .locals 3
    .param p1, "availableDurationUs"    # J

    .line 591
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, p1, v0

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->minDurationForQualityIncreaseUs:J

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 593
    .local v0, "isAvailableDurationTooShort":Z
    :goto_0
    if-eqz v0, :cond_1

    .line 594
    long-to-float v1, p1

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->bufferedFractionToLiveEdgeForQualityIncrease:F

    mul-float/2addr v1, v2

    float-to-long v1, v1

    goto :goto_1

    .line 595
    :cond_1
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->minDurationForQualityIncreaseUs:J

    .line 593
    :goto_1
    return-wide v1
.end method

.method private static setCheckpointValues([[[JI[[J[I)V
    .locals 7
    .param p0, "checkpoints"    # [[[J
    .param p1, "checkpointIndex"    # I
    .param p2, "trackBitrates"    # [[J
    .param p3, "selectedTracks"    # [I

    .line 752
    const-wide/16 v0, 0x0

    .line 753
    .local v0, "totalBitrate":J
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_0

    .line 754
    aget-object v3, p0, v2

    aget-object v3, v3, p1

    aget-object v4, p2, v2

    aget v5, p3, v2

    aget-wide v5, v4, v5

    const/4 v4, 0x1

    aput-wide v5, v3, v4

    .line 755
    aget-object v3, p0, v2

    aget-object v3, v3, p1

    aget-wide v4, v3, v4

    add-long/2addr v0, v4

    .line 753
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 757
    .end local v2    # "i":I
    :cond_0
    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    :goto_1
    if-ge v4, v2, :cond_1

    aget-object v5, p0, v4

    .line 758
    .local v5, "points":[[J
    aget-object v6, v5, p1

    aput-wide v0, v6, v3

    .line 757
    .end local v5    # "points":[[J
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 760
    :cond_1
    return-void
.end method


# virtual methods
.method protected canSelectFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;IFJ)Z
    .locals 2
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p2, "trackBitrate"    # I
    .param p3, "playbackSpeed"    # F
    .param p4, "effectiveBitrate"    # J

    .line 543
    int-to-float v0, p2

    mul-float/2addr v0, p3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-long v0, v0

    cmp-long v0, v0, p4

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public enable()V
    .locals 2

    .line 418
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->lastBufferEvaluationMs:J

    .line 419
    return-void
.end method

.method public evaluateQueueSize(JLjava/util/List;)I
    .locals 19
    .param p1, "playbackPositionUs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;",
            ">;)I"
        }
    .end annotation

    .line 489
    .local p3, "queue":Ljava/util/List;, "Ljava/util/List<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->elapsedRealtime()J

    move-result-wide v2

    .line 490
    .local v2, "nowMs":J
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->shouldEvaluateQueueSize(J)Z

    move-result v4

    if-nez v4, :cond_0

    .line 491
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    return v4

    .line 494
    :cond_0
    iput-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->lastBufferEvaluationMs:J

    .line 495
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 496
    const/4 v4, 0x0

    return v4

    .line 499
    :cond_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    .line 500
    .local v4, "queueSize":I
    add-int/lit8 v5, v4, -0x1

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;

    .line 501
    .local v5, "lastChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;
    iget-wide v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;->startTimeUs:J

    sub-long v6, v6, p1

    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->playbackSpeed:F

    .line 502
    invoke-static {v6, v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getPlayoutDurationForMediaDuration(JF)J

    move-result-wide v6

    .line 504
    .local v6, "playoutBufferedDurationBeforeLastChunkUs":J
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->getMinDurationToRetainAfterDiscardUs()J

    move-result-wide v8

    .line 505
    .local v8, "minDurationToRetainAfterDiscardUs":J
    cmp-long v10, v6, v8

    if-gez v10, :cond_2

    .line 506
    return v4

    .line 508
    :cond_2
    invoke-direct {v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->determineIdealSelectedIndex(J)I

    move-result v10

    .line 509
    .local v10, "idealSelectedIndex":I
    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v11

    .line 513
    .local v11, "idealFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_0
    if-ge v12, v4, :cond_4

    .line 514
    invoke-interface {v1, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;

    .line 515
    .local v13, "chunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;
    iget-object v14, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 516
    .local v14, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    move-wide v15, v2

    .end local v2    # "nowMs":J
    .local v15, "nowMs":J
    iget-wide v1, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;->startTimeUs:J

    sub-long v1, v1, p1

    .line 517
    .local v1, "mediaDurationBeforeThisChunkUs":J
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->playbackSpeed:F

    .line 518
    invoke-static {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getPlayoutDurationForMediaDuration(JF)J

    move-result-wide v17

    .line 519
    .local v17, "playoutDurationBeforeThisChunkUs":J
    cmp-long v3, v17, v8

    if-ltz v3, :cond_3

    iget v3, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    iget v0, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    if-ge v3, v0, :cond_3

    iget v0, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    const/4 v3, -0x1

    if-eq v0, v3, :cond_3

    iget v0, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    const/16 v3, 0x2d0

    if-ge v0, v3, :cond_3

    iget v0, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    const/4 v3, -0x1

    if-eq v0, v3, :cond_3

    iget v0, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    const/16 v3, 0x500

    if-ge v0, v3, :cond_3

    iget v0, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    iget v3, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    if-ge v0, v3, :cond_3

    .line 524
    return v12

    .line 513
    .end local v1    # "mediaDurationBeforeThisChunkUs":J
    .end local v13    # "chunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;
    .end local v14    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v17    # "playoutDurationBeforeThisChunkUs":J
    :cond_3
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-wide v2, v15

    goto :goto_0

    .line 527
    .end local v12    # "i":I
    .end local v15    # "nowMs":J
    .restart local v2    # "nowMs":J
    :cond_4
    return v4
.end method

.method public experimental_setBandwidthAllocationCheckpoints([[J)V
    .locals 1
    .param p1, "allocationCheckpoints"    # [[J

    .line 412
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->bandwidthProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$BandwidthProvider;

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;

    .line 413
    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;->experimental_setBandwidthAllocationCheckpoints([[J)V

    .line 414
    return-void
.end method

.method protected getMinDurationToRetainAfterDiscardUs()J
    .locals 2

    .line 565
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->minDurationToRetainAfterDiscardUs:J

    return-wide v0
.end method

.method public getSelectedIndex()I
    .locals 1

    .line 473
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->selectedIndex:I

    return v0
.end method

.method public getSelectionData()Ljava/lang/Object;
    .locals 1

    .line 484
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSelectionReason()I
    .locals 1

    .line 478
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->reason:I

    return v0
.end method

.method public onPlaybackSpeed(F)V
    .locals 0
    .param p1, "playbackSpeed"    # F

    .line 423
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->playbackSpeed:F

    .line 424
    return-void
.end method

.method protected shouldEvaluateQueueSize(J)Z
    .locals 4
    .param p1, "nowMs"    # J

    .line 554
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->lastBufferEvaluationMs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->lastBufferEvaluationMs:J

    sub-long v0, p1, v0

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->minTimeBetweenBufferReevaluationMs:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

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

.method public updateSelectedTrack(JJJLjava/util/List;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;)V
    .locals 7
    .param p1, "playbackPositionUs"    # J
    .param p3, "bufferedDurationUs"    # J
    .param p5, "availableDurationUs"    # J
    .param p8, "mediaChunkIterators"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJJ",
            "Ljava/util/List<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;",
            ">;[",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;",
            ")V"
        }
    .end annotation

    .line 433
    .local p7, "queue":Ljava/util/List;, "Ljava/util/List<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->elapsedRealtime()J

    move-result-wide v0

    .line 436
    .local v0, "nowMs":J
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->reason:I

    if-nez v2, :cond_0

    .line 437
    const/4 v2, 0x1

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->reason:I

    .line 438
    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->determineIdealSelectedIndex(J)I

    move-result v2

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->selectedIndex:I

    .line 439
    return-void

    .line 443
    :cond_0
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->selectedIndex:I

    .line 444
    .local v2, "currentSelectedIndex":I
    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->determineIdealSelectedIndex(J)I

    move-result v3

    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->selectedIndex:I

    .line 445
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->selectedIndex:I

    if-ne v3, v2, :cond_1

    .line 446
    return-void

    .line 449
    :cond_1
    invoke-virtual {p0, v2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->isBlacklisted(IJ)Z

    move-result v3

    if-nez v3, :cond_3

    .line 451
    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v3

    .line 452
    .local v3, "currentFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->selectedIndex:I

    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v4

    .line 453
    .local v4, "selectedFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    iget v6, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    if-le v5, v6, :cond_2

    .line 454
    invoke-direct {p0, p5, p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->minDurationForQualityIncreaseUs(J)J

    move-result-wide v5

    cmp-long v5, p3, v5

    if-gez v5, :cond_2

    .line 457
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->selectedIndex:I

    goto :goto_0

    .line 458
    :cond_2
    iget v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    iget v6, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    if-ge v5, v6, :cond_3

    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->maxDurationForQualityDecreaseUs:J

    cmp-long v5, p3, v5

    if-ltz v5, :cond_3

    .line 462
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->selectedIndex:I

    .line 466
    .end local v3    # "currentFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v4    # "selectedFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :cond_3
    :goto_0
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->selectedIndex:I

    if-eq v3, v2, :cond_4

    .line 467
    const/4 v3, 0x3

    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->reason:I

    .line 469
    :cond_4
    return-void
.end method
