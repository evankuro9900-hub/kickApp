.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
.super Ljava/lang/Object;
.source "SampleQueue.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$UpstreamFormatChangedListener;
    }
.end annotation


# static fields
.field static final SAMPLE_CAPACITY_INCREMENT:I = 0x3e8


# instance fields
.field private absoluteFirstIndex:I

.field private capacity:I

.field private cryptoDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

.field private currentDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<",
            "*>;"
        }
    .end annotation
.end field

.field private downstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private final drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "*>;"
        }
    .end annotation
.end field

.field private final extrasHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;

.field private flags:[I

.field private formats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private isLastSampleQueued:Z

.field private largestDiscardedTimestampUs:J

.field private largestQueuedTimestampUs:J

.field private length:I

.field private offsets:[J

.field private pendingSplice:Z

.field private pendingUpstreamFormatAdjustment:Z

.field private readPosition:I

.field private relativeFirstIndex:I

.field private final sampleDataQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;

.field private sampleOffsetUs:J

.field private sizes:[I

.field private sourceIds:[I

.field private timesUs:[J

.field private unadjustedUpstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private upstreamCommittedFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private upstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private upstreamFormatChangeListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$UpstreamFormatChangedListener;

.field private upstreamFormatRequired:Z

.field private upstreamKeyframeRequired:Z

.field private upstreamSourceId:I


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)V
    .locals 2
    .param p1, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "*>;)V"
        }
    .end annotation

    .line 97
    .local p2, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<*>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sampleDataQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;

    .line 99
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    .line 100
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->extrasHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;

    .line 101
    const/16 v0, 0x3e8

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    .line 102
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sourceIds:[I

    .line 103
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    new-array v0, v0, [J

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->offsets:[J

    .line 104
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    new-array v0, v0, [J

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->timesUs:[J

    .line 105
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->flags:[I

    .line 106
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sizes:[I

    .line 107
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->cryptoDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    .line 108
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->formats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 109
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->largestDiscardedTimestampUs:J

    .line 110
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->largestQueuedTimestampUs:J

    .line 111
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormatRequired:Z

    .line 112
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamKeyframeRequired:Z

    .line 113
    return-void
.end method

.method private declared-synchronized attemptSplice(J)Z
    .locals 8
    .param p1, "timeUs"    # J

    monitor-enter p0

    .line 726
    :try_start_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 729
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->largestDiscardedTimestampUs:J

    .line 726
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v0, :cond_1

    .line 727
    cmp-long v0, p1, v1

    if-lez v0, :cond_0

    move v3, v4

    :cond_0
    monitor-exit p0

    return v3

    .line 729
    :cond_1
    :try_start_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    .line 730
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getLargestTimestamp(I)J

    move-result-wide v5

    invoke-static {v1, v2, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 731
    .local v0, "largestReadTimestampUs":J
    cmp-long v2, v0, p1

    if-ltz v2, :cond_2

    .line 732
    monitor-exit p0

    return v3

    .line 734
    :cond_2
    :try_start_2
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    .line 735
    .local v2, "retainCount":I
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    sub-int/2addr v3, v4

    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getRelativeIndex(I)I

    move-result v3

    .line 736
    .local v3, "relativeSampleIndex":I
    :cond_3
    :goto_0
    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    if-le v2, v5, :cond_4

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->timesUs:[J

    aget-wide v6, v5, v3

    cmp-long v5, v6, p1

    if-ltz v5, :cond_4

    .line 737
    add-int/lit8 v2, v2, -0x1

    .line 738
    add-int/lit8 v3, v3, -0x1

    .line 739
    const/4 v5, -0x1

    if-ne v3, v5, :cond_3

    .line 740
    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    add-int/lit8 v3, v5, -0x1

    goto :goto_0

    .line 743
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :cond_4
    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->absoluteFirstIndex:I

    add-int/2addr v5, v2

    invoke-direct {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->discardUpstreamSampleMetadata(I)J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 744
    monitor-exit p0

    return v4

    .line 725
    .end local v0    # "largestReadTimestampUs":J
    .end local v2    # "retainCount":I
    .end local v3    # "relativeSampleIndex":I
    .end local p1    # "timeUs":J
    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method private declared-synchronized commitSample(JIJILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V
    .locals 16
    .param p1, "timeUs"    # J
    .param p3, "sampleFlags"    # I
    .param p4, "offset"    # J
    .param p6, "size"    # I
    .param p7, "cryptoData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    monitor-enter p0

    .line 658
    :try_start_0
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamKeyframeRequired:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x0

    if-eqz v0, :cond_1

    .line 659
    and-int/lit8 v0, p3, 0x1

    if-nez v0, :cond_0

    .line 660
    monitor-exit p0

    return-void

    .line 662
    :cond_0
    :try_start_1
    iput-boolean v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamKeyframeRequired:Z

    .line 664
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :cond_1
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormatRequired:Z

    const/4 v5, 0x1

    if-nez v0, :cond_2

    move v0, v5

    goto :goto_0

    :cond_2
    move v0, v4

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 666
    const/high16 v0, 0x20000000

    and-int v0, p3, v0

    if-eqz v0, :cond_3

    move v0, v5

    goto :goto_1

    :cond_3
    move v0, v4

    :goto_1
    iput-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->isLastSampleQueued:Z

    .line 667
    iget-wide v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->largestQueuedTimestampUs:J

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    iput-wide v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->largestQueuedTimestampUs:J

    .line 669
    iget v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getRelativeIndex(I)I

    move-result v0

    .line 670
    .local v0, "relativeEndIndex":I
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->timesUs:[J

    aput-wide v2, v6, v0

    .line 671
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->offsets:[J

    aput-wide p4, v6, v0

    .line 672
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sizes:[I

    aput p6, v6, v0

    .line 673
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->flags:[I

    aput p3, v6, v0

    .line 674
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->cryptoDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    aput-object p7, v6, v0

    .line 675
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->formats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    aput-object v7, v6, v0

    .line 676
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sourceIds:[I

    iget v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamSourceId:I

    aput v7, v6, v0

    .line 677
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iput-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamCommittedFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 679
    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    add-int/2addr v6, v5

    iput v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    .line 680
    iget v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    if-ne v5, v6, :cond_4

    .line 682
    iget v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    add-int/lit16 v5, v5, 0x3e8

    .line 683
    .local v5, "newCapacity":I
    new-array v6, v5, [I

    .line 684
    .local v6, "newSourceIds":[I
    new-array v7, v5, [J

    .line 685
    .local v7, "newOffsets":[J
    new-array v8, v5, [J

    .line 686
    .local v8, "newTimesUs":[J
    new-array v9, v5, [I

    .line 687
    .local v9, "newFlags":[I
    new-array v10, v5, [I

    .line 688
    .local v10, "newSizes":[I
    new-array v11, v5, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    .line 689
    .local v11, "newCryptoDatas":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;
    new-array v12, v5, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 690
    .local v12, "newFormats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    iget v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    sub-int/2addr v13, v14

    .line 691
    .local v13, "beforeWrap":I
    iget-object v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->offsets:[J

    iget v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    invoke-static {v14, v15, v7, v4, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 692
    iget-object v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->timesUs:[J

    iget v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    invoke-static {v14, v15, v8, v4, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 693
    iget-object v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->flags:[I

    iget v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    invoke-static {v14, v15, v9, v4, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 694
    iget-object v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sizes:[I

    iget v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    invoke-static {v14, v15, v10, v4, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 695
    iget-object v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->cryptoDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    iget v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    invoke-static {v14, v15, v11, v4, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 696
    iget-object v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->formats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    invoke-static {v14, v15, v12, v4, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 697
    iget-object v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sourceIds:[I

    iget v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    invoke-static {v14, v15, v6, v4, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 698
    iget v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    .line 699
    .local v14, "afterWrap":I
    iget-object v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->offsets:[J

    invoke-static {v15, v4, v7, v13, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 700
    iget-object v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->timesUs:[J

    invoke-static {v15, v4, v8, v13, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 701
    iget-object v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->flags:[I

    invoke-static {v15, v4, v9, v13, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 702
    iget-object v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sizes:[I

    invoke-static {v15, v4, v10, v13, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 703
    iget-object v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->cryptoDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    invoke-static {v15, v4, v11, v13, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 704
    iget-object v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->formats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {v15, v4, v12, v13, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 705
    iget-object v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sourceIds:[I

    invoke-static {v15, v4, v6, v13, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 706
    iput-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->offsets:[J

    .line 707
    iput-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->timesUs:[J

    .line 708
    iput-object v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->flags:[I

    .line 709
    iput-object v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sizes:[I

    .line 710
    iput-object v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->cryptoDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    .line 711
    iput-object v12, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->formats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 712
    iput-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sourceIds:[I

    .line 713
    iput v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    .line 714
    iput v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 716
    .end local v5    # "newCapacity":I
    .end local v6    # "newSourceIds":[I
    .end local v7    # "newOffsets":[J
    .end local v8    # "newTimesUs":[J
    .end local v9    # "newFlags":[I
    .end local v10    # "newSizes":[I
    .end local v11    # "newCryptoDatas":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;
    .end local v12    # "newFormats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v13    # "beforeWrap":I
    .end local v14    # "afterWrap":I
    :cond_4
    monitor-exit p0

    return-void

    .line 657
    .end local v0    # "relativeEndIndex":I
    .end local p1    # "timeUs":J
    .end local p3    # "sampleFlags":I
    .end local p4    # "offset":J
    .end local p6    # "size":I
    .end local p7    # "cryptoData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method private declared-synchronized discardSampleMetadataTo(JZZ)J
    .locals 9
    .param p1, "timeUs"    # J
    .param p3, "toKeyframe"    # Z
    .param p4, "stopAtReadPosition"    # Z

    monitor-enter p0

    .line 621
    :try_start_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    const-wide/16 v1, -0x1

    if-eqz v0, :cond_3

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->timesUs:[J

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    aget-wide v3, v0, v3

    cmp-long v0, p1, v3

    if-gez v0, :cond_0

    move-wide v6, p1

    move v8, p3

    goto :goto_1

    .line 624
    :cond_0
    if-eqz p4, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    if-eq v0, v3, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :cond_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    :goto_0
    move v5, v0

    .line 625
    .local v5, "searchLength":I
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    move-object v3, p0

    move-wide v6, p1

    move v8, p3

    .end local p1    # "timeUs":J
    .end local p3    # "toKeyframe":Z
    .local v6, "timeUs":J
    .local v8, "toKeyframe":Z
    .restart local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-direct/range {v3 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->findSampleBefore(IIJZ)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 626
    .local p1, "discardCount":I
    const/4 p2, -0x1

    if-ne p1, p2, :cond_2

    .line 627
    monitor-exit p0

    return-wide v1

    .line 629
    :cond_2
    :try_start_1
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->discardSamples(I)J

    move-result-wide p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-wide p2

    .line 621
    .end local v5    # "searchLength":I
    .end local v6    # "timeUs":J
    .end local v8    # "toKeyframe":Z
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    .local p1, "timeUs":J
    .restart local p3    # "toKeyframe":Z
    :cond_3
    move-wide v6, p1

    move v8, p3

    .line 622
    .end local p1    # "timeUs":J
    .end local p3    # "toKeyframe":Z
    .restart local v6    # "timeUs":J
    .restart local v8    # "toKeyframe":Z
    :goto_1
    monitor-exit p0

    return-wide v1

    .line 620
    .end local v6    # "timeUs":J
    .end local v8    # "toKeyframe":Z
    .end local p4    # "stopAtReadPosition":Z
    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method private declared-synchronized discardSampleMetadataToEnd()J
    .locals 2

    monitor-enter p0

    .line 640
    :try_start_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 641
    monitor-exit p0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 643
    :cond_0
    :try_start_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->discardSamples(I)J

    move-result-wide v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-wide v0

    .line 639
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method private discardSamples(I)J
    .locals 6
    .param p1, "discardCount"    # I

    .line 862
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->largestDiscardedTimestampUs:J

    .line 863
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getLargestTimestamp(I)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->largestDiscardedTimestampUs:J

    .line 864
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    sub-int/2addr v0, p1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    .line 865
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->absoluteFirstIndex:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->absoluteFirstIndex:I

    .line 866
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    .line 867
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    if-lt v0, v1, :cond_0

    .line 868
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    .line 870
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    sub-int/2addr v0, p1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    .line 871
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    if-gez v0, :cond_1

    .line 872
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    .line 874
    :cond_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    if-nez v0, :cond_3

    .line 875
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    if-nez v0, :cond_2

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    goto :goto_0

    :cond_2
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    :goto_0
    add-int/lit8 v0, v0, -0x1

    .line 876
    .local v0, "relativeLastDiscardIndex":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->offsets:[J

    aget-wide v2, v1, v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sizes:[I

    aget v1, v1, v0

    int-to-long v4, v1

    add-long/2addr v2, v4

    return-wide v2

    .line 878
    .end local v0    # "relativeLastDiscardIndex":I
    :cond_3
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->offsets:[J

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    aget-wide v1, v0, v1

    return-wide v1
.end method

.method private discardUpstreamSampleMetadata(I)J
    .locals 7
    .param p1, "discardFromIndex"    # I

    .line 748
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getWriteIndex()I

    move-result v0

    sub-int/2addr v0, p1

    .line 749
    .local v0, "discardCount":I
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ltz v0, :cond_0

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    sub-int/2addr v3, v4

    if-gt v0, v3, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 750
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    sub-int/2addr v3, v0

    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    .line 751
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->largestDiscardedTimestampUs:J

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    invoke-direct {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getLargestTimestamp(I)J

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->largestQueuedTimestampUs:J

    .line 752
    if-nez v0, :cond_1

    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->isLastSampleQueued:Z

    if-eqz v3, :cond_1

    move v1, v2

    :cond_1
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->isLastSampleQueued:Z

    .line 753
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    if-eqz v1, :cond_2

    .line 754
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    sub-int/2addr v1, v2

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getRelativeIndex(I)I

    move-result v1

    .line 755
    .local v1, "relativeLastWriteIndex":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->offsets:[J

    aget-wide v3, v2, v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sizes:[I

    aget v2, v2, v1

    int-to-long v5, v2

    add-long/2addr v3, v5

    return-wide v3

    .line 757
    .end local v1    # "relativeLastWriteIndex":I
    :cond_2
    const-wide/16 v1, 0x0

    return-wide v1
.end method

.method private findSampleBefore(IIJZ)I
    .locals 6
    .param p1, "relativeStartIndex"    # I
    .param p2, "length"    # I
    .param p3, "timeUs"    # J
    .param p5, "keyframe"    # Z

    .line 840
    const/4 v0, -0x1

    .line 841
    .local v0, "sampleCountToTarget":I
    move v1, p1

    .line 842
    .local v1, "searchIndex":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_3

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->timesUs:[J

    aget-wide v4, v3, v1

    cmp-long v3, v4, p3

    if-gtz v3, :cond_3

    .line 843
    if-eqz p5, :cond_0

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->flags:[I

    aget v3, v3, v1

    and-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_1

    .line 845
    :cond_0
    move v0, v2

    .line 847
    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 848
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    if-ne v1, v3, :cond_2

    .line 849
    const/4 v1, 0x0

    .line 842
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 852
    .end local v2    # "i":I
    :cond_3
    return v0
.end method

.method private getLargestTimestamp(I)J
    .locals 7
    .param p1, "length"    # I

    .line 891
    if-nez p1, :cond_0

    .line 892
    const-wide/high16 v0, -0x8000000000000000L

    return-wide v0

    .line 894
    :cond_0
    const-wide/high16 v0, -0x8000000000000000L

    .line 895
    .local v0, "largestTimestampUs":J
    add-int/lit8 v2, p1, -0x1

    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getRelativeIndex(I)I

    move-result v2

    .line 896
    .local v2, "relativeSampleIndex":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, p1, :cond_3

    .line 897
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->timesUs:[J

    aget-wide v5, v4, v2

    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 898
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->flags:[I

    aget v4, v4, v2

    and-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_1

    .line 899
    goto :goto_1

    .line 901
    :cond_1
    add-int/lit8 v2, v2, -0x1

    .line 902
    const/4 v4, -0x1

    if-ne v2, v4, :cond_2

    .line 903
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    add-int/lit8 v4, v4, -0x1

    move v2, v4

    .line 896
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 906
    .end local v3    # "i":I
    :cond_3
    :goto_1
    return-wide v0
.end method

.method private getRelativeIndex(I)I
    .locals 2
    .param p1, "offset"    # I

    .line 915
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    add-int/2addr v0, p1

    .line 916
    .local v0, "relativeIndex":I
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    if-ge v0, v1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->capacity:I

    sub-int v1, v0, v1

    :goto_0
    return v1
.end method

.method private hasNextSample()Z
    .locals 2

    .line 761
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private mayReadSample(I)Z
    .locals 3
    .param p1, "relativeReadIndex"    # I

    .line 813
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->DUMMY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 817
    return v2

    .line 819
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->currentDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->currentDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 820
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getState()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->flags:[I

    aget v0, v0, p1

    const/high16 v1, 0x40000000    # 2.0f

    and-int/2addr v0, v1

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->currentDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 822
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->playClearSamplesWithoutKeys()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    nop

    .line 819
    :goto_1
    return v2
.end method

.method private onFormatResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;)V
    .locals 7
    .param p1, "newFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p2, "outputFormatHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    .line 772
    iput-object p1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 773
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->downstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 774
    .local v0, "isFirstFormat":Z
    :goto_0
    if-eqz v0, :cond_1

    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->downstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 775
    .local v2, "oldDrmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    :goto_1
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->downstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 776
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    sget-object v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->DUMMY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    if-ne v3, v4, :cond_2

    .line 781
    return-void

    .line 783
    :cond_2
    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 784
    .local v3, "newDrmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    iput-boolean v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->includesDrmSession:Z

    .line 785
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->currentDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    iput-object v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->drmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 786
    if-nez v0, :cond_3

    invoke-static {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 788
    return-void

    .line 792
    :cond_3
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->currentDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 793
    .local v1, "previousSession":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<*>;"
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Looper;

    .line 794
    .local v4, "playbackLooper":Landroid/os/Looper;
    nop

    .line 795
    nop

    .line 797
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    .line 795
    if-eqz v3, :cond_4

    .line 796
    invoke-interface {v5, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->acquireSession(Landroid/os/Looper;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    move-result-object v5

    goto :goto_2

    .line 797
    :cond_4
    iget-object v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 798
    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->getTrackType(Ljava/lang/String;)I

    move-result v6

    .line 797
    invoke-interface {v5, v4, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->acquirePlaceholderSession(Landroid/os/Looper;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    move-result-object v5

    :goto_2
    iput-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->currentDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 799
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->currentDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    iput-object v5, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->drmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 801
    if-eqz v1, :cond_5

    .line 802
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->release()V

    .line 804
    :cond_5
    return-void
.end method

.method private declared-synchronized readSampleMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;ZZJLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;)I
    .locals 8
    .param p1, "formatHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .param p2, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .param p3, "formatRequired"    # Z
    .param p4, "loadingFinished"    # Z
    .param p5, "decodeOnlyUntilUs"    # J
    .param p7, "extrasHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;

    monitor-enter p0

    .line 542
    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->waitingForKeys:Z

    .line 546
    const/4 v0, -0x1

    .line 547
    .local v0, "relativeReadIndex":I
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->hasNextSample()Z

    move-result v1

    move v2, v1

    .local v2, "hasNextSample":Z
    const/4 v3, 0x1

    if-eqz v1, :cond_0

    .line 548
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getRelativeIndex(I)I

    move-result v1

    move v0, v1

    .line 549
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->timesUs:[J

    aget-wide v4, v1, v0

    .line 550
    .local v4, "timeUs":J
    cmp-long v1, v4, p5

    if-gez v1, :cond_0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->formats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    aget-object v1, v1, v0

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 551
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->allSamplesAreSyncSamples(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 552
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    add-int/2addr v1, v3

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    .line 556
    .end local v4    # "timeUs":J
    goto :goto_0

    .line 558
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :cond_0
    const/4 v1, -0x3

    const/4 v4, -0x5

    const/4 v5, -0x4

    if-nez v2, :cond_5

    .line 559
    if-nez p4, :cond_4

    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->isLastSampleQueued:Z

    if-eqz v3, :cond_1

    goto :goto_1

    .line 562
    :cond_1
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-eqz v3, :cond_3

    if-nez p3, :cond_2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->downstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-eq v3, v5, :cond_3

    .line 563
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-direct {p0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->onFormatResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 564
    monitor-exit p0

    return v4

    .line 566
    :cond_3
    monitor-exit p0

    return v1

    .line 560
    :cond_4
    :goto_1
    const/4 v1, 0x4

    :try_start_1
    invoke-virtual {p2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->setFlags(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 561
    monitor-exit p0

    return v5

    .line 570
    :cond_5
    if-nez p3, :cond_a

    :try_start_2
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->formats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    aget-object v6, v6, v0

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->downstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-eq v6, v7, :cond_6

    goto :goto_2

    .line 575
    :cond_6
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->mayReadSample(I)Z

    move-result v4

    if-nez v4, :cond_7

    .line 576
    iput-boolean v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->waitingForKeys:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 577
    monitor-exit p0

    return v1

    .line 580
    :cond_7
    :try_start_3
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->flags:[I

    aget v1, v1, v0

    invoke-virtual {p2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->setFlags(I)V

    .line 581
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->timesUs:[J

    aget-wide v6, v1, v0

    iput-wide v6, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->timeUs:J

    .line 582
    iget-wide v6, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->timeUs:J

    cmp-long v1, v6, p5

    if-gez v1, :cond_8

    .line 583
    const/high16 v1, -0x80000000

    invoke-virtual {p2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->addFlag(I)V

    .line 585
    :cond_8
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isFlagsOnly()Z

    move-result v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v1, :cond_9

    .line 586
    monitor-exit p0

    return v5

    .line 588
    :cond_9
    :try_start_4
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sizes:[I

    aget v1, v1, v0

    iput v1, p7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->size:I

    .line 589
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->offsets:[J

    aget-wide v6, v1, v0

    iput-wide v6, p7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->offset:J

    .line 590
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->cryptoDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    aget-object v1, v1, v0

    iput-object v1, p7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->cryptoData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    .line 592
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    add-int/2addr v1, v3

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 593
    monitor-exit p0

    return v5

    .line 571
    :cond_a
    :goto_2
    :try_start_5
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->formats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    aget-object v1, v1, v0

    invoke-direct {p0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->onFormatResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 572
    monitor-exit p0

    return v4

    .line 541
    .end local v0    # "relativeReadIndex":I
    .end local v2    # "hasNextSample":Z
    .end local p1    # "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .end local p2    # "buffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .end local p3    # "formatRequired":Z
    .end local p4    # "loadingFinished":Z
    .end local p5    # "decodeOnlyUntilUs":J
    .end local p7    # "extrasHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;
    :catchall_0
    move-exception p1

    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw p1
.end method

.method private releaseDrmSessionReferences()V
    .locals 1

    .line 647
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->currentDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    if-eqz v0, :cond_0

    .line 648
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->currentDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->release()V

    .line 649
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->currentDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 652
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->downstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 654
    :cond_0
    return-void
.end method

.method private declared-synchronized rewind()V
    .locals 1

    monitor-enter p0

    .line 530
    const/4 v0, 0x0

    :try_start_0
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    .line 531
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sampleDataQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->rewind()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 532
    monitor-exit p0

    return-void

    .line 529
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private declared-synchronized setUpstreamFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z
    .locals 3
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    monitor-enter p0

    .line 597
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 598
    :try_start_0
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormatRequired:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 599
    monitor-exit p0

    return v1

    .line 601
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :cond_0
    :try_start_1
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormatRequired:Z

    .line 602
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_1

    .line 606
    monitor-exit p0

    return v1

    .line 607
    :cond_1
    :try_start_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamCommittedFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 611
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamCommittedFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 612
    monitor-exit p0

    return v0

    .line 614
    :cond_2
    :try_start_3
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 615
    monitor-exit p0

    return v0

    .line 596
    .end local p1    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :catchall_0
    move-exception p1

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method


# virtual methods
.method public final declared-synchronized advanceTo(J)I
    .locals 8
    .param p1, "timeUs"    # J

    monitor-enter p0

    .line 382
    :try_start_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getRelativeIndex(I)I

    move-result v0

    move v2, v0

    .line 383
    .local v2, "relativeReadIndex":I
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->hasNextSample()Z

    move-result v0

    const/4 v7, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->timesUs:[J

    aget-wide v3, v0, v2

    cmp-long v0, p1, v3

    if-gez v0, :cond_0

    move-wide v4, p1

    goto :goto_0

    .line 386
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    sub-int v3, v0, v1

    .line 387
    const/4 v6, 0x1

    move-object v1, p0

    move-wide v4, p1

    .end local p1    # "timeUs":J
    .local v4, "timeUs":J
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->findSampleBefore(IIJZ)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 388
    .local p1, "offset":I
    const/4 p2, -0x1

    if-ne p1, p2, :cond_1

    .line 389
    monitor-exit p0

    return v7

    .line 391
    :cond_1
    :try_start_1
    iget p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    add-int/2addr p2, p1

    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 392
    monitor-exit p0

    return p1

    .line 383
    .end local v4    # "timeUs":J
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    .local p1, "timeUs":J
    :cond_2
    move-wide v4, p1

    .line 384
    .end local p1    # "timeUs":J
    .restart local v4    # "timeUs":J
    :goto_0
    monitor-exit p0

    return v7

    .line 381
    .end local v2    # "relativeReadIndex":I
    .end local v4    # "timeUs":J
    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public final declared-synchronized advanceToEnd()I
    .locals 2

    monitor-enter p0

    .line 401
    :try_start_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    sub-int/2addr v0, v1

    .line 402
    .local v0, "skipCount":I
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 403
    monitor-exit p0

    return v0

    .line 400
    .end local v0    # "skipCount":I
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized discardSampleMetadataToRead()J
    .locals 2

    monitor-enter p0

    .line 633
    :try_start_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 634
    monitor-exit p0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 636
    :cond_0
    :try_start_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->discardSamples(I)J

    move-result-wide v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-wide v0

    .line 632
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public final discardTo(JZZ)V
    .locals 3
    .param p1, "timeUs"    # J
    .param p3, "toKeyframe"    # Z
    .param p4, "stopAtReadPosition"    # Z

    .line 417
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sampleDataQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;

    .line 418
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->discardSampleMetadataTo(JZZ)J

    move-result-wide v1

    .line 417
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->discardDownstreamTo(J)V

    .line 419
    return-void
.end method

.method public final discardToEnd()V
    .locals 3

    .line 428
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sampleDataQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->discardSampleMetadataToEnd()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->discardDownstreamTo(J)V

    .line 429
    return-void
.end method

.method public final discardToRead()V
    .locals 3

    .line 423
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sampleDataQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->discardSampleMetadataToRead()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->discardDownstreamTo(J)V

    .line 424
    return-void
.end method

.method public final discardUpstreamSamples(I)V
    .locals 3
    .param p1, "discardFromIndex"    # I

    .line 182
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sampleDataQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;

    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->discardUpstreamSampleMetadata(I)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->discardUpstreamSampleBytes(J)V

    .line 183
    return-void
.end method

.method public final format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 3
    .param p1, "unadjustedUpstreamFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 459
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getAdjustedUpstreamFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    .line 460
    .local v0, "adjustedUpstreamFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->pendingUpstreamFormatAdjustment:Z

    .line 461
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->unadjustedUpstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 462
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->setUpstreamFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v1

    .line 463
    .local v1, "upstreamFormatChanged":Z
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormatChangeListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$UpstreamFormatChangedListener;

    if-eqz v2, :cond_0

    if-eqz v1, :cond_0

    .line 464
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormatChangeListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$UpstreamFormatChangedListener;

    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$UpstreamFormatChangedListener;->onUpstreamFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 466
    :cond_0
    return-void
.end method

.method protected getAdjustedUpstreamFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 4
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 520
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sampleOffsetUs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 521
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sampleOffsetUs:J

    add-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->copyWithSubsampleOffsetUs(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object p1

    .line 523
    :cond_0
    return-object p1
.end method

.method public final getFirstIndex()I
    .locals 1

    .line 209
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->absoluteFirstIndex:I

    return v0
.end method

.method public final declared-synchronized getFirstTimestampUs()J
    .locals 3

    monitor-enter p0

    .line 262
    :try_start_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    if-nez v0, :cond_0

    const-wide/high16 v0, -0x8000000000000000L

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->timesUs:[J

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    aget-wide v1, v0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-wide v0, v1

    :goto_0
    monitor-exit p0

    return-wide v0

    .line 262
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final declared-synchronized getLargestQueuedTimestampUs()J
    .locals 2

    monitor-enter p0

    .line 244
    :try_start_0
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->largestQueuedTimestampUs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    .line 244
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final getReadIndex()I
    .locals 2

    .line 214
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->absoluteFirstIndex:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final declared-synchronized getUpstreamFormat()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 1

    monitor-enter p0

    .line 230
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormatRequired:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-object v0

    .line 230
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final getWriteIndex()I
    .locals 2

    .line 172
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->absoluteFirstIndex:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    add-int/2addr v0, v1

    return v0
.end method

.method protected final invalidateUpstreamFormatAdjustment()V
    .locals 1

    .line 505
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->pendingUpstreamFormatAdjustment:Z

    .line 506
    return-void
.end method

.method public final declared-synchronized isLastSampleQueued()Z
    .locals 1

    monitor-enter p0

    .line 257
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->isLastSampleQueued:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 257
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized isReady(Z)Z
    .locals 4
    .param p1, "loadingFinished"    # Z

    monitor-enter p0

    .line 279
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->hasNextSample()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_2

    .line 280
    if-nez p1, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->isLastSampleQueued:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->downstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eq v0, v2, :cond_0

    goto :goto_0

    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    monitor-exit p0

    return v1

    .line 284
    :cond_2
    :try_start_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getRelativeIndex(I)I

    move-result v0

    .line 285
    .local v0, "relativeReadIndex":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->formats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    aget-object v2, v2, v0

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->downstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eq v2, v3, :cond_3

    .line 287
    monitor-exit p0

    return v1

    .line 289
    :cond_3
    :try_start_2
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->mayReadSample(I)Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return v1

    .line 278
    .end local v0    # "relativeReadIndex":I
    .end local p1    # "loadingFinished":Z
    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public maybeThrowError()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 202
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->currentDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->currentDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getState()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 203
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->currentDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getError()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;

    throw v0

    .line 205
    :cond_1
    :goto_0
    return-void
.end method

.method public final declared-synchronized peekSourceId()I
    .locals 2

    monitor-enter p0

    .line 224
    :try_start_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getRelativeIndex(I)I

    move-result v0

    .line 225
    .local v0, "relativeReadIndex":I
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->hasNextSample()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sourceIds:[I

    aget v1, v1, v0

    goto :goto_0

    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :cond_0
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamSourceId:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return v1

    .line 223
    .end local v0    # "relativeReadIndex":I
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public preRelease()V
    .locals 0

    .line 190
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->discardToEnd()V

    .line 191
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->releaseDrmSessionReferences()V

    .line 192
    return-void
.end method

.method public read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;ZZJ)I
    .locals 8
    .param p1, "formatHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .param p2, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .param p3, "formatRequired"    # Z
    .param p4, "loadingFinished"    # Z
    .param p5, "decodeOnlyUntilUs"    # J

    .line 326
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->extrasHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;

    .line 327
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-wide v5, p5

    .end local p1    # "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .end local p2    # "buffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .end local p3    # "formatRequired":Z
    .end local p4    # "loadingFinished":Z
    .end local p5    # "decodeOnlyUntilUs":J
    .local v1, "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .local v2, "buffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .local v3, "formatRequired":Z
    .local v4, "loadingFinished":Z
    .local v5, "decodeOnlyUntilUs":J
    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readSampleMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;ZZJLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;)I

    move-result p1

    .line 329
    .local p1, "result":I
    const/4 p2, -0x4

    if-ne p1, p2, :cond_0

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result p2

    if-nez p2, :cond_0

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isFlagsOnly()Z

    move-result p2

    if-nez p2, :cond_0

    .line 330
    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sampleDataQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;

    iget-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->extrasHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;

    invoke-virtual {p2, v2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readToBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;)V

    .line 332
    :cond_0
    return p1
.end method

.method public release()V
    .locals 1

    .line 120
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->reset(Z)V

    .line 121
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->releaseDrmSessionReferences()V

    .line 122
    return-void
.end method

.method public final reset()V
    .locals 1

    .line 126
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->reset(Z)V

    .line 127
    return-void
.end method

.method public reset(Z)V
    .locals 4
    .param p1, "resetUpstreamFormat"    # Z

    .line 139
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sampleDataQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->reset()V

    .line 140
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    .line 141
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->absoluteFirstIndex:I

    .line 142
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->relativeFirstIndex:I

    .line 143
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    .line 144
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamKeyframeRequired:Z

    .line 145
    const-wide/high16 v2, -0x8000000000000000L

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->largestDiscardedTimestampUs:J

    .line 146
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->largestQueuedTimestampUs:J

    .line 147
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->isLastSampleQueued:Z

    .line 148
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamCommittedFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 149
    if-eqz p1, :cond_0

    .line 150
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->unadjustedUpstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 151
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 152
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormatRequired:Z

    .line 154
    :cond_0
    return-void
.end method

.method public final sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;IZ)I
    .locals 1
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "length"    # I
    .param p3, "allowEndOfInput"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 471
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sampleDataQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;IZ)I

    move-result v0

    return v0
.end method

.method public final sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V
    .locals 1
    .param p1, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "length"    # I

    .line 476
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sampleDataQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 477
    return-void
.end method

.method public final sampleMetadata(JIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V
    .locals 10
    .param p1, "timeUs"    # J
    .param p3, "flags"    # I
    .param p4, "size"    # I
    .param p5, "offset"    # I
    .param p6, "cryptoData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    .line 486
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->pendingUpstreamFormatAdjustment:Z

    if-eqz v0, :cond_0

    .line 487
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->unadjustedUpstreamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 489
    :cond_0
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sampleOffsetUs:J

    add-long v3, p1, v0

    .line 490
    .end local p1    # "timeUs":J
    .local v3, "timeUs":J
    iget-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->pendingSplice:Z

    if-eqz p1, :cond_3

    .line 491
    and-int/lit8 p1, p3, 0x1

    if-eqz p1, :cond_2

    invoke-direct {p0, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->attemptSplice(J)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 494
    :cond_1
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->pendingSplice:Z

    goto :goto_1

    .line 492
    :cond_2
    :goto_0
    return-void

    .line 496
    :cond_3
    :goto_1
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sampleDataQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->getTotalBytesWritten()J

    move-result-wide p1

    int-to-long v0, p4

    sub-long/2addr p1, v0

    int-to-long v1, p5

    sub-long v6, p1, v1

    .line 497
    .local v6, "absoluteOffset":J
    move-object v2, p0

    move v5, p3

    move v8, p4

    move-object/from16 v9, p6

    invoke-direct/range {v2 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->commitSample(JIJILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V

    .line 498
    return-void
.end method

.method public final declared-synchronized seekTo(I)Z
    .locals 2
    .param p1, "sampleIndex"    # I

    monitor-enter p0

    .line 342
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->rewind()V

    .line 343
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->absoluteFirstIndex:I

    if-lt p1, v0, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->absoluteFirstIndex:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    add-int/2addr v0, v1

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 346
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->absoluteFirstIndex:I

    sub-int v0, p1, v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 347
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 344
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :cond_1
    :goto_0
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 341
    .end local p1    # "sampleIndex":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized seekTo(JZ)Z
    .locals 8
    .param p1, "timeUs"    # J
    .param p3, "allowTimeBeyondBuffer"    # Z

    monitor-enter p0

    .line 359
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->rewind()V

    .line 360
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getRelativeIndex(I)I

    move-result v0

    move v2, v0

    .line 361
    .local v2, "relativeReadIndex":I
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->hasNextSample()Z

    move-result v0

    const/4 v7, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->timesUs:[J

    aget-wide v3, v0, v2

    cmp-long v0, p1, v3

    if-ltz v0, :cond_2

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->largestQueuedTimestampUs:J

    cmp-long v0, p1, v0

    if-lez v0, :cond_0

    if-nez p3, :cond_0

    move-wide v4, p1

    goto :goto_0

    .line 366
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->length:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    sub-int v3, v0, v1

    .line 367
    const/4 v6, 0x1

    move-object v1, p0

    move-wide v4, p1

    .end local p1    # "timeUs":J
    .local v4, "timeUs":J
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->findSampleBefore(IIJZ)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 368
    .local p1, "offset":I
    const/4 p2, -0x1

    if-ne p1, p2, :cond_1

    .line 369
    monitor-exit p0

    return v7

    .line 371
    :cond_1
    :try_start_1
    iget p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I

    add-int/2addr p2, p1

    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->readPosition:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 372
    monitor-exit p0

    const/4 p2, 0x1

    return p2

    .line 361
    .end local v4    # "timeUs":J
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    .local p1, "timeUs":J
    :cond_2
    move-wide v4, p1

    .line 364
    .end local p1    # "timeUs":J
    .restart local v4    # "timeUs":J
    :goto_0
    monitor-exit p0

    return v7

    .line 358
    .end local v2    # "relativeReadIndex":I
    .end local v4    # "timeUs":J
    .end local p3    # "allowTimeBeyondBuffer":Z
    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public final setSampleOffsetUs(J)V
    .locals 2
    .param p1, "sampleOffsetUs"    # J

    .line 440
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sampleOffsetUs:J

    cmp-long v0, v0, p1

    if-eqz v0, :cond_0

    .line 441
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sampleOffsetUs:J

    .line 442
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->invalidateUpstreamFormatAdjustment()V

    .line 444
    :cond_0
    return-void
.end method

.method public final setUpstreamFormatChangeListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$UpstreamFormatChangedListener;)V
    .locals 0
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$UpstreamFormatChangedListener;

    .line 452
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamFormatChangeListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$UpstreamFormatChangedListener;

    .line 453
    return-void
.end method

.method public final sourceId(I)V
    .locals 0
    .param p1, "sourceId"    # I

    .line 162
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->upstreamSourceId:I

    .line 163
    return-void
.end method

.method public final splice()V
    .locals 1

    .line 167
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->pendingSplice:Z

    .line 168
    return-void
.end method
