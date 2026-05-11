.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;
.source "SingleSampleMediaChunk.java"


# instance fields
.field private loadCompleted:Z

.field private nextLoadPosition:J

.field private final sampleFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private final trackType:I


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 16
    .param p1, "dataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p2, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .param p3, "trackFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p4, "trackSelectionReason"    # I
    .param p5, "trackSelectionData"    # Ljava/lang/Object;
    .param p6, "startTimeUs"    # J
    .param p8, "endTimeUs"    # J
    .param p10, "chunkIndex"    # J
    .param p12, "trackType"    # I
    .param p13, "sampleFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 63
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-wide/from16 v6, p6

    move-wide/from16 v8, p8

    move-wide/from16 v14, p10

    invoke-direct/range {v0 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJ)V

    .line 74
    move/from16 v1, p12

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;->trackType:I

    .line 75
    move-object/from16 v2, p13

    iput-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;->sampleFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 76
    return-void
.end method


# virtual methods
.method public cancelLoad()V
    .locals 0

    .line 89
    return-void
.end method

.method public isLoadCompleted()Z
    .locals 1

    .line 81
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;->loadCompleted:Z

    return v0
.end method

.method public load()V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 94
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;->getOutput()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunkOutput;

    move-result-object v1

    .line 95
    .local v1, "output":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunkOutput;
    const-wide/16 v2, 0x0

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunkOutput;->setSampleOffsetUs(J)V

    .line 96
    const/4 v0, 0x0

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;->trackType:I

    invoke-virtual {v1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunkOutput;->track(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move-result-object v3

    .line 97
    .local v3, "trackOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;->sampleFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-interface {v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 100
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;->nextLoadPosition:J

    invoke-virtual {v0, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->subrange(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    move-result-object v0

    .line 101
    .local v0, "loadDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    invoke-virtual {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->open(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)J

    move-result-wide v4

    .line 102
    .local v4, "length":J
    const-wide/16 v6, -0x1

    cmp-long v2, v4, v6

    if-eqz v2, :cond_0

    .line 103
    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;->nextLoadPosition:J

    add-long/2addr v4, v6

    move-wide v8, v4

    goto :goto_0

    .line 102
    :cond_0
    move-wide v8, v4

    .line 105
    .end local v4    # "length":J
    .local v8, "length":J
    :goto_0
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorInput;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;->nextLoadPosition:J

    invoke-direct/range {v4 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorInput;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-wide v10, v8

    .end local v8    # "length":J
    .local v10, "length":J
    move-object v2, v4

    .line 108
    .local v2, "extractorInput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    const/4 v4, 0x0

    move v12, v4

    .line 109
    .local v12, "result":I
    :goto_1
    nop

    .line 113
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;->nextLoadPosition:J

    .line 109
    const/4 v13, 0x1

    const/4 v6, -0x1

    if-eq v12, v6, :cond_1

    .line 110
    int-to-long v6, v12

    add-long/2addr v4, v6

    :try_start_1
    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;->nextLoadPosition:J

    .line 111
    const v4, 0x7fffffff

    invoke-interface {v3, v2, v4, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;IZ)I

    move-result v4

    move v12, v4

    goto :goto_1

    .line 113
    :cond_1
    long-to-int v7, v4

    .line 114
    .local v7, "sampleSize":I
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;->startTimeUs:J

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x1

    invoke-interface/range {v3 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleMetadata(JIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 116
    .end local v0    # "loadDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .end local v2    # "extractorInput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .end local v7    # "sampleSize":I
    .end local v10    # "length":J
    .end local v12    # "result":I
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 117
    nop

    .line 118
    iput-boolean v13, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;->loadCompleted:Z

    .line 119
    return-void

    .line 116
    :catchall_0
    move-exception v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/SingleSampleMediaChunk;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 117
    throw v0
.end method
