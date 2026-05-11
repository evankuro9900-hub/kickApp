.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
.super Ljava/lang/Object;
.source "CachedContent.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CachedContent"


# instance fields
.field private final cachedSpans:Ljava/util/TreeSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeSet<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;",
            ">;"
        }
    .end annotation
.end field

.field public final id:I

.field public final key:Ljava/lang/String;

.field private locked:Z

.field private metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 1
    .param p1, "id"    # I
    .param p2, "key"    # Ljava/lang/String;

    .line 47
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;-><init>(ILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;)V

    .line 48
    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;)V
    .locals 1
    .param p1, "id"    # I
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "metadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->id:I

    .line 52
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->key:Ljava/lang/String;

    .line 53
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    .line 54
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->cachedSpans:Ljava/util/TreeSet;

    .line 55
    return-void
.end method


# virtual methods
.method public addSpan(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;)V
    .locals 1
    .param p1, "span"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    .line 85
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->cachedSpans:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 86
    return-void
.end method

.method public applyMetadataMutations(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;)Z
    .locals 2
    .param p1, "mutations"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;

    .line 68
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    .line 69
    .local v0, "oldMetadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    invoke-virtual {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;->copyWithMutationsApplied(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    .line 70
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    return v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 196
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 197
    return v0

    .line 199
    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 202
    :cond_1
    move-object v2, p1

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;

    .line 203
    .local v2, "that":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->id:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->id:I

    if-ne v3, v4, :cond_2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->key:Ljava/lang/String;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->key:Ljava/lang/String;

    .line 204
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->cachedSpans:Ljava/util/TreeSet;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->cachedSpans:Ljava/util/TreeSet;

    .line 205
    invoke-virtual {v3, v4}, Ljava/util/TreeSet;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    .line 206
    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    .line 203
    :goto_0
    return v0

    .line 200
    .end local v2    # "that":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    :cond_3
    :goto_1
    return v1
.end method

