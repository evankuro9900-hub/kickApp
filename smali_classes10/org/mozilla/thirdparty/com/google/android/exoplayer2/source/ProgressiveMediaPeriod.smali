.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;
.super Ljava/lang/Object;
.source "ProgressiveMediaPeriod.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$ReleaseCallback;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$UpstreamFormatChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$Listener;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$SampleStreamImpl;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback<",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;",
        ">;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$ReleaseCallback;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$UpstreamFormatChangedListener;"
    }
.end annotation


# static fields
.field private static final DEFAULT_LAST_SAMPLE_DURATION_US:J = 0x2710L

.field private static final ICY_FORMAT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private static final ICY_METADATA_HEADERS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

.field private callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

.field private final continueLoadingCheckIntervalBytes:J

.field private final customCacheKey:Ljava/lang/String;

.field private final dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

.field private dataType:I

.field private final drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "*>;"
        }
    .end annotation
.end field

.field private durationUs:J

.field private enabledTrackCount:I

.field private final eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

.field private extractedSamplesCountAtStartOfLoad:I

.field private final extractorHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;

.field private final handler:Landroid/os/Handler;

.field private haveAudioVideoTracks:Z

.field private icyHeaders:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/icy/IcyHeaders;

.field private isLive:Z

.field private lastSeekPositionUs:J

.field private length:J

.field private final listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$Listener;

.field private final loadCondition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ConditionVariable;

.field private final loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

.field private final loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

.field private loadingFinished:Z

.field private final maybeFinishPrepareRunnable:Ljava/lang/Runnable;

.field private notifiedReadingStarted:Z

.field private notifyDiscontinuity:Z

.field private final onContinueLoadingRequestedRunnable:Ljava/lang/Runnable;

.field private pendingDeferredRetry:Z

.field private pendingResetPositionUs:J

.field private prepared:Z

.field private preparedState:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;

.field private released:Z

.field private sampleQueueTrackIds:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;

.field private sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

.field private sampleQueuesBuilt:Z

.field private seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

.field private seenFirstTrackSelection:Z

.field private final uri:Landroid/net/Uri;


