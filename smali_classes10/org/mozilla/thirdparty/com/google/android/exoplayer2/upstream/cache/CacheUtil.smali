.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;
.super Ljava/lang/Object;
.source "CacheUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;
    }
.end annotation


# static fields
.field public static final DEFAULT_BUFFER_SIZE_BYTES:I = 0x20000

.field public static final DEFAULT_CACHE_KEY_FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 58
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->DEFAULT_CACHE_KEY_FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 402
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildCacheKey(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)Ljava/lang/String;
    .locals 1
    .param p0, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .param p1, "cacheKeyFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    .line 391
    if-eqz p1, :cond_0

    move-object v0, p1

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->DEFAULT_CACHE_KEY_FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    .line 392
    :goto_0
    invoke-interface {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;->buildCacheKey(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)Ljava/lang/String;

    move-result-object v0

    .line 391
    return-object v0
.end method

.method public static cache(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 10
    .param p0, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "cacheKeyFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;
    .param p3, "upstream"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p4, "progressListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;
    .param p5, "isCanceled"    # Ljava/util/concurrent/atomic/AtomicBoolean;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 128
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;

    invoke-direct {v3, p1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    const/high16 v0, 0x20000

    new-array v4, v0, [B

    const/4 v6, 0x0

    const/4 v9, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v7, p4

    move-object v8, p5

    .end local p0    # "dataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .end local p1    # "cache":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .end local p2    # "cacheKeyFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;
    .end local p4    # "progressListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;
    .end local p5    # "isCanceled":Ljava/util/concurrent/atomic/AtomicBoolean;
    .local v0, "dataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .local v1, "cache":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .local v2, "cacheKeyFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;
    .local v7, "progressListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;
    .local v8, "isCanceled":Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static/range {v0 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->cache(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;[BLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;Ljava/util/concurrent/atomic/AtomicBoolean;Z)V

    .line 139
    return-void
.end method

.method public static cache(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;[BLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;Ljava/util/concurrent/atomic/AtomicBoolean;Z)V
    .locals 26
    .param p0, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "cacheKeyFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;
    .param p3, "dataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSource;
    .param p4, "buffer"    # [B
    .param p5, "priorityTaskManager"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;
    .param p6, "priority"    # I
    .param p7, "progressListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;
    .param p8, "isCanceled"    # Ljava/util/concurrent/atomic/AtomicBoolean;
    .param p9, "enableEOFException"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 181
    move-object/from16 v0, p0

    move-object/from16 v12, p7

    invoke-static/range {p3 .. p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    invoke-static/range {p4 .. p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    move-object/from16 v13, p2

    invoke-static {v0, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->buildCacheKey(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)Ljava/lang/String;

    move-result-object v2

    .line 186
    .local v2, "key":Ljava/lang/String;
    const/4 v1, 0x0

    .line 187
    .local v1, "progressNotifier":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;
    if-eqz v12, :cond_0

    .line 188
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;

    invoke-direct {v3, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;)V

    move-object v1, v3

    .line 189
    invoke-static/range {p0 .. p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->getCached(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)Landroid/util/Pair;

    move-result-object v3

    .line 190
    .local v3, "lengthAndBytesAlreadyCached":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Long;>;"
    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    iget-object v6, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-virtual {v1, v4, v5, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;->init(JJ)V

    .line 191
    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 192
    .local v3, "bytesLeft":J
    move-wide v4, v3

    move-object/from16 v3, p1

    move-object v9, v1

    goto :goto_0

    .line 193
    .end local v3    # "bytesLeft":J
    :cond_0
    move-object/from16 v3, p1

    invoke-static {v0, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->getRequestLength(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Ljava/lang/String;)J

    move-result-wide v4

    move-object v9, v1

    .line 196
    .end local v1    # "progressNotifier":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;
    .local v4, "bytesLeft":J
    .local v9, "progressNotifier":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;
    :goto_0
    iget-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    .line 197
    .local v6, "position":J
    const-wide/16 v14, -0x1

    cmp-long v1, v4, v14

    const/16 v16, 0x1

    const/16 v17, 0x0

    if-nez v1, :cond_1

    move/from16 v1, v16

    goto :goto_1

    :cond_1
    move/from16 v1, v17

    :goto_1
    move/from16 v18, v1

    move-wide/from16 v19, v4

    .line 198
    .end local v4    # "bytesLeft":J
    .local v18, "lengthUnset":Z
    .local v19, "bytesLeft":J
    :goto_2
    const-wide/16 v10, 0x0

    cmp-long v1, v19, v10

    if-eqz v1, :cond_9

    .line 199
    invoke-static/range {p8 .. p8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->throwExceptionIfInterruptedOrCancelled(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    .line 200
    nop

    .line 201
    const-wide v21, 0x7fffffffffffffffL

    move-wide v3, v6

    if-eqz v18, :cond_2

    move-wide/from16 v5, v21

    goto :goto_3

    :cond_2
    move-wide/from16 v5, v19

    .end local v6    # "position":J
    .local v3, "position":J
    :goto_3
    move-object/from16 v1, p1

    invoke-interface/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->getCachedLength(Ljava/lang/String;JJ)J

    move-result-wide v5

    .line 202
    move-object/from16 v23, v2

    .end local v2    # "key":Ljava/lang/String;
    .local v5, "blockLength":J
    .local v23, "key":Ljava/lang/String;
    cmp-long v1, v5, v10

    if-lez v1, :cond_3

    goto :goto_6

    .line 206
    :cond_3
    neg-long v1, v5

    .line 207
    .end local v5    # "blockLength":J
    .local v1, "blockLength":J
    cmp-long v5, v1, v21

    if-nez v5, :cond_4

    move-wide v5, v14

    goto :goto_4

    :cond_4
    move-wide v5, v1

    .line 208
    .local v5, "length":J
    :goto_4
    cmp-long v7, v5, v19

    if-nez v7, :cond_5

    move/from16 v10, v16

    goto :goto_5

    :cond_5
    move/from16 v10, v17

    .line 209
    .local v10, "isLastBlock":Z
    :goto_5
    nop

    .line 210
    move-object/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v11, p8

    move-wide/from16 v21, v1

    move-wide v1, v3

    move-wide v3, v5

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    .end local v5    # "length":J
    .local v1, "position":J
    .local v3, "length":J
    .local v21, "blockLength":J
    invoke-static/range {v0 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->readAndDiscard(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;JJLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;[BLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;ZLjava/util/concurrent/atomic/AtomicBoolean;)J

    move-result-wide v24

    .line 221
    move-wide v5, v3

    move-wide v3, v1

    .end local v1    # "position":J
    .local v3, "position":J
    .restart local v5    # "length":J
    .local v24, "read":J
    cmp-long v0, v24, v21

    if-gez v0, :cond_7

    .line 223
    if-eqz p9, :cond_a

    if-eqz v18, :cond_6

    goto :goto_7

    .line 224
    :cond_6
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    .line 221
    :cond_7
    move-wide/from16 v5, v21

    .line 229
    .end local v10    # "isLastBlock":Z
    .end local v21    # "blockLength":J
    .end local v24    # "read":J
    .local v5, "blockLength":J
    :goto_6
    add-long v0, v3, v5

    .line 230
    .end local v3    # "position":J
    .local v0, "position":J
    if-nez v18, :cond_8

    .line 231
    sub-long v19, v19, v5

    .line 233
    .end local v5    # "blockLength":J
    :cond_8
    move-object/from16 v3, p1

    move-wide v6, v0

    move-object/from16 v2, v23

    move-object/from16 v0, p0

    goto :goto_2

    .line 198
    .end local v0    # "position":J
    .end local v23    # "key":Ljava/lang/String;
    .restart local v2    # "key":Ljava/lang/String;
    .restart local v6    # "position":J
    :cond_9
    move-object/from16 v23, v2

    move-wide v3, v6

    .line 234
    .end local v2    # "key":Ljava/lang/String;
    .end local v6    # "position":J
    .restart local v3    # "position":J
    .restart local v23    # "key":Ljava/lang/String;
    :cond_a
    :goto_7
    return-void
.end method

.method public static generateKey(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1
    .param p0, "uri"    # Landroid/net/Uri;

    .line 67
    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getCached(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)Landroid/util/Pair;
    .locals 20
    .param p0, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "cacheKeyFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 81
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->buildCacheKey(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)Ljava/lang/String;

    move-result-object v3

    .line 82
    .local v3, "key":Ljava/lang/String;
    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    .line 83
    .local v4, "position":J
    move-object/from16 v2, p1

    invoke-static {v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->getRequestLength(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Ljava/lang/String;)J

    move-result-wide v8

    .line 84
    .local v8, "requestLength":J
    const-wide/16 v6, 0x0

    .line 85
    .local v6, "bytesAlreadyCached":J
    move-wide v10, v8

    move-wide v12, v10

    move-wide v10, v6

    .line 86
    .end local v6    # "bytesAlreadyCached":J
    .local v10, "bytesAlreadyCached":J
    .local v12, "bytesLeft":J
    :goto_0
    const-wide/16 v14, 0x0

    cmp-long v6, v12, v14

    if-eqz v6, :cond_4

    .line 87
    nop

    .line 89
    const-wide/16 v16, -0x1

    cmp-long v6, v12, v16

    const-wide v18, 0x7fffffffffffffffL

    if-eqz v6, :cond_0

    move-wide v6, v12

    goto :goto_1

    :cond_0
    move-wide/from16 v6, v18

    .line 88
    :goto_1
    invoke-interface/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->getCachedLength(Ljava/lang/String;JJ)J

    move-result-wide v6

    .line 90
    .local v6, "blockLength":J
    cmp-long v2, v6, v14

    if-lez v2, :cond_1

    .line 91
    add-long/2addr v10, v6

    goto :goto_2

    .line 93
    :cond_1
    neg-long v6, v6

    .line 94
    cmp-long v2, v6, v18

    if-nez v2, :cond_2

    .line 95
    goto :goto_4

    .line 98
    :cond_2
    :goto_2
    add-long/2addr v4, v6

    .line 99
    cmp-long v2, v12, v16

    if-nez v2, :cond_3

    goto :goto_3

    :cond_3
    move-wide v14, v6

    :goto_3
    sub-long/2addr v12, v14

    .line 100
    .end local v6    # "blockLength":J
    move-object/from16 v2, p1

    goto :goto_0

    .line 101
    :cond_4
    :goto_4
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    return-object v2
.end method

.method private static getRequestLength(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Ljava/lang/String;)J
    .locals 5
    .param p0, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "key"    # Ljava/lang/String;

    .line 237
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 238
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    return-wide v0

    .line 240
    :cond_0
    invoke-interface {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->getContentMetadata(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadata;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadata;->getContentLength(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadata;)J

    move-result-wide v0

    .line 241
    .local v0, "contentLength":J
    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    .line 242
    goto :goto_0

    .line 243
    :cond_1
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    sub-long v2, v0, v2

    .line 241
    :goto_0
    return-wide v2
.end method

.method static isCausedByPositionOutOfRange(Ljava/io/IOException;)Z
    .locals 3
    .param p0, "e"    # Ljava/io/IOException;

    .line 376
    move-object v0, p0

    .line 377
    .local v0, "cause":Ljava/lang/Throwable;
    :goto_0
    if-eqz v0, :cond_1

    .line 378
    instance-of v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSourceException;

    if-eqz v1, :cond_0

    .line 379
    move-object v1, v0

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSourceException;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSourceException;->reason:I

    .line 380
    .local v1, "reason":I
    if-nez v1, :cond_0

    .line 381
    const/4 v2, 0x1

    return v2

    .line 384
    .end local v1    # "reason":I
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    goto :goto_0

    .line 386
    :cond_1
    const/4 v1, 0x0

    return v1
.end method

.method static synthetic lambda$static$0(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)Ljava/lang/String;
    .locals 1
    .param p0, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 59
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->key:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->key:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->uri:Landroid/net/Uri;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->generateKey(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private static readAndDiscard(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;JJLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;[BLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;ZLjava/util/concurrent/atomic/AtomicBoolean;)J
    .locals 18
    .param p0, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .param p1, "absoluteStreamPosition"    # J
    .param p3, "length"    # J
    .param p5, "dataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p6, "buffer"    # [B
    .param p7, "priorityTaskManager"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;
    .param p8, "priority"    # I
    .param p9, "progressNotifier"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;
    .param p10, "isLastBlock"    # Z
    .param p11, "isCanceled"    # Ljava/util/concurrent/atomic/AtomicBoolean;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 277
    move-object/from16 v1, p0

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    move-object/from16 v4, p9

    iget-wide v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    sub-long v5, p1, v5

    .line 278
    .local v5, "positionOffset":J
    move-wide v7, v5

    .line 279
    .local v7, "initialPositionOffset":J
    const-wide/16 v9, -0x1

    cmp-long v0, p3, v9

    if-eqz v0, :cond_0

    add-long v11, v5, p3

    goto :goto_0

    :cond_0
    move-wide v11, v9

    .line 281
    .local v11, "endOffset":J
    :goto_0
    if-eqz p7, :cond_1

    .line 283
    invoke-virtual/range {p7 .. p8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;->proceed(I)V

    .line 285
    :cond_1
    invoke-static/range {p11 .. p11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->throwExceptionIfInterruptedOrCancelled(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    .line 287
    const-wide/16 v13, -0x1

    .line 288
    .local v13, "resolvedLength":J
    const/4 v15, 0x0

    .line 289
    .local v15, "isDataSourceOpen":Z
    cmp-long v0, v11, v9

    if-eqz v0, :cond_3

    .line 295
    sub-long v9, v11, v5

    .line 296
    :try_start_0
    invoke-virtual {v1, v5, v6, v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->subrange(JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    move-result-object v0

    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->open(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)J

    move-result-wide v9
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager$PriorityTooLowException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-wide v13, v9

    .line 297
    const/4 v15, 0x1

    .line 303
    goto :goto_1

    .line 335
    .end local v13    # "resolvedLength":J
    .end local v15    # "isDataSourceOpen":Z
    :catchall_0
    move-exception v0

    goto/16 :goto_4

    .line 332
    :catch_0
    move-exception v0

    const-wide/16 v16, -0x1

    goto :goto_5

    .line 298
    .restart local v13    # "resolvedLength":J
    .restart local v15    # "isDataSourceOpen":Z
    :catch_1
    move-exception v0

    .line 299
    .local v0, "exception":Ljava/io/IOException;
    if-eqz p10, :cond_2

    :try_start_1
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->isCausedByPositionOutOfRange(Ljava/io/IOException;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 302
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    goto :goto_1

    .line 300
    :cond_2
    nop

    .end local v5    # "positionOffset":J
    .end local v7    # "initialPositionOffset":J
    .end local v11    # "endOffset":J
    .end local p0    # "dataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .end local p1    # "absoluteStreamPosition":J
    .end local p3    # "length":J
    .end local p5    # "dataSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .end local p6    # "buffer":[B
    .end local p7    # "priorityTaskManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;
    .end local p8    # "priority":I
    .end local p9    # "progressNotifier":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;
    .end local p10    # "isLastBlock":Z
    .end local p11    # "isCanceled":Ljava/util/concurrent/atomic/AtomicBoolean;
    throw v0

    .line 305
    .end local v0    # "exception":Ljava/io/IOException;
    .restart local v5    # "positionOffset":J
    .restart local v7    # "initialPositionOffset":J
    .restart local v11    # "endOffset":J
    .restart local p0    # "dataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .restart local p1    # "absoluteStreamPosition":J
    .restart local p3    # "length":J
    .restart local p5    # "dataSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .restart local p6    # "buffer":[B
    .restart local p7    # "priorityTaskManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;
    .restart local p8    # "priority":I
    .restart local p9    # "progressNotifier":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;
    .restart local p10    # "isLastBlock":Z
    .restart local p11    # "isCanceled":Ljava/util/concurrent/atomic/AtomicBoolean;
    :cond_3
    :goto_1
    if-nez v15, :cond_4

    .line 306
    const-wide/16 v9, -0x1

    invoke-virtual {v1, v5, v6, v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->subrange(JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    move-result-object v0

    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->open(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)J

    move-result-wide v9

    move-wide v13, v9

    .line 308
    :cond_4
    if-eqz p10, :cond_5

    if-eqz v4, :cond_5

    const-wide/16 v16, -0x1

    cmp-long v0, v13, v16

    if-eqz v0, :cond_5

    .line 309
    add-long v9, v5, v13

    invoke-virtual {v4, v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;->onRequestLengthResolved(J)V

    .line 311
    :cond_5
    :goto_2
    cmp-long v0, v5, v11

    if-eqz v0, :cond_9

    .line 312
    invoke-static/range {p11 .. p11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->throwExceptionIfInterruptedOrCancelled(Ljava/util/concurrent/atomic/AtomicBoolean;)V
    :try_end_1
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager$PriorityTooLowException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 313
    nop

    .line 317
    const-wide/16 v16, -0x1

    cmp-long v0, v11, v16

    if-eqz v0, :cond_6

    .line 318
    :try_start_2
    array-length v0, v3

    int-to-long v9, v0

    sub-long v0, v11, v5

    invoke-static {v9, v10, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    goto :goto_3

    .line 319
    :cond_6
    array-length v0, v3

    .line 314
    :goto_3
    const/4 v1, 0x0

    invoke-interface {v2, v3, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->read([BII)I

    move-result v0

    .line 320
    .local v0, "bytesRead":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_7

    .line 321
    if-eqz v4, :cond_9

    .line 322
    invoke-virtual {v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;->onRequestLengthResolved(J)V

    goto :goto_6

    .line 326
    :cond_7
    int-to-long v9, v0

    add-long/2addr v5, v9

    .line 327
    if-eqz v4, :cond_8

    .line 328
    int-to-long v9, v0

    invoke-virtual {v4, v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;->onBytesCached(J)V
    :try_end_2
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager$PriorityTooLowException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 330
    .end local v0    # "bytesRead":I
    :cond_8
    move-object/from16 v1, p0

    goto :goto_2

    .line 332
    .end local v13    # "resolvedLength":J
    .end local v15    # "isDataSourceOpen":Z
    :catch_2
    move-exception v0

    goto :goto_5

    .line 335
    :goto_4
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 336
    throw v0

    .line 335
    :goto_5
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 336
    move-object/from16 v1, p0

    move-wide/from16 v9, v16

    goto/16 :goto_0

    .line 331
    .restart local v13    # "resolvedLength":J
    .restart local v15    # "isDataSourceOpen":Z
    :cond_9
    :goto_6
    sub-long v0, v5, v7

    .line 335
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 331
    return-wide v0
.end method

.method public static remove(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)V
    .locals 1
    .param p0, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "cacheKeyFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;

    .line 352
    invoke-static {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->buildCacheKey(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->remove(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Ljava/lang/String;)V

    .line 353
    return-void
.end method

.method public static remove(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Ljava/lang/String;)V
    .locals 4
    .param p0, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p1, "key"    # Ljava/lang/String;

    .line 365
    invoke-interface {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->getCachedSpans(Ljava/lang/String;)Ljava/util/NavigableSet;

    move-result-object v0

    .line 366
    .local v0, "cachedSpans":Ljava/util/NavigableSet;, "Ljava/util/NavigableSet<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;>;"
    invoke-interface {v0}, Ljava/util/NavigableSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    .line 368
    .local v2, "cachedSpan":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    :try_start_0
    invoke-interface {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->removeSpan(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException; {:try_start_0 .. :try_end_0} :catch_0

    .line 371
    goto :goto_1

    .line 369
    :catch_0
    move-exception v3

    .line 372
    .end local v2    # "cachedSpan":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    :goto_1
    goto :goto_0

    .line 373
    :cond_0
    return-void
.end method

.method private static throwExceptionIfInterruptedOrCancelled(Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 1
    .param p0, "isCanceled"    # Ljava/util/concurrent/atomic/AtomicBoolean;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 397
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    .line 400
    :cond_0
    return-void

    .line 398
    :cond_1
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-direct {v0}, Ljava/lang/InterruptedException;-><init>()V

    throw v0
.end method
