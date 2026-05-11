.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;
.super Ljava/lang/Object;
.source "NoSampleRenderer.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;


# instance fields
.field private configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

.field private index:I

.field private state:I

.field private stream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

.field private streamIsFinal:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final disable()V
    .locals 3

    .line 162
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->state:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 163
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->state:I

    .line 164
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->stream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 165
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->streamIsFinal:Z

    .line 166
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->onDisabled()V

    .line 167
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

    .line 82
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->state:I

    const/4 v1, 0x1

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 83
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    .line 84
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->state:I

    .line 85
    invoke-virtual {p0, p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->onEnabled(Z)V

    .line 86
    invoke-virtual {p0, p2, p3, p7, p8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->replaceStream([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;J)V

    .line 87
    invoke-virtual {p0, p4, p5, p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->onPositionReset(JZ)V

    .line 88
    return-void
.end method

.method public final getCapabilities()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;
    .locals 0

    .line 44
    return-object p0
.end method

.method protected final getConfiguration()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;
    .locals 1

    .line 296
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    return-object v0
.end method

.method protected final getIndex()I
    .locals 1

    .line 303
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->index:I

    return v0
.end method

.method public getMediaClock()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;
    .locals 1

    .line 55
    const/4 v0, 0x0

    return-object v0
.end method

.method public getReadingPositionUs()J
    .locals 2

    .line 130
    const-wide/high16 v0, -0x8000000000000000L

    return-wide v0
.end method

.method public final getState()I
    .locals 1

    .line 60
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->state:I

    return v0
.end method

.method public final getStream()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    .locals 1

    .line 120
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->stream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    return-object v0
.end method

.method public final getTrackType()I
    .locals 1

    .line 39
    const/4 v0, 0x6

    return v0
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

    .line 204
    return-void
.end method

.method public final hasReadStreamToEnd()Z
    .locals 1

    .line 125
    const/4 v0, 0x1

    return v0
.end method

.method public final isCurrentStreamFinal()Z
    .locals 1

    .line 140
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->streamIsFinal:Z

    return v0
.end method

.method public isEnded()Z
    .locals 1

    .line 182
    const/4 v0, 0x1

    return v0
.end method

.method public isReady()Z
    .locals 1

    .line 177
    const/4 v0, 0x1

    return v0
.end method

.method public final maybeThrowStreamError()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 145
    return-void
.end method

.method protected onDisabled()V
    .locals 0

    .line 277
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

    .line 218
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

    .line 246
    return-void
.end method

.method protected onRendererOffsetChanged(J)V
    .locals 0
    .param p1, "offsetUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 231
    return-void
.end method

.method protected onReset()V
    .locals 0

    .line 286
    return-void
.end method

.method protected onStarted()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 257
    return-void
.end method

.method protected onStopped()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 268
    return-void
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

    .line 112
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->streamIsFinal:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 113
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->stream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 114
    invoke-virtual {p0, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->onRendererOffsetChanged(J)V

    .line 115
    return-void
.end method

.method public final reset()V
    .locals 1

    .line 171
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->state:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 172
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->onReset()V

    .line 173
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

    .line 149
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->streamIsFinal:Z

    .line 150
    invoke-virtual {p0, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->onPositionReset(JZ)V

    .line 151
    return-void
.end method

.method public final setCurrentStreamFinal()V
    .locals 1

    .line 135
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->streamIsFinal:Z

    .line 136
    return-void
.end method

.method public final setIndex(I)V
    .locals 0
    .param p1, "index"    # I

    .line 49
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->index:I

    .line 50
    return-void
.end method

.method public final start()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 92
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 93
    const/4 v0, 0x2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->state:I

    .line 94
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->onStarted()V

    .line 95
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
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->state:I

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
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->state:I

    .line 157
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/NoSampleRenderer;->onStopped()V

    .line 158
    return-void
.end method

.method public supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 1
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 190
    const/4 v0, 0x0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result v0

    return v0
.end method

.method public supportsMixedMimeTypeAdaptation()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 196
    const/4 v0, 0x0

    return v0
.end method
