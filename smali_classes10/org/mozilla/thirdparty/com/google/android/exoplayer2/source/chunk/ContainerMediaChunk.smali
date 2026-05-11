.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;
.source "ContainerMediaChunk.java"


# static fields
.field private static final DUMMY_POSITION_HOLDER:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;


# instance fields
.field private final chunkCount:I

.field private final extractorWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;

.field private volatile loadCanceled:Z

.field private loadCompleted:Z

.field private nextLoadPosition:J

.field private final sampleOffsetUs:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->DUMMY_POSITION_HOLDER:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJIJLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;)V
    .locals 4
    .param p1, "dataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p2, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .param p3, "trackFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p4, "trackSelectionReason"    # I
    .param p5, "trackSelectionData"    # Ljava/lang/Object;
    .param p6, "startTimeUs"    # J
    .param p8, "endTimeUs"    # J
    .param p10, "clippedStartTimeUs"    # J
    .param p12, "clippedEndTimeUs"    # J
    .param p14, "chunkIndex"    # J
    .param p16, "chunkCount"    # I
    .param p17, "sampleOffsetUs"    # J
    .param p19, "extractorWrapper"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;

    .line 79
    invoke-direct/range {p0 .. p15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJ)V

    .line 90
    move/from16 v0, p16

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->chunkCount:I

    .line 91
    move-wide/from16 v1, p17

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->sampleOffsetUs:J

    .line 92
    move-object/from16 v3, p19

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->extractorWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;

    .line 93
    return-void
.end method


# virtual methods
.method public final cancelLoad()V
    .locals 1

    .line 109
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->loadCanceled:Z

    .line 110
    return-void
.end method

.method public getNextChunkIndex()J
    .locals 4

    .line 97
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->chunkIndex:J

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->chunkCount:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method protected getTrackOutputProvider(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunkOutput;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;
    .locals 0
    .param p1, "baseMediaChunkOutput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunkOutput;

    .line 155
    return-object p1
.end method

.method public isLoadCompleted()Z
    .locals 1

    .line 102
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->loadCompleted:Z

    return v0
.end method

.method public final load()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 115
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->nextLoadPosition:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_2

    .line 117
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->getOutput()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunkOutput;

    move-result-object v0

    .line 118
    .local v0, "output":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunkOutput;
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->sampleOffsetUs:J

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunkOutput;->setSampleOffsetUs(J)V

    .line 119
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->extractorWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;

    .line 120
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->getTrackOutputProvider(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunkOutput;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;

    move-result-object v4

    .line 121
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->clippedStartTimeUs:J

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v1, v5

    if-nez v1, :cond_0

    move-wide v1, v5

    goto :goto_0

    :cond_0
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->clippedStartTimeUs:J

    iget-wide v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->sampleOffsetUs:J

    sub-long/2addr v1, v7

    .line 122
    :goto_0
    iget-wide v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->clippedEndTimeUs:J

    cmp-long v7, v7, v5

    if-nez v7, :cond_1

    goto :goto_1

    :cond_1
    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->clippedEndTimeUs:J

    iget-wide v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->sampleOffsetUs:J

    sub-long/2addr v5, v7

    :goto_1
    move-wide v7, v5

    .line 119
    move-wide v5, v1

    invoke-virtual/range {v3 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;JJ)V

    .line 126
    .end local v0    # "output":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunkOutput;
    :cond_2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->nextLoadPosition:J

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->subrange(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    move-result-object v0

    move-object v1, v0

    .line 127
    .local v1, "loadDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorInput;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    iget-wide v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    .line 129
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->open(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)J

    move-result-wide v6

    invoke-direct/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorInput;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 132
    .local v2, "input":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->extractorWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    .line 133
    .local v0, "extractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    const/4 v3, 0x0

    .line 134
    .local v3, "result":I
    :goto_2
    if-nez v3, :cond_3

    iget-boolean v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->loadCanceled:Z

    if-nez v4, :cond_3

    .line 135
    sget-object v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->DUMMY_POSITION_HOLDER:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;

    invoke-interface {v0, v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;->read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result v4

    move v3, v4

    goto :goto_2

    .line 137
    :cond_3
    const/4 v4, 0x1

    if-eq v3, v4, :cond_4

    move v5, v4

    goto :goto_3

    :cond_4
    const/4 v5, 0x0

    :goto_3
    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 139
    .end local v0    # "extractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    .end local v3    # "result":I
    :try_start_2
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v5

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-wide v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    sub-long/2addr v5, v7

    iput-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->nextLoadPosition:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 140
    nop

    .line 142
    .end local v1    # "loadDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .end local v2    # "input":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 143
    nop

    .line 144
    iput-boolean v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->loadCompleted:Z

    .line 145
    return-void

    .line 139
    .restart local v1    # "loadDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .restart local v2    # "input":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    :catchall_0
    move-exception v0

    :try_start_3
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v3

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-wide v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    sub-long/2addr v3, v5

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->nextLoadPosition:J

    .line 140
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 142
    .end local v1    # "loadDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .end local v2    # "input":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    :catchall_1
    move-exception v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ContainerMediaChunk;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 143
    throw v0
.end method
