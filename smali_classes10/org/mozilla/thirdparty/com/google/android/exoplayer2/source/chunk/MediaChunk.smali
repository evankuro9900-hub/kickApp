.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;
.source "MediaChunk.java"


# instance fields
.field public final chunkIndex:J


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJ)V
    .locals 11
    .param p1, "dataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p2, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .param p3, "trackFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p4, "trackSelectionReason"    # I
    .param p5, "trackSelectionData"    # Ljava/lang/Object;
    .param p6, "startTimeUs"    # J
    .param p8, "endTimeUs"    # J
    .param p10, "chunkIndex"    # J

    .line 52
    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move v5, p4

    move-object/from16 v6, p5

    move-wide/from16 v7, p6

    move-wide/from16 v9, p8

    invoke-direct/range {v0 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    .line 54
    invoke-static {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    move-wide/from16 v1, p10

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;->chunkIndex:J

    .line 56
    return-void
.end method


# virtual methods
.method public getNextChunkIndex()J
    .locals 4

    .line 60
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;->chunkIndex:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunk;->chunkIndex:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    :cond_0
    return-wide v2
.end method

.method public abstract isLoadCompleted()Z
.end method
