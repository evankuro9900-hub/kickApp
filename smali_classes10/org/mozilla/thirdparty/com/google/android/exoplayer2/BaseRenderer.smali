.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;
.super Ljava/lang/Object;
.source "BaseRenderer.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;


# instance fields
.field private configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

.field private final formatHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

.field private index:I

.field private readingPositionUs:J

.field private state:I

.field private stream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

.field private streamFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private streamIsFinal:Z

.field private streamOffsetUs:J

.field private throwRendererExceptionIsExecuting:Z

.field private final trackType:I


# direct methods
.method public constructor <init>(I)V
    .locals 2
    .param p1, "trackType"    # I

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->trackType:I

    .line 55
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->formatHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    .line 56
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->readingPositionUs:J

    .line 57
    return-void
.end method

.method protected static supportsFormatDrm(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Z
    .locals 1
    .param p1, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "*>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            ")Z"
        }
    .end annotation

    .line 426
    .local p0, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<*>;"
    if-nez p1, :cond_0

    .line 428
    const/4 v0, 0x1

    return v0

    .line 429
    :cond_0
    if-nez p0, :cond_1

    .line 431
    const/4 v0, 0x0

    return v0

    .line 433
    :cond_1
    invoke-interface {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->canAcquireSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method protected final createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
    .locals 3
    .param p1, "cause"    # Ljava/lang/Exception;
    .param p2, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 347
    const/4 v0, 0x4

    .line 348
    .local v0, "formatSupport":I
    if-eqz p2, :cond_0

    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->throwRendererExceptionIsExecuting:Z

    if-nez v1, :cond_0

    .line 350
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->throwRendererExceptionIsExecuting:Z

    .line 352
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v2

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->getFormatSupport(I)I

    move-result v2
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v0, v2

    .line 356
    :goto_0
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->throwRendererExceptionIsExecuting:Z

    .line 357
    goto :goto_1

    .line 356
    :catchall_0
    move-exception v2

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->throwRendererExceptionIsExecuting:Z

    .line 357
    throw v2

    .line 353
    :catch_0
    move-exception v2

    goto :goto_0

    .line 359
    :cond_0
    :goto_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->getIndex()I

    move-result v1

    invoke-static {p1, v1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->createForRenderer(Ljava/lang/Exception;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v1

    return-object v1
.end method

.method public final disable()V
    .locals 3

    .line 162
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->state:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 163
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->formatHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->clear()V

    .line 164
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->state:I

    .line 165
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->stream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 166
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->streamFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 167
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->streamIsFinal:Z

    .line 168
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->onDisabled()V

    .line 169
    return-void
.end method

.method public final enable(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;JZJ)V
    .locals 2
    .param p1, "configuration"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;
    .param p2, "formats"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p3, "stream"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    .param p4, "positionUs"    # J
    .param p6, "joining"    # Z
    .param p7, "offsetUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 89
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->state:I

    const/4 v1, 0x1

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 90
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    .line 91
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->state:I

    .line 92
    invoke-virtual {p0, p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->onEnabled(Z)V

    .line 93
    invoke-virtual {p0, p2, p3, p7, p8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->replaceStream([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;J)V

    .line 94
    invoke-virtual {p0, p4, p5, p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->onPositionReset(JZ)V

    .line 95
    return-void
.end method

.method public final getCapabilities()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;
    .locals 0

    .line 66
    return-object p0
.end method

.method protected final getConfiguration()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;
    .locals 1

    .line 299
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    return-object v0
.end method

.method protected final getFormatHolder()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .locals 1

    .line 286
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->formatHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->clear()V

    .line 287
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->formatHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    return-object v0
.end method

.method protected final getIndex()I
    .locals 1

    .line 335
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->index:I

    return v0
.end method

.method public getMediaClock()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;
    .locals 1

    .line 77
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getReadingPositionUs()J
    .locals 2

    .line 128
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->readingPositionUs:J

    return-wide v0
.end method

.method public final getState()I
    .locals 1

    .line 82
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->state:I

    return v0
.end method

.method public final getStream()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    .locals 1

    .line 118
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->stream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    return-object v0
.end method

.method protected final getStreamFormats()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 1

    .line 292
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->streamFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    return-object v0
.end method

.method public final getTrackType()I
    .locals 1

    .line 61
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->trackType:I

    return v0
.end method

.method protected final getUpdatedSourceDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;
    .locals 4
    .param p1, "oldFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p2, "newFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ">(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "TT;>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<",
            "TT;>;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 310
    .local p3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<TT;>;"
    .local p4, "existingSourceSession":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<TT;>;"
    iget-object v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 311
    if-nez p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    :goto_0
    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 312
    .local v0, "drmInitDataChanged":Z
    if-nez v0, :cond_1

    .line 313
    return-object p4

    .line 315
    :cond_1
    const/4 v1, 0x0

    .line 316
    .local v1, "newSourceDrmSession":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<TT;>;"
    iget-object v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    if-eqz v2, :cond_3

    .line 317
    if-eqz p3, :cond_2

    .line 321
    nop

    .line 323
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Looper;

    iget-object v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 322
    invoke-interface {p3, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->acquireSession(Landroid/os/Looper;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    move-result-object v1

    goto :goto_1

    .line 318
    :cond_2
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Media requires a DrmSessionManager"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v2

    throw v2

    .line 325
    :cond_3
    :goto_1
    if-eqz p4, :cond_4

    .line 326
    invoke-interface {p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->release()V

    .line 328
    :cond_4
    return-object v1
.end method

.method public handleMessage(ILjava/lang/Object;)V
    .locals 0
    .param p1, "what"    # I
    .param p2, "object"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 191
    return-void
.end method

.method public final hasReadStreamToEnd()Z
    .locals 4

    .line 123
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->readingPositionUs:J

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final isCurrentStreamFinal()Z
    .locals 1

    .line 138
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->streamIsFinal:Z

    return v0
.end method

.method protected final isSourceReady()Z
    .locals 1

    .line 412
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->hasReadStreamToEnd()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->streamIsFinal:Z

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->stream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;->isReady()Z

    move-result v0

    :goto_0
    return v0
.end method

.method public final maybeThrowStreamError()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 143
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->stream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;->maybeThrowError()V

    .line 144
    return-void
.end method

.method protected onDisabled()V
    .locals 0

    .line 271
    return-void
.end method

.method protected onEnabled(Z)V
    .locals 0
    .param p1, "joining"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 205
    return-void
.end method

.method protected onPositionReset(JZ)V
    .locals 0
    .param p1, "positionUs"    # J
    .param p3, "joining"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 240
    return-void
.end method

.method protected onReset()V
    .locals 0

    .line 280
    return-void
.end method

.method protected onStarted()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 251
    return-void
.end method

.method protected onStopped()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 262
    return-void
.end method

.method protected onStreamChanged([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;J)V
    .locals 0
    .param p1, "formats"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p2, "offsetUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 222
    return-void
.end method

.method protected final readSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I
    .locals 6
    .param p1, "formatHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .param p2, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .param p3, "formatRequired"    # Z

    .line 379
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->stream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;->readData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I

    move-result v0

    .line 380
    .local v0, "result":I
    const/4 v1, -0x4

    if-ne v0, v1, :cond_2

    .line 381
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 382
    const-wide/high16 v2, -0x8000000000000000L

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->readingPositionUs:J

    .line 383
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->streamIsFinal:Z

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, -0x3

    :goto_0
    return v1

    .line 385
    :cond_1
    iget-wide v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->timeUs:J

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->streamOffsetUs:J

    add-long/2addr v1, v3

    iput-wide v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->timeUs:J

    .line 386
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->readingPositionUs:J

    iget-wide v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->timeUs:J

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->readingPositionUs:J

    goto :goto_1

    .line 387
    :cond_2
    const/4 v1, -0x5

    if-ne v0, v1, :cond_3

    .line 388
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 389
    .local v1, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    const-wide v4, 0x7fffffffffffffffL

    cmp-long v2, v2, v4

    if-eqz v2, :cond_3

    .line 390
    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->streamOffsetUs:J

    add-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->copyWithSubsampleOffsetUs(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v1

    .line 391
    iput-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 394
    .end local v1    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :cond_3
    :goto_1
    return v0
.end method

.method public final replaceStream([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;J)V
    .locals 1
    .param p1, "formats"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p2, "stream"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    .param p3, "offsetUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 107
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->streamIsFinal:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 108
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->stream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 109
    iput-wide p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->readingPositionUs:J

    .line 110
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->streamFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 111
    iput-wide p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->streamOffsetUs:J

    .line 112
    invoke-virtual {p0, p1, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->onStreamChanged([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;J)V

    .line 113
    return-void
.end method

.method public final reset()V
    .locals 1

    .line 173
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->state:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 174
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->formatHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->clear()V

    .line 175
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->onReset()V

    .line 176
    return-void
.end method

.method public final resetPosition(J)V
    .locals 1
    .param p1, "positionUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 148
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->streamIsFinal:Z

    .line 149
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->readingPositionUs:J

    .line 150
    invoke-virtual {p0, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->onPositionReset(JZ)V

    .line 151
    return-void
.end method

.method public final setCurrentStreamFinal()V
    .locals 1

    .line 133
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->streamIsFinal:Z

    .line 134
    return-void
.end method

.method public final setIndex(I)V
    .locals 0
    .param p1, "index"    # I

    .line 71
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->index:I

    .line 72
    return-void
.end method

.method protected skipSource(J)I
    .locals 3
    .param p1, "positionUs"    # J

    .line 405
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->stream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->streamOffsetUs:J

    sub-long v1, p1, v1

    invoke-interface {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;->skipData(J)I

    move-result v0

    return v0
.end method

.method public final start()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 99
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 100
    const/4 v0, 0x2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->state:I

    .line 101
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->onStarted()V

    .line 102
    return-void
.end method

.method public final stop()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 155
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->state:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 156
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->state:I

    .line 157
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->onStopped()V

    .line 158
    return-void
.end method

.method public supportsMixedMimeTypeAdaptation()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 183
    const/4 v0, 0x0

    return v0
.end method