# direct methods
.method public static synthetic $r8$lambda$oW4mSxYQf_7I2vpZOj_u-uVHG9Q(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->maybeFinishPrepare()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 94
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->createIcyMetadataHeaders()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->ICY_METADATA_HEADERS:Ljava/util/Map;

    .line 96
    nop

    .line 97
    const-string v0, "icy"

    const-string v1, "application/x-icy"

    const-wide v2, 0x7fffffffffffffffL

    invoke-static {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createSampleFormat(Ljava/lang/String;Ljava/lang/String;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->ICY_FORMAT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 96
    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$Listener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;Ljava/lang/String;I)V
    .locals 4
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "dataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p3, "extractors"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    .param p5, "loadErrorHandlingPolicy"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;
    .param p6, "eventDispatcher"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;
    .param p7, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$Listener;
    .param p8, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .param p9, "customCacheKey"    # Ljava/lang/String;
    .param p10, "continueLoadingCheckIntervalBytes"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;",
            "[",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "*>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$Listener;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 171
    .local p4, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<*>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 172
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->uri:Landroid/net/Uri;

    .line 173
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 174
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    .line 175
    iput-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 176
    iput-object p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    .line 177
    iput-object p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$Listener;

    .line 178
    iput-object p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

    .line 179
    iput-object p9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->customCacheKey:Ljava/lang/String;

    .line 180
    int-to-long v0, p10

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->continueLoadingCheckIntervalBytes:J

    .line 181
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    const-string v1, "Loader:ProgressiveMediaPeriod"

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    .line 182
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;

    invoke-direct {v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->extractorHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;

    .line 183
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ConditionVariable;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ConditionVariable;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadCondition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ConditionVariable;

    .line 184
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->maybeFinishPrepareRunnable:Ljava/lang/Runnable;

    .line 185
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->onContinueLoadingRequestedRunnable:Ljava/lang/Runnable;

    .line 192
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->handler:Landroid/os/Handler;

    .line 193
    const/4 v0, 0x0

    new-array v1, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueueTrackIds:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;

    .line 194
    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    .line 195
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->pendingResetPositionUs:J

    .line 196
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->length:J

    .line 197
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->durationUs:J

    .line 198
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->dataType:I

    .line 199
    invoke-virtual {p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->mediaPeriodCreated()V

    .line 200
    return-void
.end method

.method static synthetic access$1000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;

    .line 65
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;)J
    .locals 2
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;

    .line 65
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->getLargestQueuedTimestampUs()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$1200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;

    .line 65
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->customCacheKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1300()Ljava/util/Map;
    .locals 1

    .line 65
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->ICY_METADATA_HEADERS:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$600(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/icy/IcyHeaders;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;

    .line 65
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->icyHeaders:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/icy/IcyHeaders;

    return-object v0
.end method

.method static synthetic access$602(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/icy/IcyHeaders;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/icy/IcyHeaders;
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;
    .param p1, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/icy/IcyHeaders;

    .line 65
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->icyHeaders:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/icy/IcyHeaders;

    return-object p1
.end method

.method static synthetic access$700()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 1

    .line 65
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->ICY_FORMAT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    return-object v0
.end method

.method static synthetic access$800(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;)J
    .locals 2
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;

    .line 65
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->continueLoadingCheckIntervalBytes:J

    return-wide v0
.end method

.method static synthetic access$900(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;)Ljava/lang/Runnable;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;

    .line 65
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->onContinueLoadingRequestedRunnable:Ljava/lang/Runnable;

    return-object v0
.end method

.method private configureRetry(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;I)Z
    .locals 7
    .param p1, "loadable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;
    .param p2, "currentExtractedSampleCount"    # I

    .line 795
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->length:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    if-nez v0, :cond_3

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    .line 796
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;->getDurationUs()J

    move-result-wide v2

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v2, v4

    if-eqz v0, :cond_0

    goto :goto_1

    .line 801
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->prepared:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->suppressRead()Z

    move-result v0

    if-nez v0, :cond_1

    .line 811
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->pendingDeferredRetry:Z

    .line 812
    return v2

    .line 818
    :cond_1
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->prepared:Z

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->notifyDiscontinuity:Z

    .line 819
    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->lastSeekPositionUs:J

    .line 820
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->extractedSamplesCountAtStartOfLoad:I

    .line 821
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v5, v0

    :goto_0
    if-ge v2, v5, :cond_2

    aget-object v6, v0, v2

    .line 822
    .local v6, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->reset()V

    .line 821
    .end local v6    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 824
    :cond_2
    invoke-static {p1, v3, v4, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;JJ)V

    .line 825
    return v1

    .line 799
    :cond_3
    :goto_1
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->extractedSamplesCountAtStartOfLoad:I

    .line 800
    return v1
.end method

.method private copyLengthFromLoader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)V
    .locals 4
    .param p1, "loadable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;

    .line 748
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->length:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 749
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->length:J

    .line 751
    :cond_0
    return-void
.end method

.method private static createIcyMetadataHeaders()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1156
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1157
    .local v0, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v1, "Icy-MetaData"

    const-string v2, "1"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1160
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    return-object v1
.end method

.method private getExtractedSamplesCount()I
    .locals 6

    .line 853
    const/4 v0, 0x0

    .line 854
    .local v0, "extractedSamplesCount":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 855
    .local v4, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getWriteIndex()I

    move-result v5

    add-int/2addr v0, v5

    .line 854
    .end local v4    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 857
    :cond_0
    return v0
.end method

.method private getLargestQueuedTimestampUs()J
    .locals 8

    .line 861
    const-wide/high16 v0, -0x8000000000000000L

    .line 862
    .local v0, "largestQueuedTimestampUs":J
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    .line 863
    .local v5, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    nop

    .line 864
    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getLargestQueuedTimestampUs()J

    move-result-wide v6

    .line 863
    invoke-static {v0, v1, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 862
    .end local v5    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 866
    :cond_0
    return-wide v0
.end method

.method private getPreparedState()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;
    .locals 1

    .line 744
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->preparedState:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;

    return-object v0
.end method

.method private isPendingReset()Z
    .locals 4

    .line 870
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->pendingResetPositionUs:J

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

.method private maybeFinishPrepare()V
    .locals 15

    .line 695
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    .line 696
    .local v0, "seekMap":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->released:Z

    if-nez v1, :cond_c

    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->prepared:Z

    if-nez v1, :cond_c

    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueuesBuilt:Z

    if-eqz v1, :cond_c

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 699
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, v1, v4

    .line 700
    .local v5, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getUpstreamFormat()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v6

    if-nez v6, :cond_1

    .line 701
    return-void

    .line 699
    .end local v5    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 704
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadCondition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ConditionVariable;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ConditionVariable;->close()Z

    .line 705
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v1, v1

    .line 706
    .local v1, "trackCount":I
    new-array v2, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    .line 707
    .local v2, "trackArray":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    new-array v4, v1, [Z

    .line 708
    .local v4, "trackIsAudioVideoFlags":[Z
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;->getDurationUs()J

    move-result-wide v5

    iput-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->durationUs:J

    .line 709
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1
    const/4 v6, 0x1

    if-ge v5, v1, :cond_9

    .line 710
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aget-object v7, v7, v5

    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getUpstreamFormat()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v7

    .line 711
    .local v7, "trackFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget-object v8, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 712
    .local v8, "mimeType":Ljava/lang/String;
    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->isAudio(Ljava/lang/String;)Z

    move-result v9

    .line 713
    .local v9, "isAudio":Z
    if-nez v9, :cond_4

    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->isVideo(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_3

    goto :goto_2

    :cond_3
    move v10, v3

    goto :goto_3

    :cond_4
    :goto_2
    move v10, v6

    .line 714
    .local v10, "isAudioVideo":Z
    :goto_3
    aput-boolean v10, v4, v5

    .line 715
    iget-boolean v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->haveAudioVideoTracks:Z

    or-int/2addr v11, v10

    iput-boolean v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->haveAudioVideoTracks:Z

    .line 716
    iget-object v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->icyHeaders:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/icy/IcyHeaders;

    .line 717
    .local v11, "icyHeaders":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/icy/IcyHeaders;
    if-eqz v11, :cond_8

    .line 718
    if-nez v9, :cond_5

    iget-object v12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueueTrackIds:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;

    aget-object v12, v12, v5

    iget-boolean v12, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;->isIcyTrack:Z

    if-eqz v12, :cond_7

    .line 719
    :cond_5
    iget-object v12, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 720
    .local v12, "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    nop

    .line 722
    if-nez v12, :cond_6

    .line 723
    new-instance v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    new-array v14, v6, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    aput-object v11, v14, v3

    invoke-direct {v13, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;)V

    goto :goto_4

    .line 724
    :cond_6
    new-array v13, v6, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    aput-object v11, v13, v3

    invoke-virtual {v12, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->copyWithAppendedEntries([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v13

    .line 721
    :goto_4
    invoke-virtual {v7, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->copyWithMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v7

    .line 726
    .end local v12    # "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    :cond_7
    if-eqz v9, :cond_8

    iget v12, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    const/4 v13, -0x1

    if-ne v12, v13, :cond_8

    iget v12, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/icy/IcyHeaders;->bitrate:I

    if-eq v12, v13, :cond_8

    .line 729
    iget v12, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/icy/IcyHeaders;->bitrate:I

    invoke-virtual {v7, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->copyWithBitrate(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v7

    .line 732
    :cond_8
    new-instance v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    new-array v6, v6, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    aput-object v7, v6, v3

    invoke-direct {v12, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    aput-object v12, v2, v5

    .line 709
    .end local v7    # "trackFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v8    # "mimeType":Ljava/lang/String;
    .end local v9    # "isAudio":Z
    .end local v10    # "isAudioVideo":Z
    .end local v11    # "icyHeaders":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/icy/IcyHeaders;
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 734
    .end local v5    # "i":I
    :cond_9
    iget-wide v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->length:J

    const-wide/16 v9, -0x1

    cmp-long v5, v7, v9

    if-nez v5, :cond_a

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;->getDurationUs()J

    move-result-wide v7

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v5, v7, v9

    if-nez v5, :cond_a

    move v3, v6

    :cond_a
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->isLive:Z

    .line 735
    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->isLive:Z

    if-eqz v3, :cond_b

    const/4 v3, 0x7

    goto :goto_5

    :cond_b
    move v3, v6

    :goto_5
    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->dataType:I

    .line 736
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;

    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    invoke-direct {v5, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)V

    invoke-direct {v3, v0, v5, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;[Z)V

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->preparedState:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;

    .line 738
    iput-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->prepared:Z

    .line 739
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$Listener;

    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->durationUs:J

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;->isSeekable()Z

    move-result v7

    iget-boolean v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->isLive:Z

    invoke-interface {v3, v5, v6, v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$Listener;->onSourceInfoRefreshed(JZZ)V

    .line 740
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-interface {v3, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onPrepared(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    .line 741
    return-void

    .line 697
    .end local v1    # "trackCount":I
    .end local v2    # "trackArray":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .end local v4    # "trackIsAudioVideoFlags":[Z
    :cond_c
    :goto_6
    return-void
.end method

.method private maybeNotifyDownstreamFormat(I)V
    .locals 11
    .param p1, "track"    # I

    .line 505
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->getPreparedState()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;

    move-result-object v0

    .line 506
    .local v0, "preparedState":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;->trackNotifiedDownstreamFormats:[Z

    .line 507
    .local v1, "trackNotifiedDownstreamFormats":[Z
    aget-boolean v2, v1, p1

    if-nez v2, :cond_0

    .line 508
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;->tracks:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    invoke-virtual {v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v6

    .line 509
    .local v6, "trackFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    iget-object v2, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 510
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->getTrackType(Ljava/lang/String;)I

    move-result v5

    iget-wide v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->lastSeekPositionUs:J

    .line 509
    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v4 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->downstreamFormatChanged(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;J)V

    .line 515
    const/4 v2, 0x1

    aput-boolean v2, v1, p1

    .line 517
    .end local v6    # "trackFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :cond_0
    return-void
.end method

.method private maybeStartDeferredRetry(I)V
    .locals 5
    .param p1, "track"    # I

    .line 520
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->getPreparedState()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;

    move-result-object v0

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;->trackIsAudioVideoFlags:[Z

    .line 521
    .local v0, "trackIsAudioVideoFlags":[Z
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->pendingDeferredRetry:Z

    if-eqz v1, :cond_2

    aget-boolean v1, v0, p1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aget-object v1, v1, p1

    .line 523
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->isReady(Z)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 526
    :cond_0
    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->pendingResetPositionUs:J

    .line 527
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->pendingDeferredRetry:Z

    .line 528
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->notifyDiscontinuity:Z

    .line 529
    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->lastSeekPositionUs:J

    .line 530
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->extractedSamplesCountAtStartOfLoad:I

    .line 531
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v3, v1

    :goto_0
    if-ge v2, v3, :cond_1

    aget-object v4, v1, v2

    .line 532
    .local v4, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->reset()V

    .line 531
    .end local v4    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 534
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-interface {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    .line 535
    return-void

    .line 524
    :cond_2
    :goto_1
    return-void
.end method

.method private prepareTrackOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    .locals 5
    .param p1, "id"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;

    .line 676
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v0, v0

    .line 677
    .local v0, "trackCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_1

    .line 678
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueueTrackIds:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;

    aget-object v2, v2, v1

    invoke-virtual {p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 679
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aget-object v2, v2, v1

    return-object v2

    .line 677
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 682
    .end local v1    # "i":I
    :cond_1
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    invoke-direct {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)V

    .line 683
    .local v1, "trackOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->setUpstreamFormatChangeListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$UpstreamFormatChangedListener;)V

    .line 685
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueueTrackIds:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;

    add-int/lit8 v3, v0, 0x1

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;

    .line 686
    .local v2, "sampleQueueTrackIds":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;
    aput-object p1, v2, v0

    .line 687
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNullTypeArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueueTrackIds:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;

    .line 688
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    add-int/lit8 v4, v0, 0x1

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    .line 689
    .local v3, "sampleQueues":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    aput-object v1, v3, v0

    .line 690
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNullTypeArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    iput-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    .line 691
    return-object v1
.end method

.method private seekInsideBufferUs([ZJ)Z
    .locals 6
    .param p1, "trackIsAudioVideoFlags"    # [Z
    .param p2, "positionUs"    # J

    .line 837
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v0, v0

    .line 838
    .local v0, "trackCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_2

    .line 839
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aget-object v2, v2, v1

    .line 840
    .local v2, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    const/4 v3, 0x0

    invoke-virtual {v2, p2, p3, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->seekTo(JZ)Z

    move-result v4

    .line 845
    .local v4, "seekInsideQueue":Z
    if-nez v4, :cond_1

    aget-boolean v5, p1, v1

    if-nez v5, :cond_0

    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->haveAudioVideoTracks:Z

    if-nez v5, :cond_1

    .line 846
    :cond_0
    return v3

    .line 838
    .end local v2    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    .end local v4    # "seekInsideQueue":Z
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 849
    .end local v1    # "i":I
    :cond_2
    const/4 v1, 0x1

    return v1
.end method

.method private startLoading()V
    .locals 17

    .line 754
    move-object/from16 v1, p0

    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;

    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->uri:Landroid/net/Uri;

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->extractorHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;

    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadCondition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ConditionVariable;

    move-object/from16 v5, p0

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ConditionVariable;)V

    .line 757
    .local v0, "loadable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;
    iget-boolean v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->prepared:Z

    if-eqz v2, :cond_1

    .line 758
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->getPreparedState()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;

    move-result-object v2

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    .line 759
    .local v2, "seekMap":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->isPendingReset()Z

    move-result v3

    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 760
    iget-wide v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->durationUs:J

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v3, v3, v5

    if-eqz v3, :cond_0

    iget-wide v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->pendingResetPositionUs:J

    iget-wide v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->durationUs:J

    cmp-long v3, v3, v7

    if-lez v3, :cond_0

    .line 761
    const/4 v3, 0x1

    iput-boolean v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadingFinished:Z

    .line 762
    iput-wide v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->pendingResetPositionUs:J

    .line 763
    return-void

    .line 765
    :cond_0
    iget-wide v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->pendingResetPositionUs:J

    .line 766
    invoke-interface {v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;->getSeekPoints(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;

    move-result-object v3

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;->first:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;

    iget-wide v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;->position:J

    iget-wide v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->pendingResetPositionUs:J

    .line 765
    invoke-static {v0, v3, v4, v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;JJ)V

    .line 767
    iput-wide v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->pendingResetPositionUs:J

    .line 769
    .end local v2    # "seekMap":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;
    :cond_1
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->getExtractedSamplesCount()I

    move-result v2

    iput v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->extractedSamplesCountAtStartOfLoad:I

    .line 770
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    iget v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->dataType:I

    .line 772
    invoke-interface {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;->getMinimumLoadableRetryCount(I)I

    move-result v3

    .line 771
    invoke-virtual {v2, v0, v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->startLoading(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;I)J

    move-result-wide v15

    .line 773
    .local v15, "elapsedRealtimeMs":J
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    .line 774
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    move-result-object v5

    .line 780
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)J

    move-result-wide v11

    iget-wide v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->durationUs:J

    .line 773
    const/4 v6, 0x1

    const/4 v7, -0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v4 .. v16}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->loadStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJ)V

    .line 783
    return-void
.end method

.method private suppressRead()Z
    .locals 1

    .line 538
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->notifyDiscontinuity:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->isPendingReset()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method


# virtual methods
.method public continueLoading(J)Z
    .locals 2
    .param p1, "playbackPositionUs"    # J

    .line 340
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadingFinished:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    .line 341
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->hasFatalError()Z

    move-result v0

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->pendingDeferredRetry:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->prepared:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->enabledTrackCount:I

    if-nez v0, :cond_0

    goto :goto_0

    .line 346
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadCondition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ConditionVariable;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ConditionVariable;->open()Z

    move-result v0

    .line 347
    .local v0, "continuedLoading":Z
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->isLoading()Z

    move-result v1

    if-nez v1, :cond_1

    .line 348
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->startLoading()V

    .line 349
    const/4 v0, 0x1

    .line 351
    :cond_1
    return v0

    .line 344
    .end local v0    # "continuedLoading":Z
    :cond_2
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public discardBuffer(JZ)V
    .locals 5
    .param p1, "positionUs"    # J
    .param p3, "toKeyframe"    # Z

    .line 323
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->isPendingReset()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 324
    return-void

    .line 326
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->getPreparedState()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;

    move-result-object v0

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;->trackEnabledStates:[Z

    .line 327
    .local v0, "trackEnabledStates":[Z
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v1, v1

    .line 328
    .local v1, "trackCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_1

    .line 329
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aget-object v3, v3, v2

    aget-boolean v4, v0, v2

    invoke-virtual {v3, p1, p2, p3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->discardTo(JZZ)V

    .line 328
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 331
    .end local v2    # "i":I
    :cond_1
    return-void
.end method

.method public endTracks()V
    .locals 2

    .line 650
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueuesBuilt:Z

    .line 651
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->maybeFinishPrepareRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 652
    return-void
.end method

.method public getAdjustedSeekPositionUs(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)J
    .locals 10
    .param p1, "positionUs"    # J
    .param p3, "seekParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 443
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->getPreparedState()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;

    move-result-object v0

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    .line 444
    .local v0, "seekMap":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;->isSeekable()Z

    move-result v1

    if-nez v1, :cond_0

    .line 446
    const-wide/16 v1, 0x0

    return-wide v1

    .line 448
    :cond_0
    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;->getSeekPoints(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;

    move-result-object v1

    .line 449
    .local v1, "seekPoints":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;->first:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;

    iget-wide v6, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;->timeUs:J

    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;->second:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;

    iget-wide v8, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;->timeUs:J

    move-wide v3, p1

    move-object v5, p3

    .end local p1    # "positionUs":J
    .end local p3    # "seekParameters":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;
    .local v3, "positionUs":J
    .local v5, "seekParameters":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;
    invoke-static/range {v3 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->resolveSeekPositionUs(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public getBufferedPositionUs()J
    .locals 9

    .line 380
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->getPreparedState()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;

    move-result-object v0

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;->trackIsAudioVideoFlags:[Z

    .line 381
    .local v0, "trackIsAudioVideoFlags":[Z
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadingFinished:Z

    const-wide/high16 v2, -0x8000000000000000L

    if-eqz v1, :cond_0

    .line 382
    return-wide v2

    .line 383
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->isPendingReset()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 384
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->pendingResetPositionUs:J

    return-wide v1

    .line 386
    :cond_1
    const-wide v4, 0x7fffffffffffffffL

    .line 387
    .local v4, "largestQueuedTimestampUs":J
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->haveAudioVideoTracks:Z

    if-eqz v1, :cond_3

    .line 389
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v1, v1

    .line 390
    .local v1, "trackCount":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    if-ge v6, v1, :cond_3

    .line 391
    aget-boolean v7, v0, v6

    if-eqz v7, :cond_2

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aget-object v7, v7, v6

    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->isLastSampleQueued()Z

    move-result v7

    if-nez v7, :cond_2

    .line 392
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aget-object v7, v7, v6

    .line 393
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getLargestQueuedTimestampUs()J

    move-result-wide v7

    .line 392
    invoke-static {v4, v5, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    .line 390
    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 397
    .end local v1    # "trackCount":I
    .end local v6    # "i":I
    :cond_3
    const-wide v6, 0x7fffffffffffffffL

    cmp-long v1, v4, v6

    if-nez v1, :cond_4

    .line 398
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->getLargestQueuedTimestampUs()J

    move-result-wide v4

    .line 400
    :cond_4
    cmp-long v1, v4, v2

    if-nez v1, :cond_5

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->lastSeekPositionUs:J

    goto :goto_1

    .line 401
    :cond_5
    move-wide v1, v4

    .line 400
    :goto_1
    return-wide v1
.end method

.method public getNextLoadPositionUs()J
    .locals 2

    .line 361
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->enabledTrackCount:I

    if-nez v0, :cond_0

    const-wide/high16 v0, -0x8000000000000000L

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->getBufferedPositionUs()J

    move-result-wide v0

    :goto_0
    return-wide v0
.end method

.method public getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .locals 1

    .line 242
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->getPreparedState()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;

    move-result-object v0

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;->tracks:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    return-object v0
.end method

.method icyTrack()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    .locals 3

    .line 663
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;-><init>(IZ)V

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->prepareTrackOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move-result-object v0

    return-object v0
.end method

.method public isLoading()Z
    .locals 1

    .line 356
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadCondition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ConditionVariable;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ConditionVariable;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method isReady(I)Z
    .locals 2
    .param p1, "track"    # I

    .line 456
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->suppressRead()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aget-object v0, v0, p1

    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadingFinished:Z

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

.method synthetic lambda$new$0$org-mozilla-thirdparty-com-google-android-exoplayer2-source-ProgressiveMediaPeriod()V
    .locals 1

    .line 187
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->released:Z

    if-nez v0, :cond_0

    .line 188
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    .line 189
    invoke-interface {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    .line 191
    :cond_0
    return-void
.end method

.method maybeThrowError()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 465
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->dataType:I

    invoke-interface {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;->getMinimumLoadableRetryCount(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->maybeThrowError(I)V

    .line 466
    return-void
.end method

.method maybeThrowError(I)V
    .locals 1
    .param p1, "sampleQueueIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 460
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->maybeThrowError()V

    .line 461
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->maybeThrowError()V

    .line 462
    return-void
.end method

.method public maybeThrowPrepareError()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 234
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->maybeThrowError()V

    .line 235
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadingFinished:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->prepared:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 236
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v1, "Loading finished before preparation is complete."

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 238
    :cond_1
    :goto_0
    return-void
.end method

.method public onLoadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;JJZ)V
    .locals 20
    .param p1, "loadable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;
    .param p2, "elapsedRealtimeMs"    # J
    .param p4, "loadDurationMs"    # J
    .param p6, "released"    # Z

    .line 575
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    .line 576
    invoke-static/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    move-result-object v2

    .line 577
    invoke-static/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    move-result-object v3

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getLastOpenedUri()Landroid/net/Uri;

    move-result-object v3

    .line 578
    invoke-static/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    move-result-object v4

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getLastResponseHeaders()Ljava/util/Map;

    move-result-object v4

    .line 584
    invoke-static/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)J

    move-result-wide v10

    iget-wide v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->durationUs:J

    .line 588
    invoke-static/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    move-result-object v5

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getBytesRead()J

    move-result-wide v18

    .line 575
    const/4 v5, 0x1

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-wide/from16 v14, p2

    move-wide/from16 v16, p4

    invoke-virtual/range {v1 .. v19}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->loadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Landroid/net/Uri;Ljava/util/Map;IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJ)V

    .line 589
    if-nez p6, :cond_1

    .line 590
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->copyLengthFromLoader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)V

    .line 591
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 592
    .local v4, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->reset()V

    .line 591
    .end local v4    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 594
    :cond_0
    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->enabledTrackCount:I

    if-lez v1, :cond_1

    .line 595
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-interface {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    .line 598
    :cond_1
    return-void
.end method

.method public bridge synthetic onLoadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;JJZ)V
    .locals 7

    .line 65
    move-object v1, p1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->onLoadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;JJZ)V

    return-void
.end method

.method public onLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;JJ)V
    .locals 27
    .param p1, "loadable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;
    .param p2, "elapsedRealtimeMs"    # J
    .param p4, "loadDurationMs"    # J

    .line 546
    move-object/from16 v0, p0

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->durationUs:J

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v1, v3

    if-nez v1, :cond_1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    if-eqz v1, :cond_1

    .line 547
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;->isSeekable()Z

    move-result v1

    .line 548
    .local v1, "isSeekable":Z
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->getLargestQueuedTimestampUs()J

    move-result-wide v2

    .line 549
    .local v2, "largestQueuedTimestampUs":J
    const-wide/high16 v4, -0x8000000000000000L

    cmp-long v4, v2, v4

    if-nez v4, :cond_0

    const-wide/16 v4, 0x0

    goto :goto_0

    .line 550
    :cond_0
    const-wide/16 v4, 0x2710

    add-long/2addr v4, v2

    :goto_0
    iput-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->durationUs:J

    .line 551
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$Listener;

    iget-wide v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->durationUs:J

    iget-boolean v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->isLive:Z

    invoke-interface {v4, v5, v6, v1, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$Listener;->onSourceInfoRefreshed(JZZ)V

    .line 553
    .end local v1    # "isSeekable":Z
    .end local v2    # "largestQueuedTimestampUs":J
    :cond_1
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    .line 554
    invoke-static/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    move-result-object v9

    .line 555
    invoke-static/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getLastOpenedUri()Landroid/net/Uri;

    move-result-object v10

    .line 556
    invoke-static/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getLastResponseHeaders()Ljava/util/Map;

    move-result-object v11

    .line 562
    invoke-static/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)J

    move-result-wide v17

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->durationUs:J

    .line 566
    invoke-static/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    move-result-object v3

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getBytesRead()J

    move-result-wide v25

    .line 553
    const/4 v12, 0x1

    const/4 v13, -0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-wide/from16 v21, p2

    move-wide/from16 v23, p4

    move-wide/from16 v19, v1

    invoke-virtual/range {v8 .. v26}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->loadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Landroid/net/Uri;Ljava/util/Map;IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJ)V

    .line 567
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->copyLengthFromLoader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)V

    .line 568
    const/4 v1, 0x1

    iput-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadingFinished:Z

    .line 569
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-interface {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    .line 570
    return-void
.end method

.method public bridge synthetic onLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;JJ)V
    .locals 6

    .line 65
    move-object v1, p1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->onLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;JJ)V

    return-void
.end method

.method public onLoadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;JJLjava/io/IOException;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    .locals 25
    .param p1, "loadable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;
    .param p2, "elapsedRealtimeMs"    # J
    .param p4, "loadDurationMs"    # J
    .param p6, "error"    # Ljava/io/IOException;
    .param p7, "errorCount"    # I

    .line 607
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->copyLengthFromLoader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)V

    .line 609
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->dataType:I

    .line 610
    move-wide/from16 v3, p4

    move-object/from16 v5, p6

    move/from16 v6, p7

    invoke-interface/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;->getRetryDelayMsFor(IJLjava/io/IOException;I)J

    move-result-wide v1

    .line 611
    .local v1, "retryDelayMs":J
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v3, v1, v3

    const/4 v4, 0x1

    if-nez v3, :cond_0

    .line 612
    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->DONT_RETRY_FATAL:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    move-object/from16 v6, p1

    move-object/from16 v24, v3

    .local v3, "loadErrorAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    goto :goto_2

    .line 614
    .end local v3    # "loadErrorAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    :cond_0
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->getExtractedSamplesCount()I

    move-result v3

    .line 615
    .local v3, "extractedSamplesCount":I
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->extractedSamplesCountAtStartOfLoad:I

    if-le v3, v5, :cond_1

    move v5, v4

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    .line 617
    .local v5, "madeProgress":Z
    :goto_0
    move-object/from16 v6, p1

    invoke-direct {v0, v6, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->configureRetry(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;I)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 618
    invoke-static {v5, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->createRetryAction(ZJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    move-result-object v7

    goto :goto_1

    .line 619
    :cond_2
    sget-object v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->DONT_RETRY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    :goto_1
    move-object/from16 v24, v7

    .line 622
    .end local v3    # "extractedSamplesCount":I
    .end local v5    # "madeProgress":Z
    .local v24, "loadErrorAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    :goto_2
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    .line 623
    move v5, v4

    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    move-result-object v4

    .line 624
    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    move-result-object v7

    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getLastOpenedUri()Landroid/net/Uri;

    move-result-object v7

    .line 625
    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    move-result-object v8

    invoke-virtual {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getLastResponseHeaders()Ljava/util/Map;

    move-result-object v8

    .line 631
    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)J

    move-result-wide v12

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->durationUs:J

    .line 635
    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    move-result-object v9

    invoke-virtual {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getBytesRead()J

    move-result-wide v20

    .line 637
    invoke-virtual/range {v24 .. v24}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;->isRetry()Z

    move-result v9

    .line 622
    xor-int/lit8 v23, v9, 0x1

    move-object v5, v7

    const/4 v7, 0x1

    move-object v6, v8

    const/4 v8, -0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-wide/from16 v16, p2

    move-wide/from16 v18, p4

    move-object/from16 v22, p6

    invoke-virtual/range {v3 .. v23}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->loadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Landroid/net/Uri;Ljava/util/Map;IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJLjava/io/IOException;Z)V

    .line 638
    return-object v24
.end method

.method public bridge synthetic onLoadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;JJLjava/io/IOException;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    .locals 8

    .line 65
    move-object v1, p1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    move-object v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->onLoadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractingLoadable;JJLjava/io/IOException;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    move-result-object p1

    return-object p1
.end method

.method public onLoaderReleased()V
    .locals 4

    .line 219
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 220
    .local v3, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->release()V

    .line 219
    .end local v3    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 222
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->extractorHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;->release()V

    .line 223
    return-void
.end method

.method public onUpstreamFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 2
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 670
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->maybeFinishPrepareRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 671
    return-void
.end method

.method public prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;J)V
    .locals 1
    .param p1, "callback"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;
    .param p2, "positionUs"    # J

    .line 227
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    .line 228
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadCondition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ConditionVariable;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ConditionVariable;->open()Z

    .line 229
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->startLoading()V

    .line 230
    return-void
.end method

.method readData(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I
    .locals 9
    .param p1, "sampleQueueIndex"    # I
    .param p2, "formatHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .param p3, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .param p4, "formatRequired"    # Z

    .line 473
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->suppressRead()Z

    move-result v0

    const/4 v1, -0x3

    if-eqz v0, :cond_0

    .line 474
    return v1

    .line 476
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->maybeNotifyDownstreamFormat(I)V

    .line 477
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aget-object v2, v0, p1

    iget-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadingFinished:Z

    iget-wide v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->lastSeekPositionUs:J

    .line 478
    move-object v3, p2

    move-object v4, p3

    move v5, p4

    .end local p2    # "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .end local p3    # "buffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .end local p4    # "formatRequired":Z
    .local v3, "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .local v4, "buffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .local v5, "formatRequired":Z
    invoke-virtual/range {v2 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;ZZJ)I

    move-result p2

    .line 480
    .local p2, "result":I
    if-ne p2, v1, :cond_1

    .line 481
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->maybeStartDeferredRetry(I)V

    .line 483
    :cond_1
    return p2
.end method

.method public readDiscontinuity()J
    .locals 2

    .line 366
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->notifiedReadingStarted:Z

    if-nez v0, :cond_0

    .line 367
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->readingStarted()V

    .line 368
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->notifiedReadingStarted:Z

    .line 370
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->notifyDiscontinuity:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadingFinished:Z

    if-nez v0, :cond_1

    .line 371
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->getExtractedSamplesCount()I

    move-result v0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->extractedSamplesCountAtStartOfLoad:I

    if-le v0, v1, :cond_2

    .line 372
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->notifyDiscontinuity:Z

    .line 373
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->lastSeekPositionUs:J

    return-wide v0

    .line 375
    :cond_2
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0
.end method

.method public reevaluateBuffer(J)V
    .locals 0
    .param p1, "positionUs"    # J

    .line 336
    return-void
.end method

.method public release()V
    .locals 4

    .line 203
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->prepared:Z

    if-eqz v0, :cond_0

    .line 206
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 207
    .local v3, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->preRelease()V

    .line 206
    .end local v3    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 210
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->release(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$ReleaseCallback;)V

    .line 211
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 212
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    .line 213
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->released:Z

    .line 214
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->mediaPeriodReleased()V

    .line 215
    return-void
.end method

.method public seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V
    .locals 3
    .param p1, "seekMap"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    .line 656
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->icyHeaders:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/icy/IcyHeaders;

    if-nez v0, :cond_0

    move-object v0, p1

    goto :goto_0

    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$Unseekable;

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$Unseekable;-><init>(J)V

    :goto_0
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    .line 657
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->maybeFinishPrepareRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 658
    return-void
.end method

.method public seekToUs(J)J
    .locals 7
    .param p1, "positionUs"    # J

    .line 406
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->getPreparedState()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;

    move-result-object v0

    .line 407
    .local v0, "preparedState":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    .line 408
    .local v1, "seekMap":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;->trackIsAudioVideoFlags:[Z

    .line 410
    .local v2, "trackIsAudioVideoFlags":[Z
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;->isSeekable()Z

    move-result v3

    if-eqz v3, :cond_0

    move-wide v3, p1

    goto :goto_0

    :cond_0
    const-wide/16 v3, 0x0

    .line 412
    .end local p1    # "positionUs":J
    .local v3, "positionUs":J
    :goto_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->notifyDiscontinuity:Z

    .line 413
    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->lastSeekPositionUs:J

    .line 414
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->isPendingReset()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 416
    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->pendingResetPositionUs:J

    .line 417
    return-wide v3

    .line 421
    :cond_1
    iget p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->dataType:I

    const/4 v5, 0x7

    if-eq p2, v5, :cond_2

    .line 422
    invoke-direct {p0, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->seekInsideBufferUs([ZJ)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 423
    return-wide v3

    .line 427
    :cond_2
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->pendingDeferredRetry:Z

    .line 428
    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->pendingResetPositionUs:J

    .line 429
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadingFinished:Z

    .line 430
    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->isLoading()Z

    move-result p2

    .line 433
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    .line 430
    if-eqz p2, :cond_3

    .line 431
    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->cancelLoading()V

    goto :goto_2

    .line 433
    :cond_3
    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->clearFatalError()V

    .line 434
    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    array-length v5, p2

    :goto_1
    if-ge p1, v5, :cond_4

    aget-object v6, p2, p1

    .line 435
    .local v6, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->reset()V

    .line 434
    .end local v6    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 438
    :cond_4
    :goto_2
    return-wide v3
.end method

.method public selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;[Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;[ZJ)J
    .locals 17
    .param p1, "selections"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .param p2, "mayRetainStreamFlags"    # [Z
    .param p3, "streams"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    .param p4, "streamResetFlags"    # [Z
    .param p5, "positionUs"    # J

    .line 252
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-wide/from16 v3, p5

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->getPreparedState()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;

    move-result-object v5

    .line 253
    .local v5, "preparedState":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;
    iget-object v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;->tracks:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 254
    .local v6, "tracks":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    iget-object v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;->trackEnabledStates:[Z

    .line 255
    .local v7, "trackEnabledStates":[Z
    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->enabledTrackCount:I

    .line 257
    .local v8, "oldEnabledTrackCount":I
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_0
    array-length v10, v1

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-ge v9, v10, :cond_2

    .line 258
    aget-object v10, v2, v9

    if-eqz v10, :cond_1

    aget-object v10, v1, v9

    if-eqz v10, :cond_0

    aget-boolean v10, p2, v9

    if-nez v10, :cond_1

    .line 259
    :cond_0
    aget-object v10, v2, v9

    check-cast v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$SampleStreamImpl;

    invoke-static {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$SampleStreamImpl;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$SampleStreamImpl;)I

    move-result v10

    .line 260
    .local v10, "track":I
    aget-boolean v13, v7, v10

    invoke-static {v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 261
    iget v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->enabledTrackCount:I

    sub-int/2addr v13, v12

    iput v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->enabledTrackCount:I

    .line 262
    aput-boolean v11, v7, v10

    .line 263
    const/4 v11, 0x0

    aput-object v11, v2, v9

    .line 257
    .end local v10    # "track":I
    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 268
    .end local v9    # "i":I
    :cond_2
    iget-boolean v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->seenFirstTrackSelection:Z

    if-eqz v9, :cond_3

    if-nez v8, :cond_4

    goto :goto_1

    :cond_3
    const-wide/16 v9, 0x0

    cmp-long v9, v3, v9

    if-eqz v9, :cond_4

    :goto_1
    move v9, v12

    goto :goto_2

    :cond_4
    move v9, v11

    .line 270
    .local v9, "seekRequired":Z
    :goto_2
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_3
    array-length v13, v1

    if-ge v10, v13, :cond_9

    .line 271
    aget-object v13, v2, v10

    if-nez v13, :cond_8

    aget-object v13, v1, v10

    if-eqz v13, :cond_8

    .line 272
    aget-object v13, v1, v10

    .line 273
    .local v13, "selection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    invoke-interface {v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->length()I

    move-result v14

    if-ne v14, v12, :cond_5

    move v14, v12

    goto :goto_4

    :cond_5
    move v14, v11

    :goto_4
    invoke-static {v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 274
    invoke-interface {v13, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getIndexInTrackGroup(I)I

    move-result v14

    if-nez v14, :cond_6

    move v14, v12

    goto :goto_5

    :cond_6
    move v14, v11

    :goto_5
    invoke-static {v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 275
    invoke-interface {v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getTrackGroup()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v14

    invoke-virtual {v6, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->indexOf(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)I

    move-result v14

    .line 276
    .local v14, "track":I
    aget-boolean v15, v7, v14

    xor-int/2addr v15, v12

    invoke-static {v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 277
    iget v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->enabledTrackCount:I

    add-int/2addr v15, v12

    iput v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->enabledTrackCount:I

    .line 278
    aput-boolean v12, v7, v14

    .line 279
    new-instance v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$SampleStreamImpl;

    invoke-direct {v15, v0, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$SampleStreamImpl;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;I)V

    aput-object v15, v2, v10

    .line 280
    aput-boolean v12, p4, v10

    .line 282
    if-nez v9, :cond_8

    .line 283
    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aget-object v15, v15, v14

    .line 288
    .local v15, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    nop

    .line 289
    invoke-virtual {v15, v3, v4, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->seekTo(JZ)Z

    move-result v16

    if-nez v16, :cond_7

    .line 290
    invoke-virtual {v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getReadIndex()I

    move-result v16

    if-eqz v16, :cond_7

    move/from16 v16, v12

    goto :goto_6

    :cond_7
    move/from16 v16, v11

    :goto_6
    move/from16 v9, v16

    .line 270
    .end local v13    # "selection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .end local v14    # "track":I
    .end local v15    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    :cond_8
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 294
    .end local v10    # "i":I
    :cond_9
    iget v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->enabledTrackCount:I

    if-nez v10, :cond_c

    .line 295
    iput-boolean v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->pendingDeferredRetry:Z

    .line 296
    iput-boolean v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->notifyDiscontinuity:Z

    .line 297
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->isLoading()Z

    move-result v10

    .line 304
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    .line 297
    if-eqz v10, :cond_b

    .line 299
    array-length v10, v13

    :goto_7
    if-ge v11, v10, :cond_a

    aget-object v14, v13, v11

    .line 300
    .local v14, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->discardToEnd()V

    .line 299
    .end local v14    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v11, v11, 0x1

    goto :goto_7

    .line 302
    :cond_a
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->cancelLoading()V

    goto :goto_a

    .line 304
    :cond_b
    array-length v10, v13

    :goto_8
    if-ge v11, v10, :cond_e

    aget-object v14, v13, v11

    .line 305
    .restart local v14    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    invoke-virtual {v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->reset()V

    .line 304
    .end local v14    # "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    add-int/lit8 v11, v11, 0x1

    goto :goto_8

    .line 308
    :cond_c
    if-eqz v9, :cond_e

    .line 309
    invoke-virtual {v0, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->seekToUs(J)J

    move-result-wide v3

    .line 311
    .end local p5    # "positionUs":J
    .local v3, "positionUs":J
    const/4 v10, 0x0

    .restart local v10    # "i":I
    :goto_9
    array-length v11, v2

    if-ge v10, v11, :cond_e

    .line 312
    aget-object v11, v2, v10

    if-eqz v11, :cond_d

    .line 313
    aput-boolean v12, p4, v10

    .line 311
    :cond_d
    add-int/lit8 v10, v10, 0x1

    goto :goto_9

    .line 317
    .end local v10    # "i":I
    :cond_e
    :goto_a
    iput-boolean v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->seenFirstTrackSelection:Z

    .line 318
    return-wide v3
.end method

.method skipData(IJ)I
    .locals 3
    .param p1, "track"    # I
    .param p2, "positionUs"    # J

    .line 487
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->suppressRead()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 488
    const/4 v0, 0x0

    return v0

    .line 490
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->maybeNotifyDownstreamFormat(I)V

    .line 491
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->sampleQueues:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    aget-object v0, v0, p1

    .line 493
    .local v0, "sampleQueue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->loadingFinished:Z

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getLargestQueuedTimestampUs()J

    move-result-wide v1

    cmp-long v1, p2, v1

    if-lez v1, :cond_1

    .line 494
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->advanceToEnd()I

    move-result v1

    .local v1, "skipCount":I
    goto :goto_0

    .line 496
    .end local v1    # "skipCount":I
    :cond_1
    invoke-virtual {v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->advanceTo(J)I

    move-result v1

    .line 498
    .restart local v1    # "skipCount":I
    :goto_0
    if-nez v1, :cond_2

    .line 499
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->maybeStartDeferredRetry(I)V

    .line 501
    :cond_2
    return v1
.end method

.method public track(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    .locals 2
    .param p1, "id"    # I
    .param p2, "type"    # I

    .line 645
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;-><init>(IZ)V

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->prepareTrackOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$TrackId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move-result-object v0

    return-object v0
.end method
