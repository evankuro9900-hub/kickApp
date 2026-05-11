.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/BaseTrackSelection;
.source "FixedTrackSelection.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection$Factory;
    }
.end annotation


# instance fields
.field private final data:Ljava/lang/Object;

.field private final reason:I


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;I)V
    .locals 2
    .param p1, "group"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .param p2, "track"    # I

    .line 76
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;IILjava/lang/Object;)V

    .line 77
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;IILjava/lang/Object;)V
    .locals 1
    .param p1, "group"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .param p2, "track"    # I
    .param p3, "reason"    # I
    .param p4, "data"    # Ljava/lang/Object;

    .line 86
    filled-new-array {p2}, [I

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/BaseTrackSelection;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[I)V

    .line 87
    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection;->reason:I

    .line 88
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection;->data:Ljava/lang/Object;

    .line 89
    return-void
.end method


# virtual methods
.method public getSelectedIndex()I
    .locals 1

    .line 103
    const/4 v0, 0x0

    return v0
.end method

.method public getSelectionData()Ljava/lang/Object;
    .locals 1

    .line 114
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection;->data:Ljava/lang/Object;

    return-object v0
.end method

.method public getSelectionReason()I
    .locals 1

    .line 108
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection;->reason:I

    return v0
.end method

.method public updateSelectedTrack(JJJLjava/util/List;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;)V
    .locals 0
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

    .line 99
    .local p7, "queue":Ljava/util/List;, "Ljava/util/List<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;>;"
    return-void
.end method
