.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;
.super Ljava/lang/Object;
.source "DownloaderConstructorHelper.java"


# instance fields
.field private final cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

.field private final cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

.field private final offlineCacheDataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;

.field private final onlineCacheDataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;

.field private final priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;)V
    .locals 6
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "upstreamFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

    .line 49
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .end local p1    # "cache":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .end local p2    # "upstreamFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .local v1, "cache":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .local v2, "upstreamFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;)V

    .line 55
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;)V
    .locals 7
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "upstreamFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .param p3, "cacheReadDataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .param p4, "cacheWriteDataSinkFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;
    .param p5, "priorityTaskManager"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    .line 76
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .end local p1    # "cache":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .end local p2    # "upstreamFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .end local p3    # "cacheReadDataSourceFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .end local p4    # "cacheWriteDataSinkFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;
    .end local p5    # "priorityTaskManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;
    .local v1, "cache":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .local v2, "upstreamFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .local v3, "cacheReadDataSourceFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .local v4, "cacheWriteDataSinkFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;
    .local v5, "priorityTaskManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)V

    .line 83
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)V
    .locals 11
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "upstreamFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .param p3, "cacheReadDataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .param p4, "cacheWriteDataSinkFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;
    .param p5, "priorityTaskManager"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;
    .param p6, "cacheKeyFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    .line 105
    move-object/from16 v8, p5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    if-eqz v8, :cond_0

    .line 107
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/PriorityDataSourceFactory;

    const/16 v2, -0x3e8

    invoke-direct {v0, p2, v8, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/PriorityDataSourceFactory;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;I)V

    move-object v2, v0

    .end local p2    # "upstreamFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .local v0, "upstreamFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    goto :goto_0

    .line 106
    .end local v0    # "upstreamFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .restart local p2    # "upstreamFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    :cond_0
    move-object v2, p2

    .line 111
    .end local p2    # "upstreamFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .local v2, "upstreamFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    :goto_0
    if-eqz p3, :cond_1

    .line 112
    move-object v3, p3

    goto :goto_1

    .line 113
    :cond_1
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource$Factory;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource$Factory;-><init>()V

    move-object v3, v0

    :goto_1
    nop

    .line 114
    .local v3, "readDataSourceFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    if-nez p4, :cond_2

    .line 115
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSinkFactory;

    const-wide/32 v4, 0x500000

    invoke-direct {v0, p1, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSinkFactory;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;J)V

    move-object v4, v0

    .end local p4    # "cacheWriteDataSinkFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;
    .local v0, "cacheWriteDataSinkFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;
    goto :goto_2

    .line 114
    .end local v0    # "cacheWriteDataSinkFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;
    .restart local p4    # "cacheWriteDataSinkFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;
    :cond_2
    move-object v4, p4

    .line 118
    .end local p4    # "cacheWriteDataSinkFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;
    .local v4, "cacheWriteDataSinkFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;
    :goto_2
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v1, p1

    move-object/from16 v7, p6

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)V

    move-object v10, v2

    move-object v9, v4

    .end local v2    # "upstreamFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .end local v4    # "cacheWriteDataSinkFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;
    .local v9, "cacheWriteDataSinkFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;
    .local v10, "upstreamFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->onlineCacheDataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;

    .line 127
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DummyDataSource;->FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink$Factory;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->offlineCacheDataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;

    .line 136
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    .line 137
    iput-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    .line 138
    iput-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    .line 139
    return-void
.end method


# virtual methods
.method public createCacheDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;
    .locals 1

    .line 160
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->onlineCacheDataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;->createDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

    move-result-object v0

    return-object v0
.end method

.method public createOfflineCacheDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;
    .locals 1

    .line 168
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->offlineCacheDataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSourceFactory;->createDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

    move-result-object v0

    return-object v0
.end method

.method public getCache()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .locals 1

    .line 143
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    return-object v0
.end method

.method public getCacheKeyFactory()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;
    .locals 1

    .line 148
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->DEFAULT_CACHE_KEY_FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    :goto_0
    return-object v0
.end method

.method public getPriorityTaskManager()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;
    .locals 1

    .line 155
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;->priorityTaskManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    goto :goto_0

    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;-><init>()V

    :goto_0
    return-object v0
.end method