.method public getCachedBytesLength(JJ)J
    .locals 11
    .param p1, "position"    # J
    .param p3, "length"    # J

    .line 118
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->getSpan(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    move-result-object v0

    .line 119
    .local v0, "span":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->isHoleSpan()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 121
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->isOpenEnded()Z

    move-result v1

    if-eqz v1, :cond_0

    const-wide v1, 0x7fffffffffffffffL

    goto :goto_0

    :cond_0
    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->length:J

    :goto_0
    invoke-static {v1, v2, p3, p4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    neg-long v1, v1

    return-wide v1

    .line 123
    :cond_1
    add-long v1, p1, p3

    .line 124
    .local v1, "queryEndPosition":J
    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->position:J

    iget-wide v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->length:J

    add-long/2addr v3, v5

    .line 125
    .local v3, "currentEndPosition":J
    cmp-long v5, v3, v1

    if-gez v5, :cond_4

    .line 126
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->cachedSpans:Ljava/util/TreeSet;

    const/4 v6, 0x0

    invoke-virtual {v5, v0, v6}, Ljava/util/TreeSet;->tailSet(Ljava/lang/Object;Z)Ljava/util/NavigableSet;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/NavigableSet;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    .line 127
    .local v6, "next":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    iget-wide v7, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->position:J

    cmp-long v7, v7, v3

    if-lez v7, :cond_2

    .line 129
    goto :goto_2

    .line 133
    :cond_2
    iget-wide v7, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->position:J

    iget-wide v9, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->length:J

    add-long/2addr v7, v9

    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 134
    cmp-long v7, v3, v1

    if-ltz v7, :cond_3

    .line 136
    goto :goto_2

    .line 138
    .end local v6    # "next":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    :cond_3
    goto :goto_1

    .line 140
    :cond_4
    :goto_2
    sub-long v5, v3, p1

    invoke-static {v5, v6, p3, p4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    return-wide v5
.end method

.method public getMetadata()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;
    .locals 1

    .line 59
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    return-object v0
.end method

.method public getSpan(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    .locals 6
    .param p1, "position"    # J

    .line 98
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->key:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->createLookup(Ljava/lang/String;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    move-result-object v0

    .line 99
    .local v0, "lookupSpan":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->cachedSpans:Ljava/util/TreeSet;

    invoke-virtual {v1, v0}, Ljava/util/TreeSet;->floor(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    .line 100
    .local v1, "floorSpan":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    if-eqz v1, :cond_0

    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->position:J

    iget-wide v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->length:J

    add-long/2addr v2, v4

    cmp-long v2, v2, p1

    if-lez v2, :cond_0

    .line 101
    return-object v1

    .line 103
    :cond_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->cachedSpans:Ljava/util/TreeSet;

    invoke-virtual {v2, v0}, Ljava/util/TreeSet;->ceiling(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    .line 104
    .local v2, "ceilSpan":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    nop

    .line 105
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->key:Ljava/lang/String;

    .line 104
    if-nez v2, :cond_1

    invoke-static {v3, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->createOpenHole(Ljava/lang/String;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    move-result-object v3

    goto :goto_0

    .line 105
    :cond_1
    iget-wide v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->position:J

    sub-long/2addr v4, p1

    invoke-static {v3, p1, p2, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->createClosedHole(Ljava/lang/String;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    move-result-object v3

    .line 104
    :goto_0
    return-object v3
.end method

.method public getSpans()Ljava/util/TreeSet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/TreeSet<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;",
            ">;"
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->cachedSpans:Ljava/util/TreeSet;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    .line 188
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->id:I

    .line 189
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->key:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    .line 190
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    .line 191
    .end local v1    # "result":I
    .restart local v0    # "result":I
    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 174
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->cachedSpans:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public isLocked()Z
    .locals 1

    .line 75
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->locked:Z

    return v0
.end method

.method public removeSpan(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)Z
    .locals 1
    .param p1, "span"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    .line 179
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->cachedSpans:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 180
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 181
    const/4 v0, 0x1

    return v0

    .line 183
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setLastTouchTimestamp(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;JZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    .locals 7
    .param p1, "cacheSpan"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    .param p2, "lastTouchTimestamp"    # J
    .param p4, "updateFile"    # Z

    .line 154
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->cachedSpans:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 155
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->file:Ljava/io/File;

    .line 156
    .local v0, "file":Ljava/io/File;
    if-eqz p4, :cond_1

    .line 157
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 158
    .local v1, "directory":Ljava/io/File;
    iget-wide v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->position:J

    .line 159
    .local v3, "position":J
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->id:I

    move-wide v5, p2

    .end local p2    # "lastTouchTimestamp":J
    .local v5, "lastTouchTimestamp":J
    invoke-static/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->getCacheFile(Ljava/io/File;IJJ)Ljava/io/File;

    move-result-object p2

    .line 160
    .local p2, "newFile":Ljava/io/File;
    invoke-virtual {v0, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 161
    move-object v0, p2

    goto :goto_0

    .line 163
    :cond_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to rename "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v2, " to "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v2, "CachedContent"

    invoke-static {v2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 156
    .end local v1    # "directory":Ljava/io/File;
    .end local v3    # "position":J
    .end local v5    # "lastTouchTimestamp":J
    .local p2, "lastTouchTimestamp":J
    :cond_1
    move-wide v5, p2

    .line 166
    .end local p2    # "lastTouchTimestamp":J
    .restart local v5    # "lastTouchTimestamp":J
    :goto_0
    nop

    .line 167
    invoke-virtual {p1, v0, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->copyWithFileAndLastTouchTimestamp(Ljava/io/File;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    move-result-object p2

    .line 168
    .local p2, "newCacheSpan":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    iget-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->cachedSpans:Ljava/util/TreeSet;

    invoke-virtual {p3, p2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 169
    return-object p2
.end method

.method public setLocked(Z)V
    .locals 0
    .param p1, "locked"    # Z

    .line 80
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->locked:Z

    .line 81
    return-void
.end method
