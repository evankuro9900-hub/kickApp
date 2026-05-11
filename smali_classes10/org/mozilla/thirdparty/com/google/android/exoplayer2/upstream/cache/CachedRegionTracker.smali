.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;
.super Ljava/lang/Object;
.source "CachedRegionTracker.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;
    }
.end annotation


# static fields
.field public static final CACHED_TO_END:I = -0x2

.field public static final NOT_CACHED:I = -0x1

.field private static final TAG:Ljava/lang/String; = "CachedRegionTracker"


# instance fields
.field private final cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

.field private final cacheKey:Ljava/lang/String;

.field private final chunkIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;

.field private final lookupRegion:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;

.field private final regions:Ljava/util/TreeSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeSet<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;)V
    .locals 3
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "cacheKey"    # Ljava/lang/String;
    .param p3, "chunkIndex"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    .line 47
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->cacheKey:Ljava/lang/String;

    .line 48
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->chunkIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;

    .line 49
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->regions:Ljava/util/TreeSet;

    .line 50
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;-><init>(JJ)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->lookupRegion:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;

    .line 52
    monitor-enter p0

    .line 53
    :try_start_0
    invoke-interface {p1, p2, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->addListener(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;)Ljava/util/NavigableSet;

    move-result-object v0

    .line 56
    .local v0, "cacheSpans":Ljava/util/NavigableSet;, "Ljava/util/NavigableSet<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;>;"
    invoke-interface {v0}, Ljava/util/NavigableSet;->descendingIterator()Ljava/util/Iterator;

    move-result-object v1

    .line 57
    .local v1, "spanIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 58
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    .line 59
    .local v2, "span":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->mergeSpan(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V

    .line 60
    .end local v2    # "span":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    goto :goto_0

    .line 61
    .end local v0    # "cacheSpans":Ljava/util/NavigableSet;, "Ljava/util/NavigableSet<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;>;"
    .end local v1    # "spanIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;>;"
    :cond_0
    monitor-exit p0

    .line 62
    return-void

    .line 61
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private mergeSpan(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V
    .locals 11
    .param p1, "span"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    .line 136
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;

    iget-wide v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->position:J

    iget-wide v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->position:J

    iget-wide v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->length:J

    add-long/2addr v3, v5

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;-><init>(JJ)V

    .line 137
    .local v0, "newRegion":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->regions:Ljava/util/TreeSet;

    invoke-virtual {v1, v0}, Ljava/util/TreeSet;->floor(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;

    .line 138
    .local v1, "floorRegion":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->regions:Ljava/util/TreeSet;

    invoke-virtual {v2, v0}, Ljava/util/TreeSet;->ceiling(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;

    .line 139
    .local v2, "ceilingRegion":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;
    invoke-direct {p0, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->regionsConnect(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;)Z

    move-result v3

    .line 140
    .local v3, "floorConnects":Z
    invoke-direct {p0, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->regionsConnect(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;)Z

    move-result v4

    .line 142
    .local v4, "ceilingConnects":Z
    if-eqz v4, :cond_1

    .line 143
    if-eqz v3, :cond_0

    .line 145
    iget-wide v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffset:J

    iput-wide v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffset:J

    .line 146
    iget v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffsetIndex:I

    iput v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffsetIndex:I

    goto :goto_0

    .line 149
    :cond_0
    iget-wide v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffset:J

    iput-wide v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffset:J

    .line 150
    iget v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffsetIndex:I

    iput v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffsetIndex:I

    .line 151
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->regions:Ljava/util/TreeSet;

    invoke-virtual {v5, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 153
    :goto_0
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->regions:Ljava/util/TreeSet;

    invoke-virtual {v5, v2}, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z

    goto :goto_3

    .line 154
    :cond_1
    if-eqz v3, :cond_3

    .line 156
    iget-wide v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffset:J

    iput-wide v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffset:J

    .line 157
    iget v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffsetIndex:I

    .line 158
    .local v5, "index":I
    :goto_1
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->chunkIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;

    iget v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;->length:I

    add-int/lit8 v6, v6, -0x1

    if-ge v5, v6, :cond_2

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->chunkIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;->offsets:[J

    add-int/lit8 v7, v5, 0x1

    aget-wide v7, v6, v7

    iget-wide v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffset:J

    cmp-long v6, v7, v9

    if-gtz v6, :cond_2

    .line 160
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 162
    :cond_2
    iput v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffsetIndex:I

    .line 163
    .end local v5    # "index":I
    goto :goto_3

    .line 165
    :cond_3
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->chunkIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;->offsets:[J

    iget-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffset:J

    invoke-static {v5, v6, v7}, Ljava/util/Arrays;->binarySearch([JJ)I

    move-result v5

    .line 166
    .restart local v5    # "index":I
    if-gez v5, :cond_4

    neg-int v6, v5

    add-int/lit8 v6, v6, -0x2

    goto :goto_2

    :cond_4
    move v6, v5

    :goto_2
    iput v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffsetIndex:I

    .line 167
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->regions:Ljava/util/TreeSet;

    invoke-virtual {v6, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 169
    .end local v5    # "index":I
    :goto_3
    return-void
.end method

.method private regionsConnect(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;)Z
    .locals 4
    .param p1, "lower"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;
    .param p2, "upper"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;

    .line 172
    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffset:J

    iget-wide v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->startOffset:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public declared-synchronized getRegionEndTimeMs(J)I
    .locals 9
    .param p1, "byteOffset"    # J

    monitor-enter p0

    .line 79
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->lookupRegion:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;

    iput-wide p1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->startOffset:J

    .line 80
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->regions:Ljava/util/TreeSet;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->lookupRegion:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;

    invoke-virtual {v0, v1}, Ljava/util/TreeSet;->floor(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;

    .line 81
    .local v0, "floorRegion":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;
    const/4 v1, -0x1

    if-eqz v0, :cond_2

    iget-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffset:J

    cmp-long v2, p1, v2

    if-gtz v2, :cond_2

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffsetIndex:I

    if-ne v2, v1, :cond_0

    goto :goto_0

    .line 85
    :cond_0
    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffsetIndex:I

    .line 86
    .local v1, "index":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->chunkIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;->length:I

    add-int/lit8 v2, v2, -0x1

    if-ne v1, v2, :cond_1

    iget-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffset:J

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->chunkIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;->offsets:[J

    aget-wide v5, v4, v1

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->chunkIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;->sizes:[I

    aget v4, v4, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-long v7, v4

    add-long/2addr v5, v7

    cmp-long v2, v2, v5

    if-nez v2, :cond_1

    .line 88
    monitor-exit p0

    const/4 v2, -0x2

    return v2

    .line 90
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;
    :cond_1
    :try_start_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->chunkIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;->durationsUs:[J

    aget-wide v3, v2, v1

    iget-wide v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffset:J

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->chunkIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;->offsets:[J

    aget-wide v7, v2, v1

    sub-long/2addr v5, v7

    mul-long/2addr v3, v5

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->chunkIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;->sizes:[I

    aget v2, v2, v1

    int-to-long v5, v2

    div-long/2addr v3, v5

    .line 92
    .local v3, "segmentFractionUs":J
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->chunkIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;->timesUs:[J

    aget-wide v5, v2, v1

    add-long/2addr v5, v3

    const-wide/16 v7, 0x3e8

    div-long/2addr v5, v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    long-to-int v2, v5

    monitor-exit p0

    return v2

    .line 83
    .end local v1    # "index":I
    .end local v3    # "segmentFractionUs":J
    :cond_2
    :goto_0
    monitor-exit p0

    return v1

    .line 78
    .end local v0    # "floorRegion":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;
    .end local p1    # "byteOffset":J
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized onSpanAdded(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V
    .locals 0
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "span"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    monitor-enter p0

    .line 97
    :try_start_0
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->mergeSpan(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    monitor-exit p0

    return-void

    .line 96
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;
    .end local p1    # "cache":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .end local p2    # "span":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized onSpanRemoved(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V
    .locals 7
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "span"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    monitor-enter p0

    .line 102
    :try_start_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;

    iget-wide v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->position:J

    iget-wide v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->position:J

    iget-wide v5, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->length:J

    add-long/2addr v3, v5

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;-><init>(JJ)V

    .line 105
    .local v0, "removedRegion":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->regions:Ljava/util/TreeSet;

    invoke-virtual {v1, v0}, Ljava/util/TreeSet;->floor(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;

    .line 106
    .local v1, "floorRegion":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;
    if-nez v1, :cond_0

    .line 107
    const-string v2, "CachedRegionTracker"

    const-string v3, "Removed a span we were not aware of"

    invoke-static {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 108
    monitor-exit p0

    return-void

    .line 112
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;
    :cond_0
    :try_start_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->regions:Ljava/util/TreeSet;

    invoke-virtual {v2, v1}, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z

    .line 115
    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->startOffset:J

    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->startOffset:J

    cmp-long v2, v2, v4

    if-gez v2, :cond_2

    .line 116
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;

    iget-wide v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->startOffset:J

    iget-wide v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->startOffset:J

    invoke-direct {v2, v3, v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;-><init>(JJ)V

    .line 118
    .local v2, "newFloorRegion":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->chunkIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;->offsets:[J

    iget-wide v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffset:J

    invoke-static {v3, v4, v5}, Ljava/util/Arrays;->binarySearch([JJ)I

    move-result v3

    .line 119
    .local v3, "index":I
    if-gez v3, :cond_1

    neg-int v4, v3

    add-int/lit8 v4, v4, -0x2

    goto :goto_0

    :cond_1
    move v4, v3

    :goto_0
    iput v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffsetIndex:I

    .line 120
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->regions:Ljava/util/TreeSet;

    invoke-virtual {v4, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 123
    .end local v2    # "newFloorRegion":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;
    .end local v3    # "index":I
    :cond_2
    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffset:J

    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffset:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_3

    .line 124
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;

    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffset:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iget-wide v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffset:J

    invoke-direct {v2, v3, v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;-><init>(JJ)V

    .line 125
    .local v2, "newCeilingRegion":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;
    iget v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffsetIndex:I

    iput v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;->endOffsetIndex:I

    .line 126
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->regions:Ljava/util/TreeSet;

    invoke-virtual {v3, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 128
    .end local v2    # "newCeilingRegion":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;
    :cond_3
    monitor-exit p0

    return-void

    .line 101
    .end local v0    # "removedRegion":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;
    .end local v1    # "floorRegion":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker$Region;
    .end local p1    # "cache":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .end local p2    # "span":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public onSpanTouched(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V
    .locals 0
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "oldSpan"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    .param p3, "newSpan"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    .line 133
    return-void
.end method

.method public release()V
    .locals 2

    .line 65
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedRegionTracker;->cacheKey:Ljava/lang/String;

    invoke-interface {v0, v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->removeListener(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;)V

    .line 66
    return-void
.end method
