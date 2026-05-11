.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;
.super Ljava/lang/Object;
.source "SegmentDownloader.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$ProgressNotifier;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<M::",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/FilterableManifest<",
        "TM;>;>",
        "Ljava/lang/Object;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;"
    }
.end annotation


# static fields
.field private static final BUFFER_SIZE_BYTES:I = 0x20000


# instance fields
.field private final cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

.field private final cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

.field private final dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

.field private final isCanceled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final manifestDataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

.field private final offlineDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

.field private final priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

.field private final streamKeys:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/net/Uri;Ljava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;)V
    .locals 1
    .param p1, "manifestUri"    # Landroid/net/Uri;
    .param p3, "constructorHelper"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;",
            ")V"
        }
    .end annotation

    .line 82
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader<TM;>;"
    .local p2, "streamKeys":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->getCompressibleDataSpec(Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->manifestDataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->streamKeys:Ljava/util/ArrayList;

    .line 85
    invoke-virtual {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->getCache()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    .line 86
    invoke-virtual {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->createCacheDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

    .line 87
    invoke-virtual {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->createOfflineCacheDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->offlineDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

    .line 88
    invoke-virtual {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->getCacheKeyFactory()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    .line 89
    invoke-virtual {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->getPriorityTaskManager()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    .line 90
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->isCanceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 91
    return-void
.end method

.method protected static getCompressibleDataSpec(Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .locals 8
    .param p0, "uri"    # Landroid/net/Uri;

    .line 227
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    const/4 v6, 0x0

    const/4 v7, 0x1

    const-wide/16 v2, 0x0

    const-wide/16 v4, -0x1

    move-object v1, p0

    .end local p0    # "uri":Landroid/net/Uri;
    .local v1, "uri":Landroid/net/Uri;
    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;JJLjava/lang/String;I)V

    return-object v0
.end method

.method private removeDataSpec(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V
    .locals 2
    .param p1, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 223
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader<TM;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    invoke-static {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->remove(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)V

    .line 224
    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 2

    .line 174
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader<TM;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->isCanceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 175
    return-void
.end method

.method public final download(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader$ProgressListener;)V
    .locals 23
    .param p1, "progressListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader$ProgressListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 103
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader<TM;>;"
    move-object/from16 v1, p0

    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    const/16 v2, -0x3e8

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;->add(I)V

    .line 106
    :try_start_0
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->manifestDataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    invoke-virtual {v1, v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->getManifest(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/FilterableManifest;

    move-result-object v0

    .line 107
    .local v0, "manifest":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/FilterableManifest;, "TM;"
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->streamKeys:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 108
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->streamKeys:Ljava/util/ArrayList;

    invoke-interface {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/FilterableManifest;->copy(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/FilterableManifest;

    move-object v0, v3

    .line 110
    :cond_0
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->getSegments(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/FilterableManifest;Z)Ljava/util/List;

    move-result-object v3

    .line 113
    .local v3, "segments":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;>;"
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    move v9, v4

    .line 114
    .local v9, "totalSegments":I
    const/4 v4, 0x0

    .line 115
    .local v4, "segmentsDownloaded":I
    const-wide/16 v5, 0x0

    .line 116
    .local v5, "contentLength":J
    const-wide/16 v7, 0x0

    .line 117
    .local v7, "bytesDownloaded":J
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v10

    add-int/lit8 v10, v10, -0x1

    move v12, v4

    move v4, v10

    move-wide v10, v7

    move-wide v7, v5

    .end local v5    # "contentLength":J
    .local v4, "i":I
    .local v7, "contentLength":J
    .local v10, "bytesDownloaded":J
    .local v12, "segmentsDownloaded":I
    :goto_0
    if-ltz v4, :cond_4

    .line 118
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;

    .line 119
    .local v5, "segment":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;
    iget-object v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-object v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    iget-object v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    .line 120
    invoke-static {v6, v13, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->getCached(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)Landroid/util/Pair;

    move-result-object v6

    .line 121
    .local v6, "segmentLengthAndBytesDownloaded":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Long;>;"
    iget-object v13, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v13, Ljava/lang/Long;

    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    .line 122
    .local v13, "segmentLength":J
    iget-object v15, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v15, Ljava/lang/Long;

    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    .line 123
    .local v15, "segmentBytesDownloaded":J
    add-long/2addr v10, v15

    .line 124
    const-wide/16 v17, -0x1

    cmp-long v19, v13, v17

    if-eqz v19, :cond_2

    .line 125
    cmp-long v19, v13, v15

    if-nez v19, :cond_1

    .line 127
    add-int/lit8 v12, v12, 0x1

    .line 128
    invoke-interface {v3, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 130
    :cond_1
    cmp-long v17, v7, v17

    if-eqz v17, :cond_3

    .line 131
    add-long/2addr v7, v13

    goto :goto_1

    .line 134
    :cond_2
    const-wide/16 v7, -0x1

    .line 117
    .end local v5    # "segment":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;
    .end local v6    # "segmentLengthAndBytesDownloaded":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Long;>;"
    .end local v13    # "segmentLength":J
    .end local v15    # "segmentBytesDownloaded":J
    :cond_3
    :goto_1
    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    .line 137
    .end local v4    # "i":I
    :cond_4
    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 140
    const/4 v4, 0x0

    .line 141
    .local v4, "progressNotifier":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$ProgressNotifier;
    if-eqz p1, :cond_5

    .line 142
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$ProgressNotifier;

    move-object/from16 v6, p1

    invoke-direct/range {v5 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$ProgressNotifier;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader$ProgressListener;JIJI)V

    move-object v4, v5

    move-object/from16 v20, v4

    goto :goto_2

    .line 141
    :cond_5
    move-object/from16 v20, v4

    .line 150
    .end local v4    # "progressNotifier":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$ProgressNotifier;
    .local v20, "progressNotifier":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$ProgressNotifier;
    :goto_2
    const/high16 v4, 0x20000

    new-array v4, v4, [B

    move-object/from16 v17, v4

    .line 151
    .local v17, "buffer":[B
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_3
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_7

    .line 152
    nop

    .line 153
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;

    iget-object v13, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-object v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    iget-object v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->isCanceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 152
    const/16 v19, -0x3e8

    const/16 v22, 0x1

    move-object/from16 v21, v2

    move-object/from16 v16, v5

    move-object/from16 v18, v6

    invoke-static/range {v13 .. v22}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->cache(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;[BLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;Ljava/util/concurrent/atomic/AtomicBoolean;Z)V

    .line 163
    if-eqz v20, :cond_6

    .line 164
    invoke-virtual/range {v20 .. v20}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$ProgressNotifier;->onSegmentDownloaded()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 151
    :cond_6
    add-int/lit8 v4, v4, 0x1

    const/16 v2, -0x3e8

    goto :goto_3

    .line 168
    .end local v0    # "manifest":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/FilterableManifest;, "TM;"
    .end local v3    # "segments":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;>;"
    .end local v4    # "i":I
    .end local v7    # "contentLength":J
    .end local v9    # "totalSegments":I
    .end local v10    # "bytesDownloaded":J
    .end local v12    # "segmentsDownloaded":I
    .end local v17    # "buffer":[B
    .end local v20    # "progressNotifier":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$ProgressNotifier;
    :cond_7
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    const/16 v2, -0x3e8

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;->remove(I)V

    .line 169
    nop

    .line 170
    return-void

    .line 168
    :catchall_0
    move-exception v0

    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    const/16 v3, -0x3e8

    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;->remove(I)V

    .line 169
    throw v0
.end method

.method protected abstract getManifest(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/FilterableManifest;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;",
            ")TM;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract getSegments(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/FilterableManifest;Z)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;",
            "TM;Z)",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final remove()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 180
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader<TM;>;"
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->offlineDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->manifestDataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->getManifest(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/FilterableManifest;

    move-result-object v0

    .line 181
    .local v0, "manifest":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/FilterableManifest;, "TM;"
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->offlineDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->getSegments(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/FilterableManifest;Z)Ljava/util/List;

    move-result-object v1

    .line 182
    .local v1, "segments":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 183
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->removeDataSpec(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 182
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .end local v0    # "manifest":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/FilterableManifest;, "TM;"
    .end local v1    # "segments":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;>;"
    .end local v2    # "i":I
    :cond_0
    goto :goto_1

    .line 189
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->manifestDataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->removeDataSpec(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V

    .line 190
    throw v0

    .line 185
    :catch_0
    move-exception v0

    .line 189
    :goto_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->manifestDataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->removeDataSpec(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V

    .line 190
    nop

    .line 191
    return-void
.end method
