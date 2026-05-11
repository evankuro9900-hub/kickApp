.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;
.super Ljava/lang/Object;
.source "CacheUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ProgressNotifier"
.end annotation


# instance fields
.field private bytesCached:J

.field private final listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;

.field private requestLength:J


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;)V
    .locals 0
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;

    .line 412
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 413
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;

    .line 414
    return-void
.end method


# virtual methods
.method public init(JJ)V
    .locals 7
    .param p1, "requestLength"    # J
    .param p3, "bytesCached"    # J

    .line 417
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;->requestLength:J

    .line 418
    iput-wide p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;->bytesCached:J

    .line 419
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;

    const-wide/16 v5, 0x0

    move-wide v1, p1

    move-wide v3, p3

    .end local p1    # "requestLength":J
    .end local p3    # "bytesCached":J
    .local v1, "requestLength":J
    .local v3, "bytesCached":J
    invoke-interface/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;->onProgress(JJJ)V

    .line 420
    return-void
.end method

.method public onBytesCached(J)V
    .locals 9
    .param p1, "newBytesCached"    # J

    .line 430
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;->bytesCached:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;->bytesCached:J

    .line 431
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;->requestLength:J

    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;->bytesCached:J

    move-wide v7, p1

    .end local p1    # "newBytesCached":J
    .local v7, "newBytesCached":J
    invoke-interface/range {v2 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;->onProgress(JJJ)V

    .line 432
    return-void
.end method

.method public onRequestLengthResolved(J)V
    .locals 8
    .param p1, "requestLength"    # J

    .line 423
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;->requestLength:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    cmp-long v0, p1, v2

    if-eqz v0, :cond_0

    .line 424
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;->requestLength:J

    .line 425
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressNotifier;->bytesCached:J

    const-wide/16 v6, 0x0

    move-wide v2, p1

    .end local p1    # "requestLength":J
    .local v2, "requestLength":J
    invoke-interface/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;->onProgress(JJJ)V

    goto :goto_0

    .line 423
    .end local v2    # "requestLength":J
    .restart local p1    # "requestLength":J
    :cond_0
    move-wide v2, p1

    .line 427
    .end local p1    # "requestLength":J
    .restart local v2    # "requestLength":J
    :goto_0
    return-void
.end method
