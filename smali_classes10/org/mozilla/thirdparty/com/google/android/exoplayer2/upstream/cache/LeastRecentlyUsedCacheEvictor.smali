.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor;
.super Ljava/lang/Object;
.source "LeastRecentlyUsedCacheEvictor.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;


# instance fields
.field private currentSize:J

.field private final leastRecentlyUsed:Ljava/util/TreeSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeSet<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;",
            ">;"
        }
    .end annotation
.end field

.field private final maxBytes:J


# direct methods
.method public static synthetic $r8$lambda$c5B5nhQyCzPA_etZz4C69p4wzfE(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)I
    .locals 0

    invoke-static {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor;->compare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)I

    move-result p0

    return p0
.end method

.method public constructor <init>(J)V
    .locals 2
    .param p1, "maxBytes"    # J

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor;->maxBytes:J

    .line 32
    new-instance v0, Ljava/util/TreeSet;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor;->leastRecentlyUsed:Ljava/util/TreeSet;

    .line 33
    return-void
.end method

.method private static compare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)I
    .locals 6
    .param p0, "lhs"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    .param p1, "rhs"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    .line 82
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->lastTouchTimestamp:J

    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->lastTouchTimestamp:J

    sub-long/2addr v0, v2

    .line 83
    .local v0, "lastTouchTimestampDelta":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    .line 85
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->compareTo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)I

    move-result v2

    return v2

    .line 87
    :cond_0
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->lastTouchTimestamp:J

    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->lastTouchTimestamp:J

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    const/4 v2, -0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    :goto_0
    return v2
.end method

.method private evictCache(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;J)V
    .locals 4
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "requiredSpace"    # J

    .line 72
    nop

    :goto_0
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor;->currentSize:J

    add-long/2addr v0, p2

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor;->maxBytes:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor;->leastRecentlyUsed:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 74
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor;->leastRecentlyUsed:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->first()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    invoke-interface {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->removeSpan(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 75
    :catch_0
    move-exception v0

    .line 77
    :goto_1
    goto :goto_0

    .line 79
    :cond_0
    return-void
.end method


# virtual methods
.method public onCacheInitialized()V
    .locals 0

    .line 43
    return-void
.end method

.method public onSpanAdded(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V
    .locals 4
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "span"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    .line 54
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor;->leastRecentlyUsed:Ljava/util/TreeSet;

    invoke-virtual {v0, p2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 55
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor;->currentSize:J

    iget-wide v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->length:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor;->currentSize:J

    .line 56
    const-wide/16 v0, 0x0

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor;->evictCache(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;J)V

    .line 57
    return-void
.end method

.method public onSpanRemoved(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V
    .locals 4
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "span"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    .line 61
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor;->leastRecentlyUsed:Ljava/util/TreeSet;

    invoke-virtual {v0, p2}, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z

    .line 62
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor;->currentSize:J

    iget-wide v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->length:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor;->currentSize:J

    .line 63
    return-void
.end method

.method public onSpanTouched(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V
    .locals 0
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "oldSpan"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    .param p3, "newSpan"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    .line 67
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor;->onSpanRemoved(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V

    .line 68
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor;->onSpanAdded(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V

    .line 69
    return-void
.end method

.method public onStartFile(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Ljava/lang/String;JJ)V
    .locals 2
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "position"    # J
    .param p5, "length"    # J

    .line 47
    const-wide/16 v0, -0x1

    cmp-long v0, p5, v0

    if-eqz v0, :cond_0

    .line 48
    invoke-direct {p0, p1, p5, p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/LeastRecentlyUsedCacheEvictor;->evictCache(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;J)V

    .line 50
    :cond_0
    return-void
.end method

.method public requiresCacheSpanTouches()Z
    .locals 1

    .line 37
    const/4 v0, 0x1

    return v0
.end method
