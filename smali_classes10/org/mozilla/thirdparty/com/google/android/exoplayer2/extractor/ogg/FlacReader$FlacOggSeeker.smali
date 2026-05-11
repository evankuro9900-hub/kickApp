.class Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;
.super Ljava/lang/Object;
.source "FlacReader.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FlacOggSeeker"
.end annotation


# instance fields
.field private firstFrameOffset:J

.field private pendingSeekGranule:J

.field final synthetic this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;)V
    .locals 2

    .line 108
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 109
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;->firstFrameOffset:J

    .line 110
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;->pendingSeekGranule:J

    .line 111
    return-void
.end method


# virtual methods
.method public createSeekMap()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;
    .locals 4

    .line 137
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;->firstFrameOffset:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 138
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacSeekTableSeekMap;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    move-result-object v1

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;->firstFrameOffset:J

    invoke-direct {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacSeekTableSeekMap;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;J)V

    return-object v0
.end method

.method public read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)J
    .locals 7
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 119
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;->pendingSeekGranule:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const-wide/16 v1, -0x1

    if-ltz v0, :cond_0

    .line 120
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;->pendingSeekGranule:J

    const-wide/16 v5, 0x2

    add-long/2addr v3, v5

    neg-long v3, v3

    .line 121
    .local v3, "result":J
    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;->pendingSeekGranule:J

    .line 122
    return-wide v3

    .line 124
    .end local v3    # "result":J
    :cond_0
    return-wide v1
.end method

.method public setFirstFrameOffset(J)V
    .locals 0
    .param p1, "firstFrameOffset"    # J

    .line 114
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;->firstFrameOffset:J

    .line 115
    return-void
.end method

.method public startSeek(J)V
    .locals 4
    .param p1, "targetGranule"    # J

    .line 129
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    move-result-object v0

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->seekTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    move-result-object v0

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->seekTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;->pointSampleNumbers:[J

    .line 131
    .local v0, "seekPointGranules":[J
    const/4 v1, 0x1

    invoke-static {v0, p1, p2, v1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->binarySearchFloor([JJZZ)I

    move-result v1

    .line 132
    .local v1, "index":I
    aget-wide v2, v0, v1

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;->pendingSeekGranule:J

    .line 133
    return-void
.end method
