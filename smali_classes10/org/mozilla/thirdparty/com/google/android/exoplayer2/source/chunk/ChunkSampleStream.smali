.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;
.super Ljava/lang/Object;
.source "ChunkSampleStream.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$ReleaseCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$ReleaseCallback;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback<",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;",
        ">;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$ReleaseCallback;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ChunkSampleStream"


# instance fields
.field private final callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader$Callback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader$Callback<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field private final chunkOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunkOutput;

.field private final chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field decodeOnlyUntilPositionUs:J

.field private final embeddedSampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

.field private final embeddedTrackFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private final embeddedTrackTypes:[I

.field private final embeddedTracksSelected:[Z

.field private final eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

.field private lastSeekPositionUs:J

.field private final loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

.field private final loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

.field loadingFinished:Z

.field private final mediaChunks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;",
            ">;"
        }
    .end annotation
.end field

.field private final nextChunkHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkHolder;

.field private nextNotifyPrimaryFormatMediaChunkIndex:I

.field private pendingResetPositionUs:J

.field private primaryDownstreamTrackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private final primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

.field public final primaryTrackType:I

.field private final readOnlyMediaChunks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;",
            ">;"
        }
    .end annotation
.end field

.field private releaseCallback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$ReleaseCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$ReleaseCallback<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(I[I[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader$Callback;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;)V
    .locals 17
    .param p1, "primaryTrackType"    # I
    .param p2, "embeddedTrackTypes"    # [I
    .param p3, "embeddedTrackFormats"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p6, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .param p7, "positionUs"    # J
    .param p10, "loadErrorHandlingPolicy"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;
    .param p11, "eventDispatcher"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[I[",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            "TT;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader$Callback<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<",
            "TT;>;>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;",
            "J",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "*>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;",
            ")V"
        }
    .end annotation

    .line 114
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    .local p4, "chunkSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;, "TT;"
    .local p5, "callback":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader$Callback;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader$Callback<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;>;"
    .local p9, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<*>;"
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p6

    move-wide/from16 v4, p7

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 115
    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primaryTrackType:I

    .line 116
    iput-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedTrackTypes:[I

    .line 117
    move-object/from16 v6, p3

    iput-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedTrackFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 118
    move-object/from16 v7, p4

    iput-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;

    .line 119
    move-object/from16 v8, p5

    iput-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader$Callback;

    .line 120
    move-object/from16 v9, p11

    iput-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    .line 121
    move-object/from16 v10, p10

    iput-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 122
    new-instance v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    const-string v12, "Loader:ChunkSampleStream"

    invoke-direct {v11, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;-><init>(Ljava/lang/String;)V

    iput-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    .line 123
    new-instance v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkHolder;

    invoke-direct {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkHolder;-><init>()V

    iput-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->nextChunkHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkHolder;

    .line 124
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    iput-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    .line 125
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    invoke-static {v11}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v11

    iput-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->readOnlyMediaChunks:Ljava/util/List;

    .line 127
    if-nez v2, :cond_0

    const/4 v12, 0x0

    goto :goto_0

    :cond_0
    array-length v12, v2

    .line 128
    .local v12, "embeddedTrackCount":I
    :goto_0
    new-array v13, v12, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    iput-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedSampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    .line 129
    new-array v13, v12, [Z

    iput-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedTracksSelected:[Z

    .line 130
    add-int/lit8 v13, v12, 0x1

    new-array v13, v13, [I

    .line 131
    .local v13, "trackTypes":[I
    add-int/lit8 v14, v12, 0x1

    new-array v14, v14, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    .line 133
    .local v14, "sampleQueues":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    new-instance v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    move-object/from16 v11, p9

    const/16 v16, 0x0

    invoke-direct {v15, v3, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)V

    iput-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    .line 134
    aput v1, v13, v16

    .line 135
    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aput-object v15, v14, v16

    .line 137
    const/4 v15, 0x0

    .local v15, "i":I
    :goto_1
    if-ge v15, v12, :cond_1

    .line 138
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    .line 139
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->getDummyDrmSessionManager()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    move-result-object v2

    invoke-direct {v1, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)V

    .line 140
    .local v1, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedSampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aput-object v1, v2, v15

    .line 141
    add-int/lit8 v2, v15, 0x1

    aput-object v1, v14, v2

    .line 142
    add-int/lit8 v2, v15, 0x1

    aget v16, p2, v15

    aput v16, v13, v2

    .line 137
    .end local v1    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v15, v15, 0x1

    move/from16 v1, p1

    move-object/from16 v2, p2

    goto :goto_1

    .line 145
    .end local v15    # "i":I
    :cond_1
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunkOutput;

    invoke-direct {v1, v13, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunkOutput;-><init>([I[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;)V

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->chunkOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunkOutput;

    .line 146
    iput-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->pendingResetPositionUs:J

    .line 147
    iput-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->lastSeekPositionUs:J

    .line 148
    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;)[Z
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    .line 46
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedTracksSelected:[Z

    return-object v0
.end method

.method static synthetic access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;)[I
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    .line 46
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedTrackTypes:[I

    return-object v0
.end method

.method static synthetic access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    .line 46
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedTrackFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    return-object v0
.end method

.method static synthetic access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;)J
    .locals 2
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    .line 46
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->lastSeekPositionUs:J

    return-wide v0
.end method

.method static synthetic access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    .line 46
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    return-object v0
.end method

.method private discardDownstreamMediaChunks(I)V
    .locals 3
    .param p1, "discardToSampleIndex"    # I

    .line 639
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    nop

    .line 640
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleIndexToMediaChunkIndex(II)I

    move-result v1

    .line 642
    .local v1, "discardToMediaChunkIndex":I
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->nextNotifyPrimaryFormatMediaChunkIndex:I

    .line 643
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 644
    if-lez v1, :cond_0

    .line 645
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    invoke-static {v2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->removeRange(Ljava/util/List;II)V

    .line 646
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->nextNotifyPrimaryFormatMediaChunkIndex:I

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->nextNotifyPrimaryFormatMediaChunkIndex:I

    .line 648
    :cond_0
    return-void
.end method

.method private discardUpstreamMediaChunksFromIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;
    .locals 4
    .param p1, "chunkIndex"    # I

    .line 704
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;

    .line 705
    .local v0, "firstRemovedChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-static {v1, p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->removeRange(Ljava/util/List;II)V

    .line 706
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->nextNotifyPrimaryFormatMediaChunkIndex:I

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    .line 707
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->nextNotifyPrimaryFormatMediaChunkIndex:I

    .line 708
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->getFirstSampleIndex(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->discardUpstreamSamples(I)V

    .line 709
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedSampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v2, v2

    if-ge v1, v2, :cond_0

    .line 710
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedSampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aget-object v2, v2, v1

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->getFirstSampleIndex(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->discardUpstreamSamples(I)V

    .line 709
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 712
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method private getLastMediaChunk()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;
    .locals 2

    .line 693
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;

    return-object v0
.end method

.method private haveReadFromMediaChunk(I)Z
    .locals 6
    .param p1, "mediaChunkIndex"    # I

    .line 622
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;

    .line 623
    .local v0, "mediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getReadIndex()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->getFirstSampleIndex(I)I

    move-result v3

    const/4 v4, 0x1

    if-le v1, v3, :cond_0

    .line 624
    return v4

    .line 626
    :cond_0
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedSampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v3, v3

    if-ge v1, v3, :cond_2

    .line 627
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedSampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getReadIndex()I

    move-result v3

    add-int/lit8 v5, v1, 0x1

    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->getFirstSampleIndex(I)I

    move-result v5

    if-le v3, v5, :cond_1

    .line 628
    return v4

    .line 626
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 631
    .end local v1    # "i":I
    :cond_2
    return v2
.end method

.method private isMediaChunk(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;)Z
    .locals 1
    .param p1, "chunk"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    .line 617
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    instance-of v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;

    return v0
.end method

.method private maybeNotifyPrimaryTrackFormatChanged()V
    .locals 4

    .line 651
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getReadIndex()I

    move-result v0

    .line 652
    .local v0, "readSampleIndex":I
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->nextNotifyPrimaryFormatMediaChunkIndex:I

    add-int/lit8 v1, v1, -0x1

    .line 653
    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleIndexToMediaChunkIndex(II)I

    move-result v1

    .line 655
    .local v1, "notifyToMediaChunkIndex":I
    :goto_0
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->nextNotifyPrimaryFormatMediaChunkIndex:I

    if-gt v2, v1, :cond_0

    .line 656
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->nextNotifyPrimaryFormatMediaChunkIndex:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->nextNotifyPrimaryFormatMediaChunkIndex:I

    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->maybeNotifyPrimaryTrackFormatChanged(I)V

    goto :goto_0

    .line 658
    :cond_0
    return-void
.end method

.method private maybeNotifyPrimaryTrackFormatChanged(I)V
    .locals 8
    .param p1, "mediaChunkReadIndex"    # I

    .line 661
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;

    .line 662
    .local v0, "currentChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 663
    .local v3, "trackFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primaryDownstreamTrackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 664
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primaryTrackType:I

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->trackSelectionReason:I

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->trackSelectionData:Ljava/lang/Object;

    iget-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->startTimeUs:J

    invoke-virtual/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->downstreamFormatChanged(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;J)V

    .line 668
    :cond_0
    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primaryDownstreamTrackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 669
    return-void
.end method

.method private primarySampleIndexToMediaChunkIndex(II)I
    .locals 3
    .param p1, "primarySampleIndex"    # I
    .param p2, "minChunkIndex"    # I

    .line 684
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    add-int/lit8 v0, p2, 0x1

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 689
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    .line 684
    if-ge v0, v1, :cond_1

    .line 685
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->getFirstSampleIndex(I)I

    move-result v1

    if-le v1, p1, :cond_0

    .line 686
    add-int/lit8 v1, v0, -0x1

    return v1

    .line 684
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 689
    .end local v0    # "i":I
    :cond_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    return v0
.end method


# virtual methods
.method public continueLoading(J)Z
    .locals 27
    .param p1, "positionUs"    # J

    .line 510
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loadingFinished:Z

    const/4 v2, 0x0

    if-nez v1, :cond_9

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->isLoading()Z

    move-result v1

    if-nez v1, :cond_9

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->hasFatalError()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_4

    .line 514
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->isPendingReset()Z

    move-result v1

    .line 517
    .local v1, "pendingReset":Z
    if-eqz v1, :cond_1

    .line 518
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v3

    .line 519
    .local v3, "chunkQueue":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;>;"
    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->pendingResetPositionUs:J

    move-object v11, v3

    move-wide v9, v4

    .local v4, "loadPositionUs":J
    goto :goto_0

    .line 521
    .end local v3    # "chunkQueue":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;>;"
    .end local v4    # "loadPositionUs":J
    :cond_1
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->readOnlyMediaChunks:Ljava/util/List;

    .line 522
    .restart local v3    # "chunkQueue":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;>;"
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->getLastMediaChunk()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;

    move-result-object v4

    iget-wide v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->endTimeUs:J

    move-object v11, v3

    move-wide v9, v4

    .line 524
    .end local v3    # "chunkQueue":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;>;"
    .local v9, "loadPositionUs":J
    .local v11, "chunkQueue":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;>;"
    :goto_0
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->nextChunkHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkHolder;

    move-wide/from16 v7, p1

    invoke-interface/range {v6 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;->getNextChunk(JJLjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkHolder;)V

    .line 525
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->nextChunkHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkHolder;

    iget-boolean v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkHolder;->endOfStream:Z

    .line 526
    .local v3, "endOfStream":Z
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->nextChunkHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkHolder;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkHolder;->chunk:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    .line 527
    .local v4, "loadable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->nextChunkHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkHolder;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkHolder;->clear()V

    .line 529
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v7, 0x1

    if-eqz v3, :cond_2

    .line 530
    iput-wide v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->pendingResetPositionUs:J

    .line 531
    iput-boolean v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loadingFinished:Z

    .line 532
    return v7

    .line 535
    :cond_2
    if-nez v4, :cond_3

    .line 536
    return v2

    .line 539
    :cond_3
    invoke-direct {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->isMediaChunk(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 540
    move-object v8, v4

    check-cast v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;

    .line 541
    .local v8, "mediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;
    if-eqz v1, :cond_6

    .line 542
    iget-wide v12, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->startTimeUs:J

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->pendingResetPositionUs:J

    cmp-long v12, v12, v14

    if-nez v12, :cond_4

    move v2, v7

    .line 544
    .local v2, "resetToMediaChunk":Z
    :cond_4
    if-eqz v2, :cond_5

    const-wide/16 v12, 0x0

    goto :goto_1

    :cond_5
    iget-wide v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->pendingResetPositionUs:J

    :goto_1
    iput-wide v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->decodeOnlyUntilPositionUs:J

    .line 545
    iput-wide v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->pendingResetPositionUs:J

    .line 547
    .end local v2    # "resetToMediaChunk":Z
    :cond_6
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->chunkOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunkOutput;

    invoke-virtual {v8, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunkOutput;)V

    .line 548
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .end local v8    # "mediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;
    goto :goto_2

    .line 549
    :cond_7
    instance-of v2, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;

    if-eqz v2, :cond_8

    .line 550
    move-object v2, v4

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->chunkOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunkOutput;

    invoke-virtual {v2, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/InitializationChunk;->init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;)V

    goto :goto_3

    .line 549
    :cond_8
    :goto_2
    nop

    .line 552
    :goto_3
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    iget v6, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->type:I

    .line 554
    invoke-interface {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;->getMinimumLoadableRetryCount(I)I

    move-result v5

    .line 553
    invoke-virtual {v2, v4, v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->startLoading(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;I)J

    move-result-wide v23

    .line 555
    .local v23, "elapsedRealtimeMs":J
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    iget-object v13, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget v14, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->type:I

    iget v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primaryTrackType:I

    iget-object v2, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackSelectionReason:I

    iget-object v6, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackSelectionData:Ljava/lang/Object;

    move/from16 v25, v7

    iget-wide v7, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->startTimeUs:J

    move/from16 v26, v1

    .end local v1    # "pendingReset":Z
    .local v26, "pendingReset":Z
    iget-wide v0, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->endTimeUs:J

    move-wide/from16 v21, v0

    move-object/from16 v16, v2

    move/from16 v17, v5

    move-object/from16 v18, v6

    move-wide/from16 v19, v7

    invoke-virtual/range {v12 .. v24}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->loadStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJ)V

    .line 565
    return v25

    .line 511
    .end local v3    # "endOfStream":Z
    .end local v4    # "loadable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;
    .end local v9    # "loadPositionUs":J
    .end local v11    # "chunkQueue":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;>;"
    .end local v23    # "elapsedRealtimeMs":J
    .end local v26    # "pendingReset":Z
    :cond_9
    :goto_4
    return v2
.end method

.method public discardBuffer(JZ)V
    .locals 7
    .param p1, "positionUs"    # J
    .param p3, "toKeyframe"    # Z

    .line 158
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->isPendingReset()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 159
    return-void

    .line 161
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getFirstIndex()I

    move-result v0

    .line 162
    .local v0, "oldFirstSampleIndex":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    const/4 v2, 0x1

    invoke-virtual {v1, p1, p2, p3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->discardTo(JZZ)V

    .line 163
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getFirstIndex()I

    move-result v1

    .line 164
    .local v1, "newFirstSampleIndex":I
    if-le v1, v0, :cond_1

    .line 165
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getFirstTimestampUs()J

    move-result-wide v2

    .line 166
    .local v2, "discardToUs":J
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedSampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v5, v5

    if-ge v4, v5, :cond_1

    .line 167
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedSampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aget-object v5, v5, v4

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedTracksSelected:[Z

    aget-boolean v6, v6, v4

    invoke-virtual {v5, v2, v3, p3, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->discardTo(JZZ)V

    .line 166
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 170
    .end local v2    # "discardToUs":J
    .end local v4    # "i":I
    :cond_1
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->discardDownstreamMediaChunks(I)V

    .line 171
    return-void
.end method

.method public getAdjustedSeekPositionUs(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)J
    .locals 2
    .param p1, "positionUs"    # J
    .param p3, "seekParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 236
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;->getAdjustedSeekPositionUs(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getBufferedPositionUs()J
    .locals 6

    .line 211
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loadingFinished:Z

    if-eqz v0, :cond_0

    .line 212
    const-wide/high16 v0, -0x8000000000000000L

    return-wide v0

    .line 213
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->isPendingReset()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 214
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->pendingResetPositionUs:J

    return-wide v0

    .line 216
    :cond_1
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->lastSeekPositionUs:J

    .line 217
    .local v0, "bufferedPositionUs":J
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->getLastMediaChunk()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;

    move-result-object v2

    .line 218
    .local v2, "lastMediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->isLoadCompleted()Z

    move-result v3

    if-eqz v3, :cond_2

    move-object v3, v2

    goto :goto_0

    .line 219
    :cond_2
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_3

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x2

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;

    goto :goto_0

    :cond_3
    const/4 v3, 0x0

    :goto_0
    nop

    .line 220
    .local v3, "lastCompletedMediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;
    if-eqz v3, :cond_4

    .line 221
    iget-wide v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->endTimeUs:J

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 223
    :cond_4
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getLargestQueuedTimestampUs()J

    move-result-wide v4

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    return-wide v4
.end method

.method public getChunkSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 200
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;

    return-object v0
.end method

.method public getNextLoadPositionUs()J
    .locals 2

    .line 575
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->isPendingReset()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 576
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->pendingResetPositionUs:J

    return-wide v0

    .line 578
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loadingFinished:Z

    if-eqz v0, :cond_1

    const-wide/high16 v0, -0x8000000000000000L

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->getLastMediaChunk()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;

    move-result-object v0

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->endTimeUs:J

    :goto_0
    return-wide v0
.end method

.method public isLoading()Z
    .locals 1

    .line 570
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->isLoading()Z

    move-result v0

    return v0
.end method

.method isPendingReset()Z
    .locals 4

    .line 635
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->pendingResetPositionUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isReady()Z
    .locals 2

    .line 352
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->isPendingReset()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loadingFinished:Z

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->isReady(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public maybeThrowError()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 357
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->maybeThrowError()V

    .line 358
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->maybeThrowError()V

    .line 359
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->isLoading()Z

    move-result v0

    if-nez v0, :cond_0

    .line 360
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;->maybeThrowError()V

    .line 362
    :cond_0
    return-void
.end method

.method public onLoadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;JJZ)V
    .locals 21
    .param p1, "loadable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;
    .param p2, "elapsedRealtimeMs"    # J
    .param p4, "loadDurationMs"    # J
    .param p6, "released"    # Z

    .line 416
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 418
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->getUri()Landroid/net/Uri;

    move-result-object v4

    .line 419
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->getResponseHeaders()Ljava/util/Map;

    move-result-object v5

    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->type:I

    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primaryTrackType:I

    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackSelectionReason:I

    iget-object v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackSelectionData:Ljava/lang/Object;

    iget-wide v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->startTimeUs:J

    iget-wide v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->endTimeUs:J

    .line 429
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->bytesLoaded()J

    move-result-wide v19

    .line 416
    move-wide/from16 v15, p2

    move-wide/from16 v17, p4

    invoke-virtual/range {v2 .. v20}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->loadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Landroid/net/Uri;Ljava/util/Map;IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJ)V

    .line 430
    if-nez p6, :cond_1

    .line 431
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->reset()V

    .line 432
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedSampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    .line 433
    .local v5, "embeddedSampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->reset()V

    .line 432
    .end local v5    # "embeddedSampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 435
    :cond_0
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader$Callback;

    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader$Callback;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    .line 437
    :cond_1
    return-void
.end method

.method public bridge synthetic onLoadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;JJZ)V
    .locals 7

    .line 46
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    move-object v1, p1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->onLoadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;JJZ)V

    return-void
.end method

.method public onLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;JJ)V
    .locals 22
    .param p1, "loadable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;
    .param p2, "elapsedRealtimeMs"    # J
    .param p4, "loadDurationMs"    # J

    .line 395
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;

    invoke-interface {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;->onChunkLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;)V

    .line 396
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 398
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->getUri()Landroid/net/Uri;

    move-result-object v5

    .line 399
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->getResponseHeaders()Ljava/util/Map;

    move-result-object v6

    iget v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->type:I

    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primaryTrackType:I

    iget-object v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackSelectionReason:I

    iget-object v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackSelectionData:Ljava/lang/Object;

    iget-wide v12, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->startTimeUs:J

    iget-wide v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->endTimeUs:J

    .line 409
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->bytesLoaded()J

    move-result-wide v20

    .line 396
    move-wide/from16 v16, p2

    move-wide/from16 v18, p4

    invoke-virtual/range {v3 .. v21}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->loadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Landroid/net/Uri;Ljava/util/Map;IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJ)V

    .line 410
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader$Callback;

    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader$Callback;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    .line 411
    return-void
.end method

.method public bridge synthetic onLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;JJ)V
    .locals 6

    .line 46
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    move-object v1, p1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->onLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;JJ)V

    return-void
.end method

.method public onLoadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;JJLjava/io/IOException;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    .locals 28
    .param p1, "loadable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;
    .param p2, "elapsedRealtimeMs"    # J
    .param p4, "loadDurationMs"    # J
    .param p6, "error"    # Ljava/io/IOException;
    .param p7, "errorCount"    # I

    .line 446
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->bytesLoaded()J

    move-result-wide v18

    .line 447
    .local v18, "bytesLoaded":J
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->isMediaChunk(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;)Z

    move-result v22

    .line 448
    .local v22, "isMediaChunk":Z
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v7, 0x1

    add-int/lit8 v8, v1, -0x1

    .line 449
    .local v8, "lastChunkIndex":I
    const-wide/16 v3, 0x0

    cmp-long v1, v18, v3

    const/4 v9, 0x0

    if-eqz v1, :cond_1

    if-eqz v22, :cond_1

    .line 450
    invoke-direct {v0, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->haveReadFromMediaChunk(I)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    move v3, v9

    goto :goto_1

    :cond_1
    :goto_0
    move v3, v7

    .line 452
    .local v3, "cancelable":Z
    :goto_1
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v3, :cond_2

    .line 453
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    iget v13, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->type:I

    move-wide/from16 v14, p4

    move-object/from16 v16, p6

    move/from16 v17, p7

    invoke-interface/range {v12 .. v17}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;->getBlacklistDurationMsFor(IJLjava/io/IOException;I)J

    move-result-wide v4

    move-wide v5, v4

    goto :goto_2

    .line 455
    :cond_2
    move-wide v5, v10

    :goto_2
    nop

    .line 456
    .local v5, "blacklistDurationMs":J
    const/4 v12, 0x0

    .line 457
    .local v12, "loadErrorAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;

    move-object/from16 v4, p6

    invoke-interface/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;->onChunkLoadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;ZLjava/lang/Exception;J)Z

    move-result v1

    move/from16 v23, v3

    move-wide/from16 v24, v5

    .end local v3    # "cancelable":Z
    .end local v5    # "blacklistDurationMs":J
    .local v23, "cancelable":Z
    .local v24, "blacklistDurationMs":J
    if-eqz v1, :cond_6

    .line 458
    if-eqz v23, :cond_5

    .line 459
    sget-object v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->DONT_RETRY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    .line 460
    if-eqz v22, :cond_6

    .line 461
    invoke-direct {v0, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->discardUpstreamMediaChunksFromIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;

    move-result-object v1

    .line 462
    .local v1, "removed":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;
    if-ne v1, v2, :cond_3

    move v3, v7

    goto :goto_3

    :cond_3
    move v3, v9

    :goto_3
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 463
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 464
    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->lastSeekPositionUs:J

    iput-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->pendingResetPositionUs:J

    .line 466
    .end local v1    # "removed":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;
    :cond_4
    goto :goto_4

    .line 468
    :cond_5
    const-string v1, "ChunkSampleStream"

    const-string v3, "Ignoring attempt to cancel non-cancelable load."

    invoke-static {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 472
    :cond_6
    :goto_4
    move-object v1, v12

    .end local v12    # "loadErrorAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    .local v1, "loadErrorAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    if-nez v1, :cond_8

    .line 474
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    iget v13, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->type:I

    .line 475
    move-wide/from16 v14, p4

    move-object/from16 v16, p6

    move/from16 v17, p7

    invoke-interface/range {v12 .. v17}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;->getRetryDelayMsFor(IJLjava/io/IOException;I)J

    move-result-wide v3

    .line 478
    .local v3, "retryDelayMs":J
    cmp-long v5, v3, v10

    if-eqz v5, :cond_7

    .line 479
    invoke-static {v9, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->createRetryAction(ZJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    move-result-object v5

    goto :goto_5

    .line 480
    :cond_7
    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->DONT_RETRY_FATAL:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    :goto_5
    move-object v1, v5

    move-object/from16 v26, v1

    goto :goto_6

    .line 472
    .end local v3    # "retryDelayMs":J
    :cond_8
    move-object/from16 v26, v1

    .line 483
    .end local v1    # "loadErrorAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    .local v26, "loadErrorAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    :goto_6
    invoke-virtual/range {v26 .. v26}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;->isRetry()Z

    move-result v1

    xor-int/lit8 v21, v1, 0x1

    .line 484
    .local v21, "canceled":Z
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 486
    move-object v4, v3

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->getUri()Landroid/net/Uri;

    move-result-object v3

    .line 487
    move-object v5, v4

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->getResponseHeaders()Ljava/util/Map;

    move-result-object v4

    move-object v6, v5

    iget v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->type:I

    move-object v7, v6

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primaryTrackType:I

    move-object v9, v7

    iget-object v7, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move v10, v8

    .end local v8    # "lastChunkIndex":I
    .local v10, "lastChunkIndex":I
    iget v8, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackSelectionReason:I

    move-object v11, v9

    iget-object v9, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackSelectionData:Ljava/lang/Object;

    move v12, v10

    move-object v13, v11

    .end local v10    # "lastChunkIndex":I
    .local v12, "lastChunkIndex":I
    iget-wide v10, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->startTimeUs:J

    move v14, v12

    move-object v15, v13

    .end local v12    # "lastChunkIndex":I
    .local v14, "lastChunkIndex":I
    iget-wide v12, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->endTimeUs:J

    .line 484
    move-wide/from16 v16, p4

    move-object/from16 v20, p6

    move/from16 v27, v14

    move-object v2, v15

    move-wide/from16 v14, p2

    .end local v14    # "lastChunkIndex":I
    .local v27, "lastChunkIndex":I
    invoke-virtual/range {v1 .. v21}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->loadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Landroid/net/Uri;Ljava/util/Map;IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJLjava/io/IOException;Z)V

    .line 500
    if-eqz v21, :cond_9

    .line 501
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader$Callback;

    invoke-interface {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader$Callback;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    .line 503
    :cond_9
    return-object v26
.end method

.method public bridge synthetic onLoadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;JJLjava/io/IOException;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    .locals 8

    .line 46
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    move-object v1, p1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    move-object v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->onLoadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;JJLjava/io/IOException;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    move-result-object p1

    return-object p1
.end method

.method public onLoaderReleased()V
    .locals 4

    .line 339
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->release()V

    .line 340
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedSampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 341
    .local v3, "embeddedSampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->release()V

    .line 340
    .end local v3    # "embeddedSampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 343
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->releaseCallback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$ReleaseCallback;

    if-eqz v0, :cond_1

    .line 344
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->releaseCallback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$ReleaseCallback;

    invoke-interface {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$ReleaseCallback;->onSampleStreamReleased(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;)V

    .line 346
    :cond_1
    return-void
.end method

.method public readData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I
    .locals 8
    .param p1, "formatHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .param p2, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .param p3, "formatRequired"    # Z

    .line 367
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->isPendingReset()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 368
    const/4 v0, -0x3

    return v0

    .line 370
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->maybeNotifyPrimaryTrackFormatChanged()V

    .line 372
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loadingFinished:Z

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->decodeOnlyUntilPositionUs:J

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    .end local p1    # "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .end local p2    # "buffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .end local p3    # "formatRequired":Z
    .local v2, "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .local v3, "buffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .local v4, "formatRequired":Z
    invoke-virtual/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;ZZJ)I

    move-result p1

    return p1
.end method

.method public reevaluateBuffer(J)V
    .locals 10
    .param p1, "positionUs"    # J

    .line 584
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->isLoading()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->hasFatalError()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->isPendingReset()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 588
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 589
    .local v0, "currentQueueSize":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->readOnlyMediaChunks:Ljava/util/List;

    invoke-interface {v1, p1, p2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSource;->getPreferredQueueSize(JLjava/util/List;)I

    move-result v1

    .line 590
    .local v1, "preferredQueueSize":I
    if-gt v0, v1, :cond_1

    .line 591
    return-void

    .line 594
    :cond_1
    move v2, v0

    .line 595
    .local v2, "newQueueSize":I
    move v3, v1

    .local v3, "i":I
    :goto_0
    if-ge v3, v0, :cond_3

    .line 596
    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->haveReadFromMediaChunk(I)Z

    move-result v4

    if-nez v4, :cond_2

    .line 597
    move v2, v3

    .line 598
    goto :goto_1

    .line 595
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 601
    .end local v3    # "i":I
    :cond_3
    :goto_1
    if-ne v2, v0, :cond_4

    .line 602
    return-void

    .line 605
    :cond_4
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->getLastMediaChunk()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;

    move-result-object v3

    iget-wide v8, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->endTimeUs:J

    .line 606
    .local v8, "endTimeUs":J
    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->discardUpstreamMediaChunksFromIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;

    move-result-object v3

    .line 607
    .local v3, "firstRemovedChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 608
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->lastSeekPositionUs:J

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->pendingResetPositionUs:J

    .line 610
    :cond_5
    const/4 v4, 0x0

    iput-boolean v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loadingFinished:Z

    .line 611
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primaryTrackType:I

    iget-wide v6, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->startTimeUs:J

    invoke-virtual/range {v4 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->upstreamDiscarded(IJJ)V

    .line 612
    return-void

    .line 585
    .end local v0    # "currentQueueSize":I
    .end local v1    # "preferredQueueSize":I
    .end local v2    # "newQueueSize":I
    .end local v3    # "firstRemovedChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;
    .end local v8    # "endTimeUs":J
    :cond_6
    :goto_2
    return-void
.end method

.method public release()V
    .locals 1

    .line 315
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->release(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$ReleaseCallback;)V

    .line 316
    return-void
.end method

.method public release(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$ReleaseCallback;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$ReleaseCallback<",
            "TT;>;)V"
        }
    .end annotation

    .line 328
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    .local p1, "callback":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$ReleaseCallback;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$ReleaseCallback<TT;>;"
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->releaseCallback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$ReleaseCallback;

    .line 330
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->preRelease()V

    .line 331
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedSampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 332
    .local v3, "embeddedSampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->preRelease()V

    .line 331
    .end local v3    # "embeddedSampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 334
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->release(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$ReleaseCallback;)V

    .line 335
    return-void
.end method

.method public seekToUs(J)V
    .locals 9
    .param p1, "positionUs"    # J

    .line 245
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->lastSeekPositionUs:J

    .line 246
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->isPendingReset()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 248
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->pendingResetPositionUs:J

    .line 249
    return-void

    .line 253
    :cond_0
    const/4 v0, 0x0

    .line 254
    .local v0, "seekToMediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 255
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;

    .line 256
    .local v2, "mediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;
    iget-wide v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->startTimeUs:J

    .line 257
    .local v3, "mediaChunkStartTimeUs":J
    cmp-long v5, v3, p1

    if-nez v5, :cond_1

    iget-wide v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->clippedStartTimeUs:J

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v5, v5, v7

    if-nez v5, :cond_1

    .line 258
    move-object v0, v2

    .line 259
    goto :goto_1

    .line 260
    :cond_1
    cmp-long v5, v3, p1

    if-lez v5, :cond_2

    .line 262
    goto :goto_1

    .line 254
    .end local v2    # "mediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;
    .end local v3    # "mediaChunkStartTimeUs":J
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 268
    .end local v1    # "i":I
    :cond_3
    :goto_1
    nop

    .line 275
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    .line 268
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_4

    .line 272
    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/BaseMediaChunk;->getFirstSampleIndex(I)I

    move-result v4

    invoke-virtual {v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->seekTo(I)Z

    move-result v1

    .line 273
    .local v1, "seekInsideBuffer":Z
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->decodeOnlyUntilPositionUs:J

    goto :goto_3

    .line 275
    .end local v1    # "seekInsideBuffer":Z
    :cond_4
    nop

    .line 277
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->getNextLoadPositionUs()J

    move-result-wide v4

    cmp-long v4, p1, v4

    if-gez v4, :cond_5

    move v4, v2

    goto :goto_2

    :cond_5
    move v4, v3

    .line 276
    :goto_2
    invoke-virtual {v1, p1, p2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->seekTo(JZ)Z

    move-result v1

    .line 278
    .restart local v1    # "seekInsideBuffer":Z
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->lastSeekPositionUs:J

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->decodeOnlyUntilPositionUs:J

    .line 281
    :goto_3
    if-eqz v1, :cond_6

    .line 283
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    .line 285
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getReadIndex()I

    move-result v4

    .line 284
    invoke-direct {p0, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleIndexToMediaChunkIndex(II)I

    move-result v4

    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->nextNotifyPrimaryFormatMediaChunkIndex:I

    .line 287
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedSampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v5, v4

    :goto_4
    if-ge v3, v5, :cond_8

    aget-object v6, v4, v3

    .line 288
    .local v6, "embeddedSampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v6, p1, p2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->seekTo(JZ)Z

    .line 287
    .end local v6    # "embeddedSampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 292
    :cond_6
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->pendingResetPositionUs:J

    .line 293
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loadingFinished:Z

    .line 294
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 295
    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->nextNotifyPrimaryFormatMediaChunkIndex:I

    .line 296
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->isLoading()Z

    move-result v2

    .line 299
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    .line 296
    if-eqz v2, :cond_7

    .line 297
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->cancelLoading()V

    goto :goto_6

    .line 299
    :cond_7
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->clearFatalError()V

    .line 300
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->reset()V

    .line 301
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedSampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v4, v2

    :goto_5
    if-ge v3, v4, :cond_8

    aget-object v5, v2, v3

    .line 302
    .local v5, "embeddedSampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->reset()V

    .line 301
    .end local v5    # "embeddedSampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 306
    :cond_8
    :goto_6
    return-void
.end method

.method public selectEmbeddedTrack(JI)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;
    .locals 3
    .param p1, "positionUs"    # J
    .param p3, "trackType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JI)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<",
            "TT;>.EmbeddedSampleStream;"
        }
    .end annotation

    .line 184
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedSampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 185
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedTrackTypes:[I

    aget v1, v1, v0

    if-ne v1, p3, :cond_0

    .line 186
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedTracksSelected:[Z

    aget-boolean v1, v1, v0

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 187
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedTracksSelected:[Z

    aput-boolean v2, v1, v0

    .line 188
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedSampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1, p2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->seekTo(JZ)Z

    .line 189
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->embeddedSampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aget-object v2, v2, v0

    invoke-direct {v1, p0, p0, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;I)V

    return-object v1

    .line 184
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 193
    .end local v0    # "i":I
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public skipData(J)I
    .locals 2
    .param p1, "positionUs"    # J

    .line 378
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->isPendingReset()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 379
    const/4 v0, 0x0

    return v0

    .line 382
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loadingFinished:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getLargestQueuedTimestampUs()J

    move-result-wide v0

    cmp-long v0, p1, v0

    if-lez v0, :cond_1

    .line 383
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->advanceToEnd()I

    move-result v0

    .local v0, "skipCount":I
    goto :goto_0

    .line 385
    .end local v0    # "skipCount":I
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->primarySampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->advanceTo(J)I

    move-result v0

    .line 387
    .restart local v0    # "skipCount":I
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->maybeNotifyPrimaryTrackFormatChanged()V

    .line 388
    return v0
.end method
