.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
.super Ljava/lang/Object;
.source "HlsSampleStreamWrapper.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$ReleaseCallback;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$UpstreamFormatChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$EmsgUnwrappingTrackOutput;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback<",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;",
        ">;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$ReleaseCallback;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$UpstreamFormatChangedListener;"
    }
.end annotation


# static fields
.field private static final MAPPABLE_TYPES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final SAMPLE_QUEUE_INDEX_NO_MAPPING_FATAL:I = -0x2

.field public static final SAMPLE_QUEUE_INDEX_NO_MAPPING_NON_FATAL:I = -0x3

.field public static final SAMPLE_QUEUE_INDEX_PENDING:I = -0x1

.field private static final TAG:Ljava/lang/String; = "HlsSampleStreamWrapper"


# instance fields
.field private final allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

.field private final callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;

.field private final chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;

.field private chunkUid:I

.field private downstreamTrackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

.field private final drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "*>;"
        }
    .end annotation
.end field

.field private emsgUnwrappingTrackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

.field private enabledTrackGroupCount:I

.field private final eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

.field private final handler:Landroid/os/Handler;

.field private haveAudioVideoSampleQueues:Z

.field private final hlsSampleStreams:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;",
            ">;"
        }
    .end annotation
.end field

.field private lastSeekPositionUs:J

.field private final loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

.field private final loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

.field private loadingFinished:Z

.field private final maybeFinishPrepareRunnable:Ljava/lang/Runnable;

.field private final mediaChunks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;",
            ">;"
        }
    .end annotation
.end field

.field private final metadataType:I

.field private final muxedAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private final nextChunkHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;

.field private final onTracksEndedRunnable:Ljava/lang/Runnable;

.field private optionalTrackGroups:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;",
            ">;"
        }
    .end annotation
.end field

.field private final overridingDrmInitData:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            ">;"
        }
    .end annotation
.end field

.field private pendingResetPositionUs:J

.field private pendingResetUpstreamFormats:Z

.field private prepared:Z

.field private primarySampleQueueIndex:I

.field private primarySampleQueueType:I

.field private primaryTrackGroupIndex:I

.field private final readOnlyMediaChunks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;",
            ">;"
        }
    .end annotation
.end field

.field private released:Z

.field private sampleOffsetUs:J

.field private sampleQueueIndicesByType:Landroid/util/SparseIntArray;

