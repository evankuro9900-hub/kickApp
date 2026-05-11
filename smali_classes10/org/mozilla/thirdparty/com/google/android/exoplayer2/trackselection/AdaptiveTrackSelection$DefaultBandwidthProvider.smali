.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;
.super Ljava/lang/Object;
.source "AdaptiveTrackSelection.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$BandwidthProvider;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DefaultBandwidthProvider"
.end annotation


# instance fields
.field private allocationCheckpoints:[[J

.field private final bandwidthFraction:F

.field private final bandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

.field private final reservedBandwidth:J


# direct methods
.method constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;FJ)V
    .locals 0
    .param p1, "bandwidthMeter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .param p2, "bandwidthFraction"    # F
    .param p3, "reservedBandwidth"    # J

    .line 617
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 618
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;->bandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

    .line 619
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;->bandwidthFraction:F

    .line 620
    iput-wide p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;->reservedBandwidth:J

    .line 621
    return-void
.end method


# virtual methods
.method experimental_setBandwidthAllocationCheckpoints([[J)V
    .locals 2
    .param p1, "allocationCheckpoints"    # [[J

    .line 646
    array-length v0, p1

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 647
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;->allocationCheckpoints:[[J

    .line 648
    return-void
.end method

.method public getAllocatedBandwidth()J
    .locals 14

    .line 627
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;->bandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;->getBitrateEstimate()J

    move-result-wide v0

    long-to-float v0, v0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;->bandwidthFraction:F

    mul-float/2addr v0, v1

    float-to-long v0, v0

    .line 628
    .local v0, "totalBandwidth":J
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;->reservedBandwidth:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 629
    .local v2, "allocatableBandwidth":J
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;->allocationCheckpoints:[[J

    if-nez v4, :cond_0

    .line 630
    return-wide v2

    .line 632
    :cond_0
    const/4 v4, 0x1

    .line 633
    .local v4, "nextIndex":I
    :goto_0
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;->allocationCheckpoints:[[J

    array-length v5, v5

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    const/4 v7, 0x0

    if-ge v4, v5, :cond_1

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;->allocationCheckpoints:[[J

    aget-object v5, v5, v4

    aget-wide v8, v5, v7

    cmp-long v5, v8, v2

    if-gez v5, :cond_1

    .line 635
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 637
    :cond_1
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;->allocationCheckpoints:[[J

    add-int/lit8 v8, v4, -0x1

    aget-object v5, v5, v8

    .line 638
    .local v5, "previous":[J
    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;->allocationCheckpoints:[[J

    aget-object v8, v8, v4

    .line 639
    .local v8, "next":[J
    aget-wide v9, v5, v7

    sub-long v9, v2, v9

    long-to-float v9, v9

    aget-wide v10, v8, v7

    aget-wide v12, v5, v7

    sub-long/2addr v10, v12

    long-to-float v7, v10

    div-float/2addr v9, v7

    .line 641
    .local v9, "fractionBetweenCheckpoints":F
    aget-wide v10, v5, v6

    aget-wide v12, v8, v6

    aget-wide v6, v5, v6

    sub-long/2addr v12, v6

    long-to-float v6, v12

    mul-float/2addr v6, v9

    float-to-long v6, v6

    add-long/2addr v10, v6

    return-wide v10
.end method
