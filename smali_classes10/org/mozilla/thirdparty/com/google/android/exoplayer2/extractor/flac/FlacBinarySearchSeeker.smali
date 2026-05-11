.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;
.source "FlacBinarySearchSeeker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;IJJ)V
    .locals 17
    .param p1, "flacStreamMetadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;
    .param p2, "frameStartMarker"    # I
    .param p3, "firstFramePosition"    # J
    .param p5, "inputLength"    # J

    .line 49
    move-object/from16 v0, p1

    .line 50
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;)V

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;

    const/4 v1, 0x0

    move/from16 v4, p2

    invoke-direct {v3, v0, v4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$FlacTimestampSeeker;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker$1;)V

    .line 52
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->getDurationUs()J

    move-result-wide v4

    iget-wide v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->totalSamples:J

    .line 57
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->getApproxBytesPerFrame()J

    move-result-wide v14

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->minFrameSize:I

    .line 58
    const/4 v6, 0x6

    invoke-static {v6, v1}, Ljava/lang/Math;->max(II)I

    move-result v16

    .line 49
    const-wide/16 v6, 0x0

    move-object/from16 v1, p0

    move-wide/from16 v10, p3

    move-wide/from16 v12, p5

    invoke-direct/range {v1 .. v16}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekTimestampConverter;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;JJJJJJI)V

    .line 60
    return-void
.end method