.field private sampleQueueIsAudioVideoFlags:[Z

.field private sampleQueueMappingDoneByType:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private sampleQueueTrackIds:[I

.field private sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

.field private sampleQueuesBuilt:Z

.field private sampleQueuesEnabledStates:[Z

.field private seenFirstTrackSelection:Z

.field private trackGroupToSampleQueueIndex:[I

.field private trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

.field private final trackType:I

.field private tracksEnded:Z

.field private upstreamTrackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;


# direct methods
.method public static synthetic $r8$lambda$FXD418MaeHT7OMnza2BeUpUrZBk(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->maybeFinishPrepare()V

    return-void
.end method

.method public static synthetic $r8$lambda$mHRCPL15SzTee8N3dsOp4UNyz5k(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->onTracksEnded()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 106
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Integer;

    .line 109
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 107
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->MAPPABLE_TYPES:Ljava/util/Set;

    .line 106
    return-void
.end method

.method public constructor <init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;Ljava/util/Map;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;I)V
    .locals 3
    .param p1, "trackType"    # I
    .param p2, "callback"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;
    .param p3, "chunkSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;
    .param p5, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .param p6, "positionUs"    # J
    .param p8, "muxedAudioFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p10, "loadErrorHandlingPolicy"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;
    .param p11, "eventDispatcher"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;
    .param p12, "metadataType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;",
            "J",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "*>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;",
            "I)V"
        }
    .end annotation

    .line 195
    .local p4, "overridingDrmInitData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;>;"
    .local p9, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<*>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 196
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackType:I

    .line 197
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;

    .line 198
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;

    .line 199
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->overridingDrmInitData:Ljava/util/Map;

    .line 200
    iput-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

    .line 201
    iput-object p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->muxedAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 202
    iput-object p9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    .line 203
    iput-object p10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 204
    iput-object p11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    .line 205
    iput p12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->metadataType:I

    .line 206
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    const-string v1, "Loader:HlsSampleStreamWrapper"

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    .line 207
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->nextChunkHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;

    .line 208
    const/4 v0, 0x0

    new-array v1, v0, [I

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueTrackIds:[I

    .line 209
    new-instance v1, Ljava/util/HashSet;

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->MAPPABLE_TYPES:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(I)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueMappingDoneByType:Ljava/util/Set;

    .line 210
    new-instance v1, Landroid/util/SparseIntArray;

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->MAPPABLE_TYPES:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-direct {v1, v2}, Landroid/util/SparseIntArray;-><init>(I)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueIndicesByType:Landroid/util/SparseIntArray;

    .line 211
    new-array v1, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    .line 212
    new-array v1, v0, [Z

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueIsAudioVideoFlags:[Z

    .line 213
    new-array v0, v0, [Z

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueuesEnabledStates:[Z

    .line 214
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    .line 215
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->readOnlyMediaChunks:Ljava/util/List;

    .line 216
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->hlsSampleStreams:Ljava/util/ArrayList;

    .line 219
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;)V

    .line 220
    .local v0, "maybeFinishPrepareRunnable":Ljava/lang/Runnable;
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->maybeFinishPrepareRunnable:Ljava/lang/Runnable;

    .line 222
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;)V

    .line 223
    .local v1, "onTracksEndedRunnable":Ljava/lang/Runnable;
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->onTracksEndedRunnable:Ljava/lang/Runnable;

    .line 224
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->handler:Landroid/os/Handler;

    .line 225
    iput-wide p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->lastSeekPositionUs:J

    .line 226
    iput-wide p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->pendingResetPositionUs:J

    .line 227
    return-void
.end method

.method private assertIsPrepared()V
    .locals 1
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "trackGroups",
            "optionalTrackGroups"
        }
    .end annotation

    .line 1237
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->prepared:Z

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 1238
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1239
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->optionalTrackGroups:Ljava/util/Set;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1240
    return-void
.end method

.method private buildTracksFromSampleStreams()V
    .locals 13
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "trackGroups",
            "optionalTrackGroups",
            "trackGroupToSampleQueueIndex"
        }
    .end annotation

    .line 1117
    const/4 v0, 0x6

    .line 1118
    .local v0, "primaryExtractorTrackType":I
    const/4 v1, -0x1

    .line 1119
    .local v1, "primaryExtractorTrackIndex":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    array-length v2, v2

    .line 1120
    .local v2, "extractorTrackCount":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    const/4 v4, -0x1

    if-ge v3, v2, :cond_5

    .line 1121
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    aget-object v5, v5, v3

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;->getUpstreamFormat()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v5

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 1123
    .local v5, "sampleMimeType":Ljava/lang/String;
    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->isVideo(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 1124
    const/4 v6, 0x2

    .local v6, "trackType":I
    goto :goto_1

    .line 1125
    .end local v6    # "trackType":I
    :cond_0
    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->isAudio(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1126
    const/4 v6, 0x1

    .restart local v6    # "trackType":I
    goto :goto_1

    .line 1127
    .end local v6    # "trackType":I
    :cond_1
    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->isText(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 1128
    const/4 v6, 0x3

    .restart local v6    # "trackType":I
    goto :goto_1

    .line 1130
    .end local v6    # "trackType":I
    :cond_2
    const/4 v6, 0x6

    .line 1132
    .restart local v6    # "trackType":I
    :goto_1
    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->getTrackTypeScore(I)I

    move-result v7

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->getTrackTypeScore(I)I

    move-result v8

    if-le v7, v8, :cond_3

    .line 1133
    move v0, v6

    .line 1134
    move v1, v3

    goto :goto_2

    .line 1135
    :cond_3
    if-ne v6, v0, :cond_4

    if-eq v1, v4, :cond_4

    .line 1139
    const/4 v1, -0x1

    .line 1120
    .end local v5    # "sampleMimeType":Ljava/lang/String;
    .end local v6    # "trackType":I
    :cond_4
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1143
    .end local v3    # "i":I
    :cond_5
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->getTrackGroup()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v3

    .line 1144
    .local v3, "chunkSourceTrackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    iget v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    .line 1147
    .local v5, "chunkSourceTrackCount":I
    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->primaryTrackGroupIndex:I

    .line 1148
    new-array v4, v2, [I

    iput-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroupToSampleQueueIndex:[I

    .line 1149
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_3
    if-ge v4, v2, :cond_6

    .line 1150
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroupToSampleQueueIndex:[I

    aput v4, v6, v4

    .line 1149
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 1154
    .end local v4    # "i":I
    :cond_6
    new-array v4, v2, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    .line 1155
    .local v4, "trackGroups":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_4
    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ge v6, v2, :cond_b

    .line 1156
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    aget-object v9, v9, v6

    invoke-virtual {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;->getUpstreamFormat()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v9

    .line 1157
    .local v9, "sampleFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    if-ne v6, v1, :cond_9

    .line 1158
    new-array v10, v5, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1159
    .local v10, "formats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    if-ne v5, v8, :cond_7

    .line 1160
    invoke-virtual {v3, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v8

    invoke-virtual {v9, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->copyWithManifestFormatInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v8

    aput-object v8, v10, v7

    goto :goto_6

    .line 1162
    :cond_7
    const/4 v7, 0x0

    .local v7, "j":I
    :goto_5
    if-ge v7, v5, :cond_8

    .line 1163
    invoke-virtual {v3, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v11

    invoke-static {v11, v9, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->deriveFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v11

    aput-object v11, v10, v7

    .line 1162
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    .line 1166
    .end local v7    # "j":I
    :cond_8
    :goto_6
    new-instance v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {v7, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    aput-object v7, v4, v6

    .line 1167
    iput v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->primaryTrackGroupIndex:I

    .line 1168
    .end local v10    # "formats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    goto :goto_8

    .line 1171
    :cond_9
    const/4 v10, 0x2

    if-ne v0, v10, :cond_a

    iget-object v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->isAudio(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_a

    .line 1172
    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->muxedAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    goto :goto_7

    .line 1173
    :cond_a
    const/4 v10, 0x0

    :goto_7
    nop

    .line 1174
    .local v10, "trackFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    new-instance v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    new-array v8, v8, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {v10, v9, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->deriveFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v12

    aput-object v12, v8, v7

    invoke-direct {v11, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    aput-object v11, v4, v6

    .line 1155
    .end local v9    # "sampleFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v10    # "trackFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :goto_8
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 1177
    .end local v6    # "i":I
    :cond_b
    invoke-direct {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->createTrackGroupArrayWithDrmInfo([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v6

    iput-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 1178
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->optionalTrackGroups:Ljava/util/Set;

    if-nez v6, :cond_c

    move v7, v8

    :cond_c
    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 1179
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v6

    iput-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->optionalTrackGroups:Ljava/util/Set;

    .line 1180
    return-void
.end method

.method private static createDummyTrackOutput(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DummyTrackOutput;
    .locals 2
    .param p0, "id"    # I
    .param p1, "type"    # I

    .line 1323
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unmapped track with id "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " of type "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HlsSampleStreamWrapper"

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1324
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DummyTrackOutput;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DummyTrackOutput;-><init>()V

    return-object v0
.end method

.method private createSampleQueue(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    .locals 6
    .param p1, "id"    # I
    .param p2, "type"    # I

    .line 906
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    array-length v0, v0

    .line 908
    .local v0, "trackCount":I
    const/4 v1, 0x1

    if-eq p2, v1, :cond_1

    const/4 v2, 0x2

    if-ne p2, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 909
    .local v1, "isAudioVideo":Z
    :cond_1
    :goto_0
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->overridingDrmInitData:Ljava/util/Map;

    invoke-direct {v2, v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Ljava/util/Map;)V

    .line 911
    .local v2, "trackOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;
    if-eqz v1, :cond_2

    .line 912
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;->setDrmInitData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)V

    .line 914
    :cond_2
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleOffsetUs:J

    invoke-virtual {v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;->setSampleOffsetUs(J)V

    .line 915
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->chunkUid:I

    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;->sourceId(I)V

    .line 916
    invoke-virtual {v2, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;->setUpstreamFormatChangeListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$UpstreamFormatChangedListener;)V

    .line 917
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueTrackIds:[I

    add-int/lit8 v4, v0, 0x1

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v3

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueTrackIds:[I

    .line 918
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueTrackIds:[I

    aput p1, v3, v0

    .line 919
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    invoke-static {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->nullSafeArrayAppend([Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    .line 920
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueIsAudioVideoFlags:[Z

    add-int/lit8 v4, v0, 0x1

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([ZI)[Z

    move-result-object v3

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueIsAudioVideoFlags:[Z

    .line 921
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueIsAudioVideoFlags:[Z

    aput-boolean v1, v3, v0

    .line 922
    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->haveAudioVideoSampleQueues:Z

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueIsAudioVideoFlags:[Z

    aget-boolean v4, v4, v0

    or-int/2addr v3, v4

    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->haveAudioVideoSampleQueues:Z

    .line 923
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueMappingDoneByType:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 924
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueIndicesByType:Landroid/util/SparseIntArray;

    invoke-virtual {v3, p2, v0}, Landroid/util/SparseIntArray;->append(II)V

    .line 925
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->getTrackTypeScore(I)I

    move-result v3

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->primarySampleQueueType:I

    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->getTrackTypeScore(I)I

    move-result v4

    if-le v3, v4, :cond_3

    .line 926
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->primarySampleQueueIndex:I

    .line 927
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->primarySampleQueueType:I

    .line 929
    :cond_3
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueuesEnabledStates:[Z

    add-int/lit8 v4, v0, 0x1

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([ZI)[Z

    move-result-object v3

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueuesEnabledStates:[Z

    .line 930
    return-object v2
.end method

.method private createTrackGroupArrayWithDrmInfo([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .locals 7
    .param p1, "trackGroups"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    .line 1183
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_2

    .line 1184
    aget-object v1, p1, v0

    .line 1185
    .local v1, "trackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    new-array v2, v2, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1186
    .local v2, "exposedFormats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_1
    iget v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    if-ge v3, v4, :cond_1

    .line 1187
    invoke-virtual {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v4

    .line 1188
    .local v4, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget-object v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    if-eqz v5, :cond_0

    .line 1189
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    iget-object v6, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 1191
    invoke-interface {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->getExoMediaCryptoType(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Ljava/lang/Class;

    move-result-object v5

    .line 1190
    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->copyWithExoMediaCryptoType(Ljava/lang/Class;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v4

    .line 1193
    :cond_0
    aput-object v4, v2, v3

    .line 1186
    .end local v4    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1195
    .end local v3    # "j":I
    :cond_1
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    aput-object v3, p1, v0

    .line 1183
    .end local v1    # "trackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .end local v2    # "exposedFormats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1197
    .end local v0    # "i":I
    :cond_2
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)V

    return-object v0
.end method

.method private static deriveFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 13
    .param p0, "playlistFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p1, "sampleFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p2, "propagateBitrate"    # Z

    .line 1274
    if-nez p0, :cond_0

    .line 1275
    return-object p1

    .line 1277
    :cond_0
    const/4 v1, -0x1

    if-eqz p2, :cond_1

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    move v6, v2

    goto :goto_0

    :cond_1
    move v6, v1

    .line 1279
    .local v6, "bitrate":I
    :goto_0
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    if-eq v2, v1, :cond_2

    .line 1280
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    move v9, v1

    goto :goto_1

    .line 1281
    :cond_2
    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    move v9, v1

    :goto_1
    nop

    .line 1282
    .local v9, "channelCount":I
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->getTrackType(Ljava/lang/String;)I

    move-result v12

    .line 1283
    .local v12, "sampleTrackType":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    invoke-static {v1, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getCodecsOfType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    .line 1284
    .local v4, "codecs":Ljava/lang/String;
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->getMediaMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1285
    .local v1, "mimeType":Ljava/lang/String;
    if-nez v1, :cond_3

    .line 1286
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    move-object v3, v1

    goto :goto_2

    .line 1285
    :cond_3
    move-object v3, v1

    .line 1288
    .end local v1    # "mimeType":Ljava/lang/String;
    .local v3, "mimeType":Ljava/lang/String;
    :goto_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    iget v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    iget-object v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    move-object v0, p1

    invoke-virtual/range {v0 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->copyWithContainerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;IIIIILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v1

    return-object v1
.end method

.method private finishedReadingChunk(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;)Z
    .locals 4
    .param p1, "chunk"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    .line 1020
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->uid:I

    .line 1021
    .local v0, "chunkUid":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    array-length v1, v1

    .line 1022
    .local v1, "sampleQueueCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_1

    .line 1023
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueuesEnabledStates:[Z

    aget-boolean v3, v3, v2

    if-eqz v3, :cond_0

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;->peekSourceId()I

    move-result v3

    if-ne v3, v0, :cond_0

    .line 1024
    const/4 v3, 0x0

    return v3

    .line 1022
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1027
    .end local v2    # "i":I
    :cond_1
    const/4 v2, 0x1

    return v2
.end method

.method private static formatsMatch(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z
    .locals 7
    .param p0, "manifestFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p1, "sampleFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1307
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 1308
    .local v0, "manifestFormatMimeType":Ljava/lang/String;
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 1309
    .local v1, "sampleFormatMimeType":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->getTrackType(Ljava/lang/String;)I

    move-result v2

    .line 1310
    .local v2, "manifestFormatTrackType":I
    const/4 v3, 0x3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eq v2, v3, :cond_1

    .line 1311
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->getTrackType(Ljava/lang/String;)I

    move-result v3

    if-ne v2, v3, :cond_0

    goto :goto_0

    :cond_0
    move v4, v5

    :goto_0
    return v4

    .line 1312
    :cond_1
    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 1313
    return v5

    .line 1315
    :cond_2
    const-string v3, "application/cea-608"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 1316
    const-string v3, "application/cea-708"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    .line 1319
    :cond_3
    return v4

    .line 1317
    :cond_4
    :goto_1
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    iget v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    if-ne v3, v6, :cond_5

    goto :goto_2

    :cond_5
    move v4, v5

    :goto_2
    return v4
.end method

.method private getLastMediaChunk()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    .locals 2

    .line 1201
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    return-object v0
.end method

.method private getMappedTrackOutput(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    .locals 3
    .param p1, "id"    # I
    .param p2, "type"    # I

    .line 891
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->MAPPABLE_TYPES:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 892
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueIndicesByType:Landroid/util/SparseIntArray;

    const/4 v1, -0x1

    invoke-virtual {v0, p2, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    .line 893
    .local v0, "sampleQueueIndex":I
    if-ne v0, v1, :cond_0

    .line 894
    const/4 v1, 0x0

    return-object v1

    .line 897
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueMappingDoneByType:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 898
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueTrackIds:[I

    aput p1, v1, v0

    .line 900
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueTrackIds:[I

    aget v1, v1, v0

    if-ne v1, p1, :cond_2

    .line 901
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    aget-object v1, v1, v0

    goto :goto_0

    .line 902
    :cond_2
    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->createDummyTrackOutput(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DummyTrackOutput;

    move-result-object v1

    .line 900
    :goto_0
    return-object v1
.end method

.method private static getTrackTypeScore(I)I
    .locals 1
    .param p0, "trackType"    # I

    .line 1250
    packed-switch p0, :pswitch_data_0

    .line 1258
    const/4 v0, 0x0

    return v0

    .line 1256
    :pswitch_0
    const/4 v0, 0x1

    return v0

    .line 1252
    :pswitch_1
    const/4 v0, 0x3

    return v0

    .line 1254
    :pswitch_2
    const/4 v0, 0x2

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static isMediaChunk(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;)Z
    .locals 1
    .param p0, "chunk"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    .line 1303
    instance-of v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    return v0
.end method

.method private isPendingReset()Z
    .locals 4

    .line 1205
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->pendingResetPositionUs:J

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

.method private mapSampleQueuesToMatchTrackGroups()V
    .locals 7
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "trackGroupToSampleQueueIndex"
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "trackGroups"
        }
    .end annotation

    .line 1066
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    .line 1067
    .local v0, "trackGroupCount":I
    new-array v1, v0, [I

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroupToSampleQueueIndex:[I

    .line 1068
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroupToSampleQueueIndex:[I

    const/4 v2, -0x1

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([II)V

    .line 1069
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_2

    .line 1070
    const/4 v2, 0x0

    .local v2, "queueIndex":I
    :goto_1
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 1071
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    aget-object v3, v3, v2

    .line 1072
    .local v3, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getUpstreamFormat()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v4

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    invoke-virtual {v5, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v5

    invoke-static {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->formatsMatch(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1073
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroupToSampleQueueIndex:[I

    aput v2, v4, v1

    .line 1074
    goto :goto_2

    .line 1070
    .end local v3    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1069
    .end local v2    # "queueIndex":I
    :cond_1
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1078
    .end local v1    # "i":I
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->hlsSampleStreams:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;

    .line 1079
    .local v2, "sampleStream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->bindSampleQueue()V

    .line 1080
    .end local v2    # "sampleStream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;
    goto :goto_3

    .line 1081
    :cond_3
    return-void
.end method

.method private maybeFinishPrepare()V
    .locals 5

    .line 1043
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->released:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroupToSampleQueueIndex:[I

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueuesBuilt:Z

    if-nez v0, :cond_0

    goto :goto_2

    .line 1046
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 1047
    .local v3, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getUpstreamFormat()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v4

    if-nez v4, :cond_1

    .line 1048
    return-void

    .line 1046
    .end local v3    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1051
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    if-eqz v0, :cond_3

    .line 1054
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mapSampleQueuesToMatchTrackGroups()V

    goto :goto_1

    .line 1057
    :cond_3
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->buildTracksFromSampleStreams()V

    .line 1058
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->setIsPrepared()V

    .line 1059
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;->onPrepared()V

    .line 1061
    :goto_1
    return-void

    .line 1044
    :cond_4
    :goto_2
    return-void
.end method

.method private onTracksEnded()V
    .locals 1

    .line 1038
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueuesBuilt:Z

    .line 1039
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->maybeFinishPrepare()V

    .line 1040
    return-void
.end method

.method private resetSampleQueues()V
    .locals 6

    .line 1031
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    .line 1032
    .local v4, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->pendingResetUpstreamFormats:Z

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->reset(Z)V

    .line 1031
    .end local v4    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1034
    :cond_0
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->pendingResetUpstreamFormats:Z

    .line 1035
    return-void
.end method

.method private seekInsideBufferUs(J)Z
    .locals 6
    .param p1, "positionUs"    # J

    .line 1215
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    array-length v0, v0

    .line 1216
    .local v0, "sampleQueueCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_2

    .line 1217
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    aget-object v2, v2, v1

    .line 1218
    .local v2, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    const/4 v3, 0x0

    invoke-virtual {v2, p1, p2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->seekTo(JZ)Z

    move-result v4

    .line 1223
    .local v4, "seekInsideQueue":Z
    if-nez v4, :cond_1

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueIsAudioVideoFlags:[Z

    aget-boolean v5, v5, v1

    if-nez v5, :cond_0

    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->haveAudioVideoSampleQueues:Z

    if-nez v5, :cond_1

    .line 1224
    :cond_0
    return v3

    .line 1216
    .end local v2    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    .end local v4    # "seekInsideQueue":Z
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1227
    .end local v1    # "i":I
    :cond_2
    const/4 v1, 0x1

    return v1
.end method

.method private setIsPrepared()V
    .locals 1
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "trackGroups",
            "optionalTrackGroups"
        }
    .end annotation

    .line 1232
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->prepared:Z

    .line 1233
    return-void
.end method

.method private updateSampleStreams([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;)V
    .locals 5
    .param p1, "streams"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 1011
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->hlsSampleStreams:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1012
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 1013
    .local v2, "stream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    if-eqz v2, :cond_0

    .line 1014
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->hlsSampleStreams:Ljava/util/ArrayList;

    move-object v4, v2

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1012
    .end local v2    # "stream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1017
    :cond_1
    return-void
.end method


# virtual methods
.method public bindSampleQueueToSampleStream(I)I
    .locals 4
    .param p1, "trackGroupIndex"    # I

    .line 273
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->assertIsPrepared()V

    .line 274
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroupToSampleQueueIndex:[I

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroupToSampleQueueIndex:[I

    aget v0, v0, p1

    .line 277
    .local v0, "sampleQueueIndex":I
    const/4 v1, -0x1

    const/4 v2, -0x2

    if-ne v0, v1, :cond_1

    .line 278
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->optionalTrackGroups:Ljava/util/Set;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    invoke-virtual {v3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 279
    const/4 v2, -0x3

    goto :goto_0

    .line 280
    :cond_0
    nop

    .line 278
    :goto_0
    return v2

    .line 282
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueuesEnabledStates:[Z

    aget-boolean v1, v1, v0

    if-eqz v1, :cond_2

    .line 284
    return v2

    .line 286
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueuesEnabledStates:[Z

    const/4 v2, 0x1

    aput-boolean v2, v1, v0

    .line 287
    return v0
.end method

.method public continueLoading(J)Z
    .locals 25
    .param p1, "positionUs"    # J

    .line 628
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loadingFinished:Z

    const/4 v2, 0x0

    if-nez v1, :cond_9

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->isLoading()Z

    move-result v1

    if-nez v1, :cond_9

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->hasFatalError()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_4

    .line 634
    :cond_0
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->isPendingReset()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 635
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    .line 636
    .local v1, "chunkQueue":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;>;"
    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->pendingResetPositionUs:J

    move-wide v9, v3

    move-object v11, v1

    .local v3, "loadPositionUs":J
    goto :goto_1

    .line 638
    .end local v1    # "chunkQueue":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;>;"
    .end local v3    # "loadPositionUs":J
    :cond_1
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->readOnlyMediaChunks:Ljava/util/List;

    .line 639
    .restart local v1    # "chunkQueue":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;>;"
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->getLastMediaChunk()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    move-result-object v3

    .line 641
    .local v3, "lastMediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->isLoadCompleted()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 642
    iget-wide v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->endTimeUs:J

    goto :goto_0

    .line 643
    :cond_2
    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->lastSeekPositionUs:J

    iget-wide v6, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->startTimeUs:J

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    :goto_0
    move-wide v9, v4

    move-object v11, v1

    .line 645
    .end local v1    # "chunkQueue":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;>;"
    .end local v3    # "lastMediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    .local v9, "loadPositionUs":J
    .local v11, "chunkQueue":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;>;"
    :goto_1
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;

    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->prepared:Z

    const/4 v3, 0x1

    if-nez v1, :cond_4

    .line 649
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_2

    :cond_3
    move v12, v2

    goto :goto_3

    :cond_4
    :goto_2
    move v12, v3

    :goto_3
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->nextChunkHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;

    .line 645
    move-wide/from16 v7, p1

    invoke-virtual/range {v6 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->getNextChunk(JJLjava/util/List;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;)V

    .line 651
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->nextChunkHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;

    iget-boolean v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->endOfStream:Z

    .line 652
    .local v1, "endOfStream":Z
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->nextChunkHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->chunk:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    .line 653
    .local v4, "loadable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->nextChunkHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->playlistUrl:Landroid/net/Uri;

    .line 654
    .local v5, "playlistUrlToLoad":Landroid/net/Uri;
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->nextChunkHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->clear()V

    .line 656
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v1, :cond_5

    .line 657
    iput-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->pendingResetPositionUs:J

    .line 658
    iput-boolean v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loadingFinished:Z

    .line 659
    return v3

    .line 662
    :cond_5
    if-nez v4, :cond_7

    .line 663
    if-eqz v5, :cond_6

    .line 664
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;

    invoke-interface {v3, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;->onPlaylistRefreshRequired(Landroid/net/Uri;)V

    .line 666
    :cond_6
    return v2

    .line 669
    :cond_7
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->isMediaChunk(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 670
    iput-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->pendingResetPositionUs:J

    .line 671
    move-object v2, v4

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    .line 672
    .local v2, "mediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    invoke-virtual {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;)V

    .line 673
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 674
    iget-object v6, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iput-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->upstreamTrackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 676
    .end local v2    # "mediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    :cond_8
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    iget v7, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->type:I

    .line 678
    invoke-interface {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;->getMinimumLoadableRetryCount(I)I

    move-result v6

    .line 677
    invoke-virtual {v2, v4, v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->startLoading(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;I)J

    move-result-wide v23

    .line 679
    .local v23, "elapsedRealtimeMs":J
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    iget-object v13, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget v14, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->type:I

    iget v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackType:I

    iget-object v2, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v6, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackSelectionReason:I

    iget-object v7, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackSelectionData:Ljava/lang/Object;

    move v8, v1

    .end local v1    # "endOfStream":Z
    .local v8, "endOfStream":Z
    iget-wide v0, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->startTimeUs:J

    move-wide/from16 v19, v0

    iget-wide v0, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->endTimeUs:J

    move-wide/from16 v21, v0

    move-object/from16 v16, v2

    move/from16 v17, v6

    move-object/from16 v18, v7

    invoke-virtual/range {v12 .. v24}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->loadStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJ)V

    .line 689
    return v3

    .line 629
    .end local v4    # "loadable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;
    .end local v5    # "playlistUrlToLoad":Landroid/net/Uri;
    .end local v8    # "endOfStream":Z
    .end local v9    # "loadPositionUs":J
    .end local v11    # "chunkQueue":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;>;"
    .end local v23    # "elapsedRealtimeMs":J
    :cond_9
    :goto_4
    return v2
.end method

.method public continuePreparing()V
    .locals 2

    .line 230
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->prepared:Z

    if-nez v0, :cond_0

    .line 231
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->lastSeekPositionUs:J

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->continueLoading(J)Z

    .line 233
    :cond_0
    return-void
.end method

.method public discardBuffer(JZ)V
    .locals 4
    .param p1, "positionUs"    # J
    .param p3, "toKeyframe"    # Z

    .line 443
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueuesBuilt:Z

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->isPendingReset()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 446
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    array-length v0, v0

    .line 447
    .local v0, "sampleQueueCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_1

    .line 448
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    aget-object v2, v2, v1

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueuesEnabledStates:[Z

    aget-boolean v3, v3, v1

    invoke-virtual {v2, p1, p2, p3, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;->discardTo(JZZ)V

    .line 447
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 450
    .end local v1    # "i":I
    :cond_1
    return-void

    .line 444
    .end local v0    # "sampleQueueCount":I
    :cond_2
    :goto_1
    return-void
.end method

.method public endTracks()V
    .locals 2

    .line 935
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->tracksEnded:Z

    .line 936
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->onTracksEndedRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 937
    return-void
.end method

.method public getBufferedPositionUs()J
    .locals 10

    .line 595
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loadingFinished:Z

    if-eqz v0, :cond_0

    .line 596
    const-wide/high16 v0, -0x8000000000000000L

    return-wide v0

    .line 597
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->isPendingReset()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 598
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->pendingResetPositionUs:J

    return-wide v0

    .line 600
    :cond_1
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->lastSeekPositionUs:J

    .line 601
    .local v0, "bufferedPositionUs":J
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->getLastMediaChunk()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    move-result-object v2

    .line 602
    .local v2, "lastMediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->isLoadCompleted()Z

    move-result v3

    if-eqz v3, :cond_2

    move-object v3, v2

    goto :goto_0

    .line 603
    :cond_2
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_3

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x2

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    goto :goto_0

    :cond_3
    const/4 v3, 0x0

    :goto_0
    nop

    .line 604
    .local v3, "lastCompletedMediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    if-eqz v3, :cond_4

    .line 605
    iget-wide v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->endTimeUs:J

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 607
    :cond_4
    iget-boolean v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueuesBuilt:Z

    if-eqz v4, :cond_5

    .line 608
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    array-length v5, v4

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v5, :cond_5

    aget-object v7, v4, v6

    .line 609
    .local v7, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    nop

    .line 610
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getLargestQueuedTimestampUs()J

    move-result-wide v8

    invoke-static {v0, v1, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 608
    .end local v7    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 613
    :cond_5
    return-wide v0
.end method

.method public getNextLoadPositionUs()J
    .locals 2

    .line 619
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->isPendingReset()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 620
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->pendingResetPositionUs:J

    return-wide v0

    .line 622
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loadingFinished:Z

    if-eqz v0, :cond_1

    const-wide/high16 v0, -0x8000000000000000L

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->getLastMediaChunk()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    move-result-object v0

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->endTimeUs:J

    :goto_0
    return-wide v0
.end method

.method public getPrimaryTrackGroupIndex()I
    .locals 1

    .line 269
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->primaryTrackGroupIndex:I

    return v0
.end method

.method public getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .locals 1

    .line 264
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->assertIsPrepared()V

    .line 265
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    return-object v0
.end method

.method public init(IZ)V
    .locals 5
    .param p1, "chunkUid"    # I
    .param p2, "shouldSpliceIn"    # Z

    .line 828
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->chunkUid:I

    .line 829
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    .line 830
    .local v4, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v4, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->sourceId(I)V

    .line 829
    .end local v4    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 832
    :cond_0
    if-eqz p2, :cond_1

    .line 833
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    array-length v1, v0

    :goto_1
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 834
    .local v3, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->splice()V

    .line 833
    .end local v3    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 837
    :cond_1
    return-void
.end method

.method public isLoading()Z
    .locals 1

    .line 694
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->isLoading()Z

    move-result v0

    return v0
.end method

.method public isReady(I)Z
    .locals 2
    .param p1, "sampleQueueIndex"    # I

    .line 518
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->isPendingReset()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    aget-object v0, v0, p1

    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loadingFinished:Z

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;->isReady(Z)Z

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

    .line 527
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->maybeThrowError()V

    .line 528
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->maybeThrowError()V

    .line 529
    return-void
.end method

.method public maybeThrowError(I)V
    .locals 1
    .param p1, "sampleQueueIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 522
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->maybeThrowError()V

    .line 523
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;->maybeThrowError()V

    .line 524
    return-void
.end method

.method public maybeThrowPrepareError()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 257
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->maybeThrowError()V

    .line 258
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loadingFinished:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->prepared:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 259
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v1, "Loading finished before preparation is complete."

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 261
    :cond_1
    :goto_0
    return-void
.end method

.method public onLoadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;JJZ)V
    .locals 21
    .param p1, "loadable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;
    .param p2, "elapsedRealtimeMs"    # J
    .param p4, "loadDurationMs"    # J
    .param p6, "released"    # Z

    .line 731
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 733
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->getUri()Landroid/net/Uri;

    move-result-object v4

    .line 734
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->getResponseHeaders()Ljava/util/Map;

    move-result-object v5

    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->type:I

    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackType:I

    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackSelectionReason:I

    iget-object v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackSelectionData:Ljava/lang/Object;

    iget-wide v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->startTimeUs:J

    iget-wide v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->endTimeUs:J

    .line 744
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->bytesLoaded()J

    move-result-wide v19

    .line 731
    move-wide/from16 v15, p2

    move-wide/from16 v17, p4

    invoke-virtual/range {v2 .. v20}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->loadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Landroid/net/Uri;Ljava/util/Map;IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJ)V

    .line 745
    if-nez p6, :cond_0

    .line 746
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->resetSampleQueues()V

    .line 747
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->enabledTrackGroupCount:I

    if-lez v2, :cond_0

    .line 748
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;

    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    .line 751
    :cond_0
    return-void
.end method

.method public bridge synthetic onLoadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;JJZ)V
    .locals 7

    .line 77
    move-object v1, p1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->onLoadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;JJZ)V

    return-void
.end method

.method public onLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;JJ)V
    .locals 22
    .param p1, "loadable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;
    .param p2, "elapsedRealtimeMs"    # J
    .param p4, "loadDurationMs"    # J

    .line 706
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;

    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->onChunkLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;)V

    .line 707
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 709
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->getUri()Landroid/net/Uri;

    move-result-object v5

    .line 710
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->getResponseHeaders()Ljava/util/Map;

    move-result-object v6

    iget v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->type:I

    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackType:I

    iget-object v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackSelectionReason:I

    iget-object v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackSelectionData:Ljava/lang/Object;

    iget-wide v12, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->startTimeUs:J

    iget-wide v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->endTimeUs:J

    .line 720
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->bytesLoaded()J

    move-result-wide v20

    .line 707
    move-wide/from16 v16, p2

    move-wide/from16 v18, p4

    invoke-virtual/range {v3 .. v21}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->loadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Landroid/net/Uri;Ljava/util/Map;IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJ)V

    .line 721
    iget-boolean v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->prepared:Z

    if-nez v2, :cond_0

    .line 722
    iget-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->lastSeekPositionUs:J

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->continueLoading(J)Z

    goto :goto_0

    .line 724
    :cond_0
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;

    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    .line 726
    :goto_0
    return-void
.end method

.method public bridge synthetic onLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;JJ)V
    .locals 6

    .line 77
    move-object v1, p1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->onLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;JJ)V

    return-void
.end method

.method public onLoadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;JJLjava/io/IOException;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    .locals 28
    .param p1, "loadable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;
    .param p2, "elapsedRealtimeMs"    # J
    .param p4, "loadDurationMs"    # J
    .param p6, "error"    # Ljava/io/IOException;
    .param p7, "errorCount"    # I

    .line 760
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->bytesLoaded()J

    move-result-wide v19

    .line 761
    .local v19, "bytesLoaded":J
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->isMediaChunk(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;)Z

    move-result v23

    .line 762
    .local v23, "isMediaChunk":Z
    const/4 v2, 0x0

    .line 765
    .local v2, "blacklistSucceeded":Z
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    iget v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->type:I

    .line 766
    move-wide/from16 v5, p4

    move-object/from16 v7, p6

    move/from16 v8, p7

    invoke-interface/range {v3 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;->getBlacklistDurationMsFor(IJLjava/io/IOException;I)J

    move-result-wide v3

    .line 768
    .local v3, "blacklistDurationMs":J
    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v5, v3, v11

    if-eqz v5, :cond_0

    .line 769
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;

    invoke-virtual {v5, v1, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->maybeBlacklistTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;J)Z

    move-result v2

    move/from16 v24, v2

    goto :goto_0

    .line 768
    :cond_0
    move/from16 v24, v2

    .line 772
    .end local v2    # "blacklistSucceeded":Z
    .local v24, "blacklistSucceeded":Z
    :goto_0
    const/4 v2, 0x0

    const/4 v13, 0x1

    if-eqz v24, :cond_3

    .line 773
    if-eqz v23, :cond_2

    const-wide/16 v5, 0x0

    cmp-long v5, v19, v5

    if-nez v5, :cond_2

    .line 774
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    sub-int/2addr v6, v13

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    .line 775
    .local v5, "removed":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    if-ne v5, v1, :cond_1

    move v2, v13

    :cond_1
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 776
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 777
    iget-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->lastSeekPositionUs:J

    iput-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->pendingResetPositionUs:J

    .line 780
    .end local v5    # "removed":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    :cond_2
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->DONT_RETRY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    move-object/from16 v25, v2

    .local v2, "loadErrorAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    goto :goto_2

    .line 782
    .end local v2    # "loadErrorAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    :cond_3
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->type:I

    .line 783
    move-wide/from16 v7, p4

    move-object/from16 v9, p6

    move/from16 v10, p7

    invoke-interface/range {v5 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;->getRetryDelayMsFor(IJLjava/io/IOException;I)J

    move-result-wide v5

    .line 786
    .local v5, "retryDelayMs":J
    cmp-long v7, v5, v11

    if-eqz v7, :cond_4

    .line 787
    invoke-static {v2, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->createRetryAction(ZJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    move-result-object v2

    goto :goto_1

    .line 788
    :cond_4
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->DONT_RETRY_FATAL:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    :goto_1
    move-object/from16 v25, v2

    .line 791
    .end local v5    # "retryDelayMs":J
    .local v25, "loadErrorAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    :goto_2
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    move-wide v4, v3

    .end local v3    # "blacklistDurationMs":J
    .local v4, "blacklistDurationMs":J
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 793
    move-wide v5, v4

    .end local v4    # "blacklistDurationMs":J
    .local v5, "blacklistDurationMs":J
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->getUri()Landroid/net/Uri;

    move-result-object v4

    .line 794
    move-wide v6, v5

    .end local v5    # "blacklistDurationMs":J
    .local v6, "blacklistDurationMs":J
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->getResponseHeaders()Ljava/util/Map;

    move-result-object v5

    move-wide v7, v6

    .end local v6    # "blacklistDurationMs":J
    .local v7, "blacklistDurationMs":J
    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->type:I

    move-wide v8, v7

    .end local v7    # "blacklistDurationMs":J
    .local v8, "blacklistDurationMs":J
    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackType:I

    move-wide v9, v8

    .end local v8    # "blacklistDurationMs":J
    .local v9, "blacklistDurationMs":J
    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-wide v10, v9

    .end local v9    # "blacklistDurationMs":J
    .local v10, "blacklistDurationMs":J
    iget v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackSelectionReason:I

    move-wide v11, v10

    .end local v10    # "blacklistDurationMs":J
    .local v11, "blacklistDurationMs":J
    iget-object v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackSelectionData:Ljava/lang/Object;

    move-wide v14, v11

    .end local v11    # "blacklistDurationMs":J
    .local v14, "blacklistDurationMs":J
    iget-wide v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->startTimeUs:J

    move/from16 v17, v13

    move-wide v15, v14

    .end local v14    # "blacklistDurationMs":J
    .local v15, "blacklistDurationMs":J
    iget-wide v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->endTimeUs:J

    .line 806
    invoke-virtual/range {v25 .. v25}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;->isRetry()Z

    move-result v18

    .line 791
    xor-int/lit8 v22, v18, 0x1

    move-wide/from16 v17, p4

    move-object/from16 v21, p6

    move-wide/from16 v26, v15

    move-wide/from16 v15, p2

    .end local v15    # "blacklistDurationMs":J
    .local v26, "blacklistDurationMs":J
    invoke-virtual/range {v2 .. v22}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->loadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Landroid/net/Uri;Ljava/util/Map;IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJLjava/io/IOException;Z)V

    .line 808
    if-eqz v24, :cond_6

    .line 809
    iget-boolean v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->prepared:Z

    if-nez v2, :cond_5

    .line 810
    iget-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->lastSeekPositionUs:J

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->continueLoading(J)Z

    goto :goto_3

    .line 812
    :cond_5
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;

    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    .line 815
    :cond_6
    :goto_3
    return-object v25
.end method

.method public bridge synthetic onLoadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;JJLjava/io/IOException;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    .locals 8

    .line 77
    move-object v1, p1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    move-object v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->onLoadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;JJLjava/io/IOException;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    move-result-object p1

    return-object p1
.end method

.method public onLoaderReleased()V
    .locals 4

    .line 502
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 503
    .local v3, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->release()V

    .line 502
    .end local v3    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 505
    :cond_0
    return-void
.end method

.method public onNewExtractor()V
    .locals 1

    .line 955
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueMappingDoneByType:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 956
    return-void
.end method

.method public onPlaylistError(Landroid/net/Uri;J)Z
    .locals 1
    .param p1, "playlistUrl"    # Landroid/net/Uri;
    .param p2, "blacklistDurationMs"    # J

    .line 512
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->onPlaylistError(Landroid/net/Uri;J)Z

    move-result v0

    return v0
.end method

.method public onUpstreamFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 2
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 948
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->maybeFinishPrepareRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 949
    return-void
.end method

.method public varargs prepareWithMasterPlaylistInfo([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;I[I)V
    .locals 5
    .param p1, "trackGroups"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .param p2, "primaryTrackGroupIndex"    # I
    .param p3, "optionalTrackGroupsIndices"    # [I

    .line 246
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->createTrackGroupArrayWithDrmInfo([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 247
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->optionalTrackGroups:Ljava/util/Set;

    .line 248
    array-length v0, p3

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget v2, p3, v1

    .line 249
    .local v2, "optionalTrackGroupIndex":I
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->optionalTrackGroups:Ljava/util/Set;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    invoke-virtual {v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 248
    .end local v2    # "optionalTrackGroupIndex":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 251
    :cond_0
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->primaryTrackGroupIndex:I

    .line 252
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$$ExternalSyntheticLambda2;

    invoke-direct {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 253
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->setIsPrepared()V

    .line 254
    return-void
.end method

.method public readData(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I
    .locals 9
    .param p1, "sampleQueueIndex"    # I
    .param p2, "formatHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .param p3, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .param p4, "requireFormat"    # Z

    .line 533
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->isPendingReset()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 534
    const/4 v0, -0x3

    return v0

    .line 538
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 539
    const/4 v0, 0x0

    .line 540
    .local v0, "discardToMediaChunkIndex":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    .line 541
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->finishedReadingChunk(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 542
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 544
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->removeRange(Ljava/util/List;II)V

    .line 545
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    .line 546
    .local v1, "currentChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 547
    .local v4, "trackFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->downstreamTrackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 548
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackType:I

    iget v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->trackSelectionReason:I

    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->trackSelectionData:Ljava/lang/Object;

    iget-wide v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->startTimeUs:J

    invoke-virtual/range {v2 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->downstreamFormatChanged(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;J)V

    .line 552
    :cond_2
    iput-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->downstreamTrackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 555
    .end local v0    # "discardToMediaChunkIndex":I
    .end local v1    # "currentChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    .end local v4    # "trackFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :cond_3
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    aget-object v1, v0, p1

    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loadingFinished:Z

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->lastSeekPositionUs:J

    .line 556
    move-object v2, p2

    move-object v3, p3

    move v4, p4

    .end local p2    # "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .end local p3    # "buffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .end local p4    # "requireFormat":Z
    .local v2, "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .local v3, "buffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .local v4, "requireFormat":Z
    invoke-virtual/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;->read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;ZZJ)I

    move-result p2

    .line 558
    .local p2, "result":I
    const/4 p3, -0x5

    if-ne p2, p3, :cond_7

    .line 559
    iget-object p3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 560
    .local p3, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->primarySampleQueueIndex:I

    if-ne p1, p4, :cond_6

    .line 562
    iget-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    aget-object p4, p4, p1

    invoke-virtual {p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;->peekSourceId()I

    move-result p4

    .line 563
    .local p4, "chunkUid":I
    const/4 v0, 0x0

    .line 564
    .local v0, "chunkIndex":I
    :goto_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->uid:I

    if-eq v1, p4, :cond_4

    .line 565
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 568
    :cond_4
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_5

    .line 569
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    goto :goto_2

    .line 570
    :cond_5
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->upstreamTrackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    :goto_2
    nop

    .line 571
    .local v1, "trackFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    invoke-virtual {p3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->copyWithManifestFormatInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object p3

    .line 573
    .end local v0    # "chunkIndex":I
    .end local v1    # "trackFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local p4    # "chunkUid":I
    :cond_6
    iput-object p3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 575
    .end local p3    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :cond_7
    return p2
.end method

.method public reevaluateBuffer(J)V
    .locals 0
    .param p1, "positionUs"    # J

    .line 700
    return-void
.end method

.method public release()V
    .locals 4

    .line 487
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->prepared:Z

    if-eqz v0, :cond_0

    .line 490
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 491
    .local v3, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->preRelease()V

    .line 490
    .end local v3    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 494
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->release(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$ReleaseCallback;)V

    .line 495
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 496
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->released:Z

    .line 497
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->hlsSampleStreams:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 498
    return-void
.end method

.method public seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V
    .locals 0
    .param p1, "seekMap"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    .line 942
    return-void
.end method

.method public seekToUs(JZ)Z
    .locals 3
    .param p1, "positionUs"    # J
    .param p3, "forceReset"    # Z

    .line 461
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->lastSeekPositionUs:J

    .line 462
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->isPendingReset()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 464
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->pendingResetPositionUs:J

    .line 465
    return v1

    .line 469
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueuesBuilt:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    if-nez p3, :cond_1

    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->seekInsideBufferUs(J)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 470
    return v2

    .line 474
    :cond_1
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->pendingResetPositionUs:J

    .line 475
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loadingFinished:Z

    .line 476
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 477
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->isLoading()Z

    move-result v0

    .line 480
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    .line 477
    if-eqz v0, :cond_2

    .line 478
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->cancelLoading()V

    goto :goto_0

    .line 480
    :cond_2
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->clearFatalError()V

    .line 481
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->resetSampleQueues()V

    .line 483
    :goto_0
    return v1
.end method

.method public selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;[Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;[ZJZ)Z
    .locals 19
    .param p1, "selections"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .param p2, "mayRetainStreamFlags"    # [Z
    .param p3, "streams"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    .param p4, "streamResetFlags"    # [Z
    .param p5, "positionUs"    # J
    .param p7, "forceReset"    # Z

    .line 322
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-wide/from16 v4, p5

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->assertIsPrepared()V

    .line 323
    iget v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->enabledTrackGroupCount:I

    .line 325
    .local v12, "oldEnabledTrackGroupCount":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v6, v1

    const/4 v7, 0x0

    const/4 v13, 0x1

    if-ge v3, v6, :cond_2

    .line 326
    aget-object v6, v2, v3

    check-cast v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;

    .line 327
    .local v6, "stream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;
    if-eqz v6, :cond_1

    aget-object v8, v1, v3

    if-eqz v8, :cond_0

    aget-boolean v8, p2, v3

    if-nez v8, :cond_1

    .line 328
    :cond_0
    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->enabledTrackGroupCount:I

    sub-int/2addr v8, v13

    iput v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->enabledTrackGroupCount:I

    .line 329
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->unbindSampleQueue()V

    .line 330
    aput-object v7, v2, v3

    .line 325
    .end local v6    # "stream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 336
    .end local v3    # "i":I
    :cond_2
    if-nez p7, :cond_5

    iget-boolean v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->seenFirstTrackSelection:Z

    if-eqz v6, :cond_3

    if-nez v12, :cond_4

    goto :goto_1

    :cond_3
    iget-wide v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->lastSeekPositionUs:J

    cmp-long v6, v4, v8

    if-eqz v6, :cond_4

    goto :goto_1

    :cond_4
    const/4 v6, 0x0

    goto :goto_2

    :cond_5
    :goto_1
    move v6, v13

    .line 343
    .local v6, "seekRequired":Z
    :goto_2
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;

    invoke-virtual {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->getTrackSelection()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v14

    .line 344
    .local v14, "oldPrimaryTrackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    move-object v8, v14

    .line 346
    .local v8, "primaryTrackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    const/4 v9, 0x0

    move v15, v6

    .end local v6    # "seekRequired":Z
    .local v9, "i":I
    .local v15, "seekRequired":Z
    :goto_3
    array-length v6, v1

    if-ge v9, v6, :cond_a

    .line 347
    aget-object v6, v1, v9

    .line 348
    .local v6, "selection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    if-nez v6, :cond_6

    .line 349
    goto :goto_5

    .line 351
    :cond_6
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    invoke-interface {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getTrackGroup()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v11

    invoke-virtual {v10, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->indexOf(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)I

    move-result v10

    .line 352
    .local v10, "trackGroupIndex":I
    iget v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->primaryTrackGroupIndex:I

    if-ne v10, v11, :cond_7

    .line 353
    move-object v8, v6

    .line 354
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;

    invoke-virtual {v11, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->setTrackSelection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;)V

    .line 356
    :cond_7
    aget-object v11, v2, v9

    if-nez v11, :cond_9

    .line 357
    iget v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->enabledTrackGroupCount:I

    add-int/2addr v11, v13

    iput v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->enabledTrackGroupCount:I

    .line 358
    new-instance v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;

    invoke-direct {v11, v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;I)V

    aput-object v11, v2, v9

    .line 359
    aput-boolean v13, p4, v9

    .line 360
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroupToSampleQueueIndex:[I

    if-eqz v11, :cond_9

    .line 361
    aget-object v11, v2, v9

    check-cast v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;

    invoke-virtual {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStream;->bindSampleQueue()V

    .line 363
    if-nez v15, :cond_9

    .line 364
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroupToSampleQueueIndex:[I

    aget v3, v3, v10

    aget-object v3, v11, v3

    .line 369
    .local v3, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    nop

    .line 370
    invoke-virtual {v3, v4, v5, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->seekTo(JZ)Z

    move-result v11

    if-nez v11, :cond_8

    .line 371
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getReadIndex()I

    move-result v11

    if-eqz v11, :cond_8

    move v11, v13

    goto :goto_4

    :cond_8
    const/4 v11, 0x0

    :goto_4
    move v15, v11

    .line 346
    .end local v3    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    .end local v6    # "selection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .end local v10    # "trackGroupIndex":I
    :cond_9
    :goto_5
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 377
    .end local v9    # "i":I
    :cond_a
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->enabledTrackGroupCount:I

    if-nez v3, :cond_d

    .line 378
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->reset()V

    .line 379
    iput-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->downstreamTrackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 380
    iput-boolean v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->pendingResetUpstreamFormats:Z

    .line 381
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 382
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->isLoading()Z

    move-result v3

    if-eqz v3, :cond_c

    .line 383
    iget-boolean v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueuesBuilt:Z

    if-eqz v3, :cond_b

    .line 385
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    array-length v6, v3

    const/4 v7, 0x0

    :goto_6
    if-ge v7, v6, :cond_b

    aget-object v9, v3, v7

    .line 386
    .local v9, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->discardToEnd()V

    .line 385
    .end local v9    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    .line 389
    :cond_b
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->cancelLoading()V

    goto :goto_7

    .line 391
    :cond_c
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->resetSampleQueues()V

    .line 437
    :goto_7
    move/from16 v6, p7

    move-object v3, v8

    goto/16 :goto_c

    .line 394
    :cond_d
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->mediaChunks:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_12

    .line 395
    invoke-static {v8, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    .line 398
    const/16 v16, 0x0

    .line 399
    .local v16, "primarySampleQueueDirty":Z
    iget-boolean v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->seenFirstTrackSelection:Z

    if-nez v3, :cond_10

    .line 400
    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-gez v3, :cond_e

    neg-long v6, v4

    .line 401
    .local v6, "bufferedDurationUs":J
    :cond_e
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->getLastMediaChunk()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    move-result-object v3

    .line 402
    .local v3, "lastMediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;

    .line 403
    invoke-virtual {v9, v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->createMediaChunkIterators(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;J)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;

    move-result-object v11

    .line 404
    .local v11, "mediaChunkIterators":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;
    move-object v10, v3

    move-object v3, v8

    .end local v8    # "primaryTrackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .local v3, "primaryTrackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .local v10, "lastMediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    move-object/from16 v17, v10

    .end local v10    # "lastMediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    .local v17, "lastMediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->readOnlyMediaChunks:Ljava/util/List;

    move-object/from16 v13, v17

    .end local v17    # "lastMediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    .local v13, "lastMediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    invoke-interface/range {v3 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->updateSelectedTrack(JJJLjava/util/List;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;)V

    .line 410
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;

    invoke-virtual {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->getTrackGroup()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v8

    iget-object v9, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->indexOf(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v8

    .line 411
    .local v8, "chunkIndex":I
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getSelectedIndexInTrackGroup()I

    move-result v9

    if-eq v9, v8, :cond_f

    .line 414
    const/16 v16, 0x1

    .line 416
    .end local v6    # "bufferedDurationUs":J
    .end local v8    # "chunkIndex":I
    .end local v11    # "mediaChunkIterators":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;
    .end local v13    # "lastMediaChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    :cond_f
    goto :goto_8

    .line 418
    .end local v3    # "primaryTrackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .local v8, "primaryTrackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    :cond_10
    move-object v3, v8

    .end local v8    # "primaryTrackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .restart local v3    # "primaryTrackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    const/16 v16, 0x1

    .line 420
    :goto_8
    if-eqz v16, :cond_13

    .line 421
    const/4 v6, 0x1

    .line 422
    .end local p7    # "forceReset":Z
    .local v6, "forceReset":Z
    const/4 v7, 0x1

    .line 423
    .end local v15    # "seekRequired":Z
    .local v7, "seekRequired":Z
    const/4 v8, 0x1

    iput-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->pendingResetUpstreamFormats:Z

    move v15, v7

    goto :goto_a

    .line 395
    .end local v3    # "primaryTrackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .end local v6    # "forceReset":Z
    .end local v7    # "seekRequired":Z
    .end local v16    # "primarySampleQueueDirty":Z
    .restart local v8    # "primaryTrackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .restart local v15    # "seekRequired":Z
    .restart local p7    # "forceReset":Z
    :cond_11
    move-object v3, v8

    .end local v8    # "primaryTrackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .restart local v3    # "primaryTrackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    goto :goto_9

    .line 394
    .end local v3    # "primaryTrackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .restart local v8    # "primaryTrackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    :cond_12
    move-object v3, v8

    .line 426
    .end local v8    # "primaryTrackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .restart local v3    # "primaryTrackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    :cond_13
    :goto_9
    move/from16 v6, p7

    .end local p7    # "forceReset":Z
    .restart local v6    # "forceReset":Z
    :goto_a
    if-eqz v15, :cond_15

    .line 427
    invoke-virtual {v0, v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->seekToUs(JZ)Z

    .line 429
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_b
    array-length v8, v2

    if-ge v7, v8, :cond_15

    .line 430
    aget-object v8, v2, v7

    if-eqz v8, :cond_14

    .line 431
    const/16 v18, 0x1

    aput-boolean v18, p4, v7

    .line 429
    :cond_14
    add-int/lit8 v7, v7, 0x1

    goto :goto_b

    .line 437
    .end local v7    # "i":I
    :cond_15
    :goto_c
    invoke-direct {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->updateSampleStreams([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;)V

    .line 438
    const/4 v8, 0x1

    iput-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->seenFirstTrackSelection:Z

    .line 439
    return v15
.end method

.method public setDrmInitData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)V
    .locals 2
    .param p1, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 998
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 999
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 1000
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 1001
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueIsAudioVideoFlags:[Z

    aget-boolean v1, v1, v0

    if-eqz v1, :cond_0

    .line 1002
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;->setDrmInitData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)V

    .line 1000
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1006
    .end local v0    # "i":I
    :cond_1
    return-void
.end method

.method public setIsTimestampMaster(Z)V
    .locals 1
    .param p1, "isTimestampMaster"    # Z

    .line 508
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->chunkSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->setIsTimestampMaster(Z)V

    .line 509
    return-void
.end method

.method public setSampleOffsetUs(J)V
    .locals 4
    .param p1, "sampleOffsetUs"    # J

    .line 965
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleOffsetUs:J

    cmp-long v0, v0, p1

    if-eqz v0, :cond_0

    .line 966
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleOffsetUs:J

    .line 967
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 968
    .local v3, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v3, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->setSampleOffsetUs(J)V

    .line 967
    .end local v3    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 971
    :cond_0
    return-void
.end method

.method public skipData(IJ)I
    .locals 3
    .param p1, "sampleQueueIndex"    # I
    .param p2, "positionUs"    # J

    .line 579
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->isPendingReset()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 580
    const/4 v0, 0x0

    return v0

    .line 583
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    aget-object v0, v0, p1

    .line 584
    .local v0, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->loadingFinished:Z

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getLargestQueuedTimestampUs()J

    move-result-wide v1

    cmp-long v1, p2, v1

    if-lez v1, :cond_1

    .line 585
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->advanceToEnd()I

    move-result v1

    return v1

    .line 587
    :cond_1
    invoke-virtual {v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->advanceTo(J)I

    move-result v1

    return v1
.end method

.method public track(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    .locals 3
    .param p1, "id"    # I
    .param p2, "type"    # I

    .line 843
    const/4 v0, 0x0

    .line 844
    .local v0, "trackOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->MAPPABLE_TYPES:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 846
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->getMappedTrackOutput(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move-result-object v0

    goto :goto_1

    .line 848
    :cond_0
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    array-length v2, v2

    if-ge v1, v2, :cond_2

    .line 849
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueueTrackIds:[I

    aget v2, v2, v1

    if-ne v2, p1, :cond_1

    .line 850
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$FormatAdjustingSampleQueue;

    aget-object v0, v2, v1

    .line 851
    goto :goto_1

    .line 848
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 856
    .end local v1    # "i":I
    :cond_2
    :goto_1
    if-nez v0, :cond_4

    .line 857
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->tracksEnded:Z

    if-eqz v1, :cond_3

    .line 858
    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->createDummyTrackOutput(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DummyTrackOutput;

    move-result-object v1

    return-object v1

    .line 861
    :cond_3
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->createSampleQueue(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    move-result-object v0

    .line 865
    :cond_4
    const/4 v1, 0x4

    if-ne p2, v1, :cond_6

    .line 866
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->emsgUnwrappingTrackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    if-nez v1, :cond_5

    .line 867
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$EmsgUnwrappingTrackOutput;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->metadataType:I

    invoke-direct {v1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$EmsgUnwrappingTrackOutput;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;I)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->emsgUnwrappingTrackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 869
    :cond_5
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->emsgUnwrappingTrackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    return-object v1

    .line 871
    :cond_6
    return-object v0
.end method

.method public unbindSampleQueue(I)V
    .locals 3
    .param p1, "trackGroupIndex"    # I

    .line 291
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->assertIsPrepared()V

    .line 292
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroupToSampleQueueIndex:[I

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->trackGroupToSampleQueueIndex:[I

    aget v0, v0, p1

    .line 294
    .local v0, "sampleQueueIndex":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueuesEnabledStates:[Z

    aget-boolean v1, v1, v0

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 295
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->sampleQueuesEnabledStates:[Z

    const/4 v2, 0x0

    aput-boolean v2, v1, v0

    .line 296
    return-void
.end method
