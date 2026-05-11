.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;
.source "InitializationChunk.java"


# static fields
.field private static final DUMMY_POSITION_HOLDER:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;


# instance fields
.field private final extractorWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;

.field private volatile loadCanceled:Z

.field private nextLoadPosition:J

.field private trackOutputProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->DUMMY_POSITION_HOLDER:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;)V
    .locals 11
    .param p1, "dataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p2, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .param p3, "trackFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p4, "trackSelectionReason"    # I
    .param p5, "trackSelectionData"    # Ljava/lang/Object;
    .param p6, "extractorWrapper"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;

    .line 61
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v3, 0x2

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move v5, p4

    move-object/from16 v6, p5

    invoke-direct/range {v0 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    .line 63
    move-object/from16 v1, p6

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->extractorWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;

    .line 64
    return-void
.end method


# virtual methods
.method public cancelLoad()V
    .locals 1

    .line 81
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->loadCanceled:Z

    .line 82
    return-void
.end method

.method public init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;)V
    .locals 0
    .param p1, "trackOutputProvider"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;

    .line 74
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->trackOutputProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;

    .line 75
    return-void
.end method

.method public load()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 87
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->nextLoadPosition:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 88
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->extractorWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->trackOutputProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;JJ)V

    .line 93
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->nextLoadPosition:J

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->subrange(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    move-result-object v0

    move-object v1, v0

    .line 94
    .local v1, "loadDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorInput;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    iget-wide v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    .line 96
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->open(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)J

    move-result-wide v6

    invoke-direct/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorInput;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 99
    .local v2, "input":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->extractorWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    .line 100
    .local v0, "extractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    const/4 v3, 0x0

    .line 101
    .local v3, "result":I
    :goto_0
    if-nez v3, :cond_1

    iget-boolean v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->loadCanceled:Z

    if-nez v4, :cond_1

    .line 102
    sget-object v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->DUMMY_POSITION_HOLDER:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;

    invoke-interface {v0, v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;->read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result v4

    move v3, v4

    goto :goto_0

    .line 104
    :cond_1
    const/4 v4, 0x1

    if-eq v3, v4, :cond_2

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 106
    .end local v0    # "extractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    .end local v3    # "result":I
    :try_start_2
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v3

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-wide v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    sub-long/2addr v3, v5

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->nextLoadPosition:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 107
    nop

    .line 109
    .end local v1    # "loadDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .end local v2    # "input":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 110
    nop

    .line 111
    return-void

    .line 106
    .restart local v1    # "loadDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .restart local v2    # "input":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    :catchall_0
    move-exception v0

    :try_start_3
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v3

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-wide v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    sub-long/2addr v3, v5

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->nextLoadPosition:J

    .line 107
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 109
    .end local v1    # "loadDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .end local v2    # "input":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    :catchall_1
    move-exception v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 110
    throw v0
.end method
