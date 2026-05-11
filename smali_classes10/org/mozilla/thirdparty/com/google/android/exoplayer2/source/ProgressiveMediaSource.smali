.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/BaseMediaSource;
.source "ProgressiveMediaSource.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource$Factory;
    }
.end annotation


# static fields
.field public static final DEFAULT_LOADING_CHECK_INTERVAL_BYTES:I = 0x100000


# instance fields
.field private final continueLoadingCheckIntervalBytes:I

.field private final customCacheKey:Ljava/lang/String;

.field private final dataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

.field private final drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "*>;"
        }
    .end annotation
.end field

.field private final extractorsFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

.field private final loadableLoadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

.field private final tag:Ljava/lang/Object;

.field private timelineDurationUs:J

.field private timelineIsLive:Z

.field private timelineIsSeekable:Z

.field private transferListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

.field private final uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 2
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "dataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .param p3, "extractorsFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;
    .param p5, "loadableLoadErrorHandlingPolicy"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;
    .param p6, "customCacheKey"    # Ljava/lang/String;
    .param p7, "continueLoadingCheckIntervalBytes"    # I
    .param p8, "tag"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "*>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 236
    .local p4, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<*>;"
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/BaseMediaSource;-><init>()V

    .line 237
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->uri:Landroid/net/Uri;

    .line 238
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->dataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

    .line 239
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->extractorsFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

    .line 240
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    .line 241
    iput-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->loadableLoadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 242
    iput-object p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->customCacheKey:Ljava/lang/String;

    .line 243
    iput p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->continueLoadingCheckIntervalBytes:I

    .line 244
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->timelineDurationUs:J

    .line 245
    iput-object p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->tag:Ljava/lang/Object;

    .line 246
    return-void
.end method

.method private notifySourceInfoRefreshed(JZZ)V
    .locals 8
    .param p1, "durationUs"    # J
    .param p3, "isSeekable"    # Z
    .param p4, "isLive"    # Z

    .line 313
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->timelineDurationUs:J

    .line 314
    iput-boolean p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->timelineIsSeekable:Z

    .line 315
    iput-boolean p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->timelineIsLive:Z

    .line 318
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->timelineDurationUs:J

    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->timelineIsSeekable:Z

    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->timelineIsLive:Z

    const/4 v6, 0x0

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->tag:Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;-><init>(JZZZLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->refreshSourceInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    .line 326
    return-void
.end method


# virtual methods
.method public createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    .locals 11
    .param p1, "id"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p2, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .param p3, "startPositionUs"    # J

    .line 268
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->dataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;->createDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    move-result-object v2

    .line 269
    .local v2, "dataSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->transferListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    if-eqz v0, :cond_0

    .line 270
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->transferListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->addTransferListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 272
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->uri:Landroid/net/Uri;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->extractorsFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

    .line 275
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;->createExtractors()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    move-result-object v3

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->loadableLoadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 278
    invoke-virtual/range {p0 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->createEventDispatcher(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    move-result-object v6

    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->customCacheKey:Ljava/lang/String;

    iget v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->continueLoadingCheckIntervalBytes:I

    move-object v7, p0

    move-object v8, p2

    invoke-direct/range {v0 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;-><init>(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$Listener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;Ljava/lang/String;I)V

    .line 272
    return-object v0
.end method

.method public getTag()Ljava/lang/Object;
    .locals 1

    .line 251
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->tag:Ljava/lang/Object;

    return-object v0
.end method

.method public maybeThrowSourceInfoRefreshError()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 264
    return-void
.end method

.method public onSourceInfoRefreshed(JZZ)V
    .locals 2
    .param p1, "durationUs"    # J
    .param p3, "isSeekable"    # Z
    .param p4, "isLive"    # Z

    .line 300
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->timelineDurationUs:J

    goto :goto_0

    :cond_0
    move-wide v0, p1

    .line 301
    .end local p1    # "durationUs":J
    .local v0, "durationUs":J
    :goto_0
    iget-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->timelineDurationUs:J

    cmp-long p1, p1, v0

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->timelineIsSeekable:Z

    if-ne p1, p3, :cond_1

    iget-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->timelineIsLive:Z

    if-ne p1, p4, :cond_1

    .line 305
    return-void

    .line 307
    :cond_1
    invoke-direct {p0, v0, v1, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->notifySourceInfoRefreshed(JZZ)V

    .line 308
    return-void
.end method

.method protected prepareSourceInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V
    .locals 4
    .param p1, "mediaTransferListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    .line 256
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->transferListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    .line 257
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->prepare()V

    .line 258
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->timelineDurationUs:J

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->timelineIsSeekable:Z

    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->timelineIsLive:Z

    invoke-direct {p0, v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->notifySourceInfoRefreshed(JZZ)V

    .line 259
    return-void
.end method

.method public releasePeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 1
    .param p1, "mediaPeriod"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 287
    move-object v0, p1

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;->release()V

    .line 288
    return-void
.end method

.method protected releaseSourceInternal()V
    .locals 1

    .line 292
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->release()V

    .line 293
    return-void
.end method
