.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;
.super Ljava/lang/Object;
.source "CacheDataSource.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$CacheIgnoredReason;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$Flags;
    }
.end annotation


# static fields
.field public static final CACHE_IGNORED_REASON_ERROR:I = 0x0

.field public static final CACHE_IGNORED_REASON_UNSET_LENGTH:I = 0x1

.field private static final CACHE_NOT_IGNORED:I = -0x1

.field public static final FLAG_BLOCK_ON_CACHE:I = 0x1

.field public static final FLAG_IGNORE_CACHE_FOR_UNSET_LENGTH_REQUESTS:I = 0x4

.field public static final FLAG_IGNORE_CACHE_ON_ERROR:I = 0x2

.field private static final MIN_READ_BEFORE_CHECKING_CACHE:J = 0x19000L


# instance fields
.field private actualUri:Landroid/net/Uri;

.field private final blockOnCache:Z

.field private bytesRemaining:J

.field private final cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

.field private final cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

.field private final cacheReadDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

.field private final cacheWriteDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

.field private checkCachePosition:J

.field private currentDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

.field private currentDataSpecLengthUnset:Z

.field private currentHoleSpan:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

.field private currentRequestIgnoresCache:Z

.field private final eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;

.field private flags:I

.field private httpBody:[B

.field private httpMethod:I

.field private httpRequestHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final ignoreCacheForUnsetLengthRequests:Z

.field private final ignoreCacheOnError:Z

.field private key:Ljava/lang/String;

.field private readPosition:J

.field private seenCacheError:Z

.field private totalCachedBytesRead:J

.field private final upstreamDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

.field private uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V
    .locals 1
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "upstream"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 160
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;I)V

    .line 161
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;I)V
    .locals 7
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "upstream"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p3, "flags"    # I

    .line 173
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource;

    invoke-direct {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource;-><init>()V

    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;

    const-wide/32 v0, 0x500000

    invoke-direct {v4, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;J)V

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v5, p3

    .end local p1    # "cache":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .end local p2    # "upstream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .end local p3    # "flags":I
    .local v1, "cache":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .local v2, "upstream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .local v5, "flags":I
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;)V

    .line 180
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;)V
    .locals 8
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "upstream"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p3, "cacheReadDataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p4, "cacheWriteDataSink"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;
    .param p5, "flags"    # I
    .param p6, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;

    .line 203
    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move-object v6, p6

    .end local p1    # "cache":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .end local p2    # "upstream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .end local p3    # "cacheReadDataSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .end local p4    # "cacheWriteDataSink":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;
    .end local p5    # "flags":I
    .end local p6    # "eventListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;
    .local v1, "cache":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .local v2, "upstream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .local v3, "cacheReadDataSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .local v4, "cacheWriteDataSink":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;
    .local v5, "flags":I
    .local v6, "eventListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;
    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)V

    .line 211
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)V
    .locals 3
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "upstream"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p3, "cacheReadDataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p4, "cacheWriteDataSink"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;
    .param p5, "flags"    # I
    .param p6, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;
    .param p7, "cacheKeyFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    .line 235
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 141
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->httpRequestHeaders:Ljava/util/Map;

    .line 236
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    .line 237
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cacheReadDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 238
    nop

    .line 239
    if-eqz p7, :cond_0

    move-object v0, p7

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->DEFAULT_CACHE_KEY_FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    :goto_0
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    .line 240
    and-int/lit8 v0, p5, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    move v0, v2

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->blockOnCache:Z

    .line 241
    and-int/lit8 v0, p5, 0x2

    if-eqz v0, :cond_2

    move v0, v2

    goto :goto_2

    :cond_2
    move v0, v1

    :goto_2
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->ignoreCacheOnError:Z

    .line 242
    and-int/lit8 v0, p5, 0x4

    if-eqz v0, :cond_3

    move v1, v2

    :cond_3
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->ignoreCacheForUnsetLengthRequests:Z

    .line 244
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->upstreamDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 245
    if-eqz p4, :cond_4

    .line 246
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TeeDataSource;

    invoke-direct {v0, p2, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TeeDataSource;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cacheWriteDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    goto :goto_3

    .line 248
    :cond_4
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cacheWriteDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 250
    :goto_3
    iput-object p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;

    .line 251
    return-void
.end method

.method private closeCurrentSource()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 536
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-nez v0, :cond_0

    .line 537
    return-void

    .line 540
    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 542
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 543
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentDataSpecLengthUnset:Z

    .line 544
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentHoleSpan:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    if-eqz v0, :cond_1

    .line 545
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentHoleSpan:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    invoke-interface {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->releaseHoleSpan(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V

    .line 546
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentHoleSpan:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    .line 549
    :cond_1
    return-void

    .line 542
    :catchall_0
    move-exception v2

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 543
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentDataSpecLengthUnset:Z

    .line 544
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentHoleSpan:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    if-eqz v0, :cond_2

    .line 545
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentHoleSpan:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    invoke-interface {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->releaseHoleSpan(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V

    .line 546
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentHoleSpan:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    .line 548
    :cond_2
    throw v2
.end method

.method private static getRedirectedUriOrDefault(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Ljava/lang/String;Landroid/net/Uri;)Landroid/net/Uri;
    .locals 2
    .param p0, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "defaultUri"    # Landroid/net/Uri;

    .line 515
    invoke-interface {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->getContentMetadata(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadata;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadata;->getRedirectedUri(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadata;)Landroid/net/Uri;

    move-result-object v0

    .line 516
    .local v0, "redirectedUri":Landroid/net/Uri;
    if-eqz v0, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    move-object v1, p2

    :goto_0
    return-object v1
.end method

.method private handleBeforeThrow(Ljava/lang/Throwable;)V
    .locals 1
    .param p1, "exception"    # Ljava/lang/Throwable;

    .line 552
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->isReadingFromCache()Z

    move-result v0

    if-nez v0, :cond_0

    instance-of v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;

    if-eqz v0, :cond_1

    .line 553
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->seenCacheError:Z

    .line 555
    :cond_1
    return-void
.end method

.method private isBypassingCache()Z
    .locals 2

    .line 524
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->upstreamDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isReadingFromCache()Z
    .locals 2

    .line 528
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cacheReadDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isReadingFromUpstream()Z
    .locals 1

    .line 520
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->isReadingFromCache()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private isWritingToCache()Z
    .locals 2

    .line 532
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cacheWriteDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private notifyBytesRead()V
    .locals 8

    .line 574
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->totalCachedBytesRead:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 575
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->getCacheSpace()J

    move-result-wide v4

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->totalCachedBytesRead:J

    invoke-interface {v0, v4, v5, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;->onCachedBytesRead(JJ)V

    .line 576
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->totalCachedBytesRead:J

    .line 578
    :cond_0
    return-void
.end method

.method private notifyCacheIgnored(I)V
    .locals 1
    .param p1, "reason"    # I

    .line 568
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;

    if-eqz v0, :cond_0

    .line 569
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource$EventListener;->onCacheIgnored(I)V

    .line 571
    :cond_0
    return-void
.end method

.method private openNextSource(Z)V
    .locals 20
    .param p1, "checkCache"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 387
    move-object/from16 v1, p0

    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentRequestIgnoresCache:Z

    if-eqz v0, :cond_0

    .line 388
    const/4 v0, 0x0

    .local v0, "nextSpan":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    goto :goto_0

    .line 389
    .end local v0    # "nextSpan":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    :cond_0
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->blockOnCache:Z

    .line 397
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    .line 389
    if-eqz v0, :cond_1

    .line 391
    :try_start_0
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->key:Ljava/lang/String;

    iget-wide v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->readPosition:J

    invoke-interface {v2, v0, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->startReadWrite(Ljava/lang/String;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 395
    .restart local v0    # "nextSpan":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    goto :goto_0

    .line 392
    .end local v0    # "nextSpan":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    :catch_0
    move-exception v0

    .line 393
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 394
    new-instance v2, Ljava/io/InterruptedIOException;

    invoke-direct {v2}, Ljava/io/InterruptedIOException;-><init>()V

    throw v2

    .line 397
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :cond_1
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->key:Ljava/lang/String;

    iget-wide v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->readPosition:J

    invoke-interface {v2, v0, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->startReadWriteNonBlocking(Ljava/lang/String;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    move-result-object v0

    .line 402
    .local v0, "nextSpan":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    :goto_0
    if-nez v0, :cond_2

    .line 405
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->upstreamDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 406
    .local v4, "nextDataSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->uri:Landroid/net/Uri;

    iget v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->httpMethod:I

    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->httpBody:[B

    iget-wide v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->readPosition:J

    iget-wide v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->readPosition:J

    iget-wide v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    iget-object v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->key:Ljava/lang/String;

    const-wide/16 v18, -0x1

    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->flags:I

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->httpRequestHeaders:Ljava/util/Map;

    move/from16 v16, v2

    move-object/from16 v17, v3

    invoke-direct/range {v5 .. v17}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;I[BJJJLjava/lang/String;ILjava/util/Map;)V

    move-object v2, v0

    .local v5, "nextDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    goto/16 :goto_3

    .line 417
    .end local v4    # "nextDataSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .end local v5    # "nextDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    :cond_2
    const-wide/16 v18, -0x1

    iget-boolean v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->isCached:Z

    if-eqz v2, :cond_4

    .line 419
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->file:Ljava/io/File;

    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v4

    .line 420
    .local v4, "fileUri":Landroid/net/Uri;
    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->readPosition:J

    iget-wide v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->position:J

    sub-long v7, v2, v5

    .line 421
    .local v7, "filePosition":J
    iget-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->length:J

    sub-long/2addr v2, v7

    .line 422
    .local v2, "length":J
    iget-wide v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    cmp-long v5, v5, v18

    if-eqz v5, :cond_3

    .line 423
    iget-wide v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    move-wide v9, v2

    goto :goto_1

    .line 422
    :cond_3
    move-wide v9, v2

    .line 427
    .end local v2    # "length":J
    .local v9, "length":J
    :goto_1
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-wide v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->readPosition:J

    iget-object v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->key:Ljava/lang/String;

    iget v12, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->flags:I

    invoke-direct/range {v3 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;JJJLjava/lang/String;I)V

    move-object v5, v3

    .line 428
    .restart local v5    # "nextDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cacheReadDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 429
    .end local v7    # "filePosition":J
    .end local v9    # "length":J
    .local v4, "nextDataSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    move-object v2, v0

    goto :goto_3

    .line 432
    .end local v4    # "nextDataSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .end local v5    # "nextDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    :cond_4
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->isOpenEnded()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 433
    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    move-wide v12, v2

    .restart local v2    # "length":J
    goto :goto_2

    .line 435
    .end local v2    # "length":J
    :cond_5
    iget-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->length:J

    .line 436
    .restart local v2    # "length":J
    iget-wide v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    cmp-long v4, v4, v18

    if-eqz v4, :cond_6

    .line 437
    iget-wide v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    move-wide v12, v2

    goto :goto_2

    .line 436
    :cond_6
    move-wide v12, v2

    .line 440
    .end local v2    # "length":J
    .local v12, "length":J
    :goto_2
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->uri:Landroid/net/Uri;

    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->httpMethod:I

    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->httpBody:[B

    iget-wide v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->readPosition:J

    iget-wide v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->readPosition:J

    iget-object v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->key:Ljava/lang/String;

    iget v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->flags:I

    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->httpRequestHeaders:Ljava/util/Map;

    move-object/from16 v16, v2

    invoke-direct/range {v4 .. v16}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;I[BJJJLjava/lang/String;ILjava/util/Map;)V

    move-object v5, v4

    .line 451
    .restart local v5    # "nextDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cacheWriteDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-eqz v2, :cond_7

    .line 452
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cacheWriteDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    move-object v2, v0

    .restart local v4    # "nextDataSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    goto :goto_3

    .line 454
    .end local v4    # "nextDataSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    :cond_7
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->upstreamDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 455
    .restart local v4    # "nextDataSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->releaseHoleSpan(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V

    .line 456
    const/4 v0, 0x0

    move-object v2, v0

    .line 460
    .end local v0    # "nextSpan":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    .end local v12    # "length":J
    .local v2, "nextSpan":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    :goto_3
    nop

    .line 461
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentRequestIgnoresCache:Z

    if-nez v0, :cond_8

    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->upstreamDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-ne v4, v0, :cond_8

    .line 462
    iget-wide v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->readPosition:J

    const-wide/32 v8, 0x19000

    add-long/2addr v6, v8

    goto :goto_4

    .line 463
    :cond_8
    const-wide v6, 0x7fffffffffffffffL

    :goto_4
    iput-wide v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->checkCachePosition:J

    .line 464
    if-eqz p1, :cond_b

    .line 465
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->isBypassingCache()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 466
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->upstreamDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-ne v4, v0, :cond_9

    .line 468
    return-void

    .line 472
    :cond_9
    :try_start_1
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->closeCurrentSource()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 479
    goto :goto_5

    .line 473
    :catchall_0
    move-exception v0

    .line 474
    .local v0, "e":Ljava/lang/Throwable;
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->isHoleSpan()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 476
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    invoke-interface {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->releaseHoleSpan(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V

    .line 478
    :cond_a
    throw v0

    .line 482
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_b
    :goto_5
    if-eqz v2, :cond_c

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->isHoleSpan()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 483
    iput-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentHoleSpan:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    .line 485
    :cond_c
    iput-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 486
    iget-wide v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    cmp-long v0, v6, v18

    const/4 v3, 0x1

    if-nez v0, :cond_d

    move v0, v3

    goto :goto_6

    :cond_d
    const/4 v0, 0x0

    :goto_6
    iput-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentDataSpecLengthUnset:Z

    .line 487
    invoke-interface {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->open(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)J

    move-result-wide v6

    .line 490
    .local v6, "resolvedLength":J
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;-><init>()V

    .line 491
    .local v0, "mutations":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;
    iget-boolean v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentDataSpecLengthUnset:Z

    if-eqz v8, :cond_e

    cmp-long v8, v6, v18

    if-eqz v8, :cond_e

    .line 492
    iput-wide v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    .line 493
    iget-wide v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->readPosition:J

    iget-wide v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    add-long/2addr v8, v10

    invoke-static {v0, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;->setContentLength(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;

    .line 495
    :cond_e
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->isReadingFromUpstream()Z

    move-result v8

    if-eqz v8, :cond_10

    .line 496
    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-interface {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->getUri()Landroid/net/Uri;

    move-result-object v8

    iput-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->actualUri:Landroid/net/Uri;

    .line 497
    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->uri:Landroid/net/Uri;

    iget-object v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->actualUri:Landroid/net/Uri;

    invoke-virtual {v8, v9}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v8

    xor-int/2addr v3, v8

    .line 498
    .local v3, "isRedirected":Z
    if-eqz v3, :cond_f

    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->actualUri:Landroid/net/Uri;

    goto :goto_7

    :cond_f
    const/4 v8, 0x0

    :goto_7
    invoke-static {v0, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;->setRedirectedUri(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;

    .line 500
    .end local v3    # "isRedirected":Z
    :cond_10
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->isWritingToCache()Z

    move-result v3

    if-eqz v3, :cond_11

    .line 501
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->key:Ljava/lang/String;

    invoke-interface {v3, v8, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->applyContentMetadataMutations(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;)V

    .line 503
    :cond_11
    return-void
.end method

.method private setNoBytesRemainingAndMaybeStoreLength()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 506
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    .line 507
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->isWritingToCache()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 508
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;-><init>()V

    .line 509
    .local v0, "mutations":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->readPosition:J

    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;->setContentLength(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;

    .line 510
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->key:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->applyContentMetadataMutations(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;)V

    .line 512
    .end local v0    # "mutations":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;
    :cond_0
    return-void
.end method

.method private shouldIgnoreCacheForRequest(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)I
    .locals 4
    .param p1, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 558
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->ignoreCacheOnError:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->seenCacheError:Z

    if-eqz v0, :cond_0

    .line 559
    const/4 v0, 0x0

    return v0

    .line 560
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->ignoreCacheForUnsetLengthRequests:Z

    if-eqz v0, :cond_1

    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    .line 561
    const/4 v0, 0x1

    return v0

    .line 563
    :cond_1
    const/4 v0, -0x1

    return v0
.end method


# virtual methods
.method public addTransferListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V
    .locals 1
    .param p1, "transferListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    .line 255
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cacheReadDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->addTransferListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 256
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->upstreamDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->addTransferListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 257
    return-void
.end method

.method public close()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 354
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->uri:Landroid/net/Uri;

    .line 355
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->actualUri:Landroid/net/Uri;

    .line 356
    const/4 v1, 0x1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->httpMethod:I

    .line 357
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->httpBody:[B

    .line 358
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->httpRequestHeaders:Ljava/util/Map;

    .line 359
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->flags:I

    .line 360
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->readPosition:J

    .line 361
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->key:Ljava/lang/String;

    .line 362
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->notifyBytesRead()V

    .line 364
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->closeCurrentSource()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 368
    nop

    .line 369
    return-void

    .line 365
    :catchall_0
    move-exception v0

    .line 366
    .local v0, "e":Ljava/lang/Throwable;
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->handleBeforeThrow(Ljava/lang/Throwable;)V

    .line 367
    throw v0
.end method

.method public getResponseHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 347
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->isReadingFromUpstream()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 348
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->upstreamDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->getResponseHeaders()Ljava/util/Map;

    move-result-object v0

    goto :goto_0

    .line 349
    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    .line 347
    :goto_0
    return-object v0
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    .line 341
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->actualUri:Landroid/net/Uri;

    return-object v0
.end method

.method public open(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)J
    .locals 7
    .param p1, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 262
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cacheKeyFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;->buildCacheKey(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->key:Ljava/lang/String;

    .line 263
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->uri:Landroid/net/Uri;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->uri:Landroid/net/Uri;

    .line 264
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->key:Ljava/lang/String;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->uri:Landroid/net/Uri;

    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->getRedirectedUriOrDefault(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Ljava/lang/String;Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->actualUri:Landroid/net/Uri;

    .line 265
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpMethod:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->httpMethod:I

    .line 266
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpBody:[B

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->httpBody:[B

    .line 267
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpRequestHeaders:Ljava/util/Map;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->httpRequestHeaders:Ljava/util/Map;

    .line 268
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->flags:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->flags:I

    .line 269
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->position:J

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->readPosition:J

    .line 271
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->shouldIgnoreCacheForRequest(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)I

    move-result v0

    .line 272
    .local v0, "reason":I
    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentRequestIgnoresCache:Z

    .line 273
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentRequestIgnoresCache:Z

    if-eqz v1, :cond_1

    .line 274
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->notifyCacheIgnored(I)V

    .line 277
    :cond_1
    iget-wide v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    const-wide/16 v5, -0x1

    cmp-long v1, v3, v5

    if-nez v1, :cond_4

    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentRequestIgnoresCache:Z

    if-eqz v1, :cond_2

    goto :goto_1

    .line 280
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->key:Ljava/lang/String;

    invoke-interface {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->getContentMetadata(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadata;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadata;->getContentLength(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadata;)J

    move-result-wide v3

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    .line 281
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_5

    .line 282
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    iget-wide v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->position:J

    sub-long/2addr v3, v5

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    .line 283
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_3

    goto :goto_2

    .line 284
    :cond_3
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSourceException;

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSourceException;-><init>(I)V

    .end local p1    # "dataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    throw v1

    .line 278
    .restart local p1    # "dataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    :cond_4
    :goto_1
    iget-wide v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    .line 288
    :cond_5
    :goto_2
    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->openNextSource(Z)V

    .line 289
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v1

    .line 290
    .end local v0    # "reason":I
    :catchall_0
    move-exception v0

    .line 291
    .local v0, "e":Ljava/lang/Throwable;
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->handleBeforeThrow(Ljava/lang/Throwable;)V

    .line 292
    throw v0
.end method

.method public read([BII)I
    .locals 9
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "readLength"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 298
    const/4 v0, 0x0

    if-nez p3, :cond_0

    .line 299
    return v0

    .line 301
    :cond_0
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    const/4 v2, -0x1

    if-nez v1, :cond_1

    .line 302
    return v2

    .line 305
    :cond_1
    :try_start_0
    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->readPosition:J

    iget-wide v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->checkCachePosition:J

    cmp-long v1, v5, v7

    if-ltz v1, :cond_2

    .line 306
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->openNextSource(Z)V

    .line 308
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-interface {v1, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->read([BII)I

    move-result v1

    .line 309
    .local v1, "bytesRead":I
    const-wide/16 v5, -0x1

    if-eq v1, v2, :cond_4

    .line 310
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->isReadingFromCache()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 311
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->totalCachedBytesRead:J

    int-to-long v7, v1

    add-long/2addr v3, v7

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->totalCachedBytesRead:J

    .line 313
    :cond_3
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->readPosition:J

    int-to-long v7, v1

    add-long/2addr v3, v7

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->readPosition:J

    .line 314
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    cmp-long v0, v3, v5

    if-eqz v0, :cond_6

    .line 315
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    int-to-long v5, v1

    sub-long/2addr v3, v5

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    goto :goto_0

    .line 317
    :cond_4
    iget-boolean v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentDataSpecLengthUnset:Z

    if-eqz v7, :cond_5

    .line 318
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->setNoBytesRemainingAndMaybeStoreLength()V

    goto :goto_0

    .line 319
    :cond_5
    iget-wide v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    cmp-long v3, v7, v3

    if-gtz v3, :cond_7

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->bytesRemaining:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_6

    goto :goto_1

    .line 324
    :cond_6
    :goto_0
    return v1

    .line 320
    :cond_7
    :goto_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->closeCurrentSource()V

    .line 321
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->openNextSource(Z)V

    .line 322
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->read([BII)I

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 332
    .end local v1    # "bytesRead":I
    :catchall_0
    move-exception v0

    .line 333
    .local v0, "e":Ljava/lang/Throwable;
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->handleBeforeThrow(Ljava/lang/Throwable;)V

    .line 334
    throw v0

    .line 325
    .end local v0    # "e":Ljava/lang/Throwable;
    :catch_0
    move-exception v0

    .line 326
    .local v0, "e":Ljava/io/IOException;
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->currentDataSpecLengthUnset:Z

    if-eqz v1, :cond_8

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->isCausedByPositionOutOfRange(Ljava/io/IOException;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 327
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->setNoBytesRemainingAndMaybeStoreLength()V

    .line 328
    return v2

    .line 330
    :cond_8
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;->handleBeforeThrow(Ljava/lang/Throwable;)V

    .line 331
    throw v0
.end method
