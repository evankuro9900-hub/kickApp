.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;
.super Ljava/lang/Object;
.source "DefaultMediaClock.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock$PlaybackParameterListener;
    }
.end annotation


# instance fields
.field private isUsingStandaloneClock:Z

.field private final listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock$PlaybackParameterListener;

.field private rendererClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;

.field private rendererClockSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

.field private final standaloneClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;

.field private standaloneClockIsStarted:Z


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock$PlaybackParameterListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock$PlaybackParameterListener;
    .param p2, "clock"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock$PlaybackParameterListener;

    .line 61
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;

    invoke-direct {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;

    .line 62
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->isUsingStandaloneClock:Z

    .line 63
    return-void
.end method

.method private shouldUseStandaloneClock(Z)Z
    .locals 1
    .param p1, "isReadingAhead"    # Z

    .line 192
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClockSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClockSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    .line 193
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->isEnded()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClockSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    .line 194
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->isReady()Z

    move-result v0

    if-nez v0, :cond_0

    if-nez p1, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClockSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    .line 195
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->hasReadStreamToEnd()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 192
    :goto_1
    return v0
.end method

.method private syncClocks(Z)V
    .locals 4
    .param p1, "isReadingAhead"    # Z

    .line 159
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->shouldUseStandaloneClock(Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 160
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->isUsingStandaloneClock:Z

    .line 161
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClockIsStarted:Z

    if-eqz v0, :cond_0

    .line 162
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;->start()V

    .line 164
    :cond_0
    return-void

    .line 166
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;->getPositionUs()J

    move-result-wide v0

    .line 167
    .local v0, "rendererClockPositionUs":J
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->isUsingStandaloneClock:Z

    if-eqz v2, :cond_3

    .line 169
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;->getPositionUs()J

    move-result-wide v2

    cmp-long v2, v0, v2

    if-gez v2, :cond_2

    .line 170
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;->stop()V

    .line 171
    return-void

    .line 173
    :cond_2
    const/4 v2, 0x0

    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->isUsingStandaloneClock:Z

    .line 174
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClockIsStarted:Z

    if-eqz v2, :cond_3

    .line 175
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;->start()V

    .line 179
    :cond_3
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;

    invoke-virtual {v2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;->resetPosition(J)V

    .line 180
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;->getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v2

    .line 181
    .local v2, "playbackParameters":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;->getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 182
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;

    invoke-virtual {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;->setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    .line 183
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock$PlaybackParameterListener;

    invoke-interface {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock$PlaybackParameterListener;->onPlaybackParametersChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    .line 185
    :cond_4
    return-void
.end method


# virtual methods
.method public getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    .locals 1

    .line 153
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;

    if-eqz v0, :cond_0

    .line 154
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;->getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v0

    goto :goto_0

    .line 155
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;->getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v0

    .line 153
    :goto_0
    return-object v0
.end method

.method public getPositionUs()J
    .locals 2

    .line 139
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->isUsingStandaloneClock:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;->getPositionUs()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;->getPositionUs()J

    move-result-wide v0

    :goto_0
    return-wide v0
.end method

.method public onRendererDisabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;)V
    .locals 1
    .param p1, "renderer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    .line 118
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClockSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    if-ne p1, v0, :cond_0

    .line 119
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;

    .line 120
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClockSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    .line 121
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->isUsingStandaloneClock:Z

    .line 123
    :cond_0
    return-void
.end method

.method public onRendererEnabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;)V
    .locals 3
    .param p1, "renderer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 99
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getMediaClock()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;

    move-result-object v0

    .line 100
    .local v0, "rendererMediaClock":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;
    if-eqz v0, :cond_1

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;

    if-eq v0, v1, :cond_1

    .line 101
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;

    if-nez v1, :cond_0

    .line 105
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;

    .line 106
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClockSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    .line 107
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;->getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;->setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    goto :goto_0

    .line 102
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Multiple renderer media clocks enabled."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->createForUnexpected(Ljava/lang/RuntimeException;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v1

    throw v1

    .line 109
    :cond_1
    :goto_0
    return-void
.end method

.method public resetPosition(J)V
    .locals 1
    .param p1, "positionUs"    # J

    .line 87
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;->resetPosition(J)V

    .line 88
    return-void
.end method

.method public setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V
    .locals 1
    .param p1, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 144
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;

    if-eqz v0, :cond_0

    .line 145
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;->setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    .line 146
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->rendererClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;->getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object p1

    .line 148
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;->setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    .line 149
    return-void
.end method

.method public start()V
    .locals 1

    .line 69
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClockIsStarted:Z

    .line 70
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;->start()V

    .line 71
    return-void
.end method

.method public stop()V
    .locals 1

    .line 77
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClockIsStarted:Z

    .line 78
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->standaloneClock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/StandaloneMediaClock;->stop()V

    .line 79
    return-void
.end method

.method public syncAndGetPositionUs(Z)J
    .locals 2
    .param p1, "isReadingAhead"    # Z

    .line 131
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->syncClocks(Z)V

    .line 132
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultMediaClock;->getPositionUs()J

    move-result-wide v0

    return-wide v0
.end method
