.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$InitializationTrackSelection;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/BaseTrackSelection;
.source "HlsChunkSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "InitializationTrackSelection"
.end annotation


# instance fields
.field private selectedIndex:I


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[I)V
    .locals 1
    .param p1, "group"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .param p2, "tracks"    # [I

    .line 551
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/BaseTrackSelection;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[I)V

    .line 552
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$InitializationTrackSelection;->indexOf(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$InitializationTrackSelection;->selectedIndex:I

    .line 553
    return-void
.end method


# virtual methods
.method public getSelectedIndex()I
    .locals 1

    .line 579
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$InitializationTrackSelection;->selectedIndex:I

    return v0
.end method

.method public getSelectionData()Ljava/lang/Object;
    .locals 1

    .line 590
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSelectionReason()I
    .locals 1

    .line 584
    const/4 v0, 0x0

    return v0
.end method

.method public updateSelectedTrack(JJJLjava/util/List;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;)V
    .locals 4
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

    .line 562
    .local p7, "queue":Ljava/util/List;, "Ljava/util/List<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;>;"
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 563
    .local v0, "nowMs":J
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$InitializationTrackSelection;->selectedIndex:I

    invoke-virtual {p0, v2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$InitializationTrackSelection;->isBlacklisted(IJ)Z

    move-result v2

    if-nez v2, :cond_0

    .line 564
    return-void

    .line 567
    :cond_0
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$InitializationTrackSelection;->length:I

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_0
    if-ltz v2, :cond_2

    .line 568
    invoke-virtual {p0, v2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$InitializationTrackSelection;->isBlacklisted(IJ)Z

    move-result v3

    if-nez v3, :cond_1

    .line 569
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$InitializationTrackSelection;->selectedIndex:I

    .line 570
    return-void

    .line 567
    :cond_1
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 574
    .end local v2    # "i":I
    :cond_2
    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2}, Ljava/lang/IllegalStateException;-><init>()V

    throw v2
.end method
