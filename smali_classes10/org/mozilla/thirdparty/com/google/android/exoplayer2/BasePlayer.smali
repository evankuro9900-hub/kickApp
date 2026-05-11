.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;
.super Ljava/lang/Object;
.source "BasePlayer.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;
    }
.end annotation


# instance fields
.field protected final window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    .line 28
    return-void
.end method

.method private getRepeatModeForNavigation()I
    .locals 2

    .line 152
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getRepeatMode()I

    move-result v0

    .line 153
    .local v0, "repeatMode":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    return v1
.end method


# virtual methods
.method public final getBufferedPercentage()I
    .locals 10

    .line 117
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getBufferedPosition()J

    move-result-wide v0

    .line 118
    .local v0, "position":J
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getDuration()J

    move-result-wide v2

    .line 119
    .local v2, "duration":J
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v0, v4

    const/4 v7, 0x0

    if-eqz v6, :cond_2

    cmp-long v4, v2, v4

    if-nez v4, :cond_0

    goto :goto_0

    .line 121
    :cond_0
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    const/16 v5, 0x64

    if-nez v4, :cond_1

    move v7, v5

    goto :goto_1

    :cond_1
    const-wide/16 v8, 0x64

    mul-long/2addr v8, v0

    div-long/2addr v8, v2

    long-to-int v4, v8

    invoke-static {v4, v7, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(III)I

    move-result v7

    goto :goto_1

    .line 120
    :cond_2
    :goto_0
    nop

    .line 119
    :goto_1
    return v7
.end method

.method public final getContentDuration()J
    .locals 3

    .line 144
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getCurrentTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v0

    .line 145
    .local v0, "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 146
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_0

    .line 147
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getCurrentWindowIndex()I

    move-result v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->getDurationMs()J

    move-result-wide v1

    .line 145
    :goto_0
    return-wide v1
.end method

.method public final getCurrentManifest()Ljava/lang/Object;
    .locals 3

    .line 111
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getCurrentTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v0

    .line 112
    .local v0, "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getCurrentWindowIndex()I

    move-result v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v1

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->manifest:Ljava/lang/Object;

    :goto_0
    return-object v1
.end method

.method public final getCurrentTag()Ljava/lang/Object;
    .locals 3

    .line 104
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getCurrentTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v0

    .line 105
    .local v0, "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getCurrentWindowIndex()I

    move-result v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v1

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->tag:Ljava/lang/Object;

    :goto_0
    return-object v1
.end method

.method public final getNextWindowIndex()I
    .locals 4

    .line 85
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getCurrentTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v0

    .line 86
    .local v0, "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 87
    const/4 v1, -0x1

    goto :goto_0

    .line 88
    :cond_0
    nop

    .line 89
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getCurrentWindowIndex()I

    move-result v1

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getRepeatModeForNavigation()I

    move-result v2

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getShuffleModeEnabled()Z

    move-result v3

    .line 88
    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getNextWindowIndex(IIZ)I

    move-result v1

    .line 86
    :goto_0
    return v1
.end method

.method public final getPreviousWindowIndex()I
    .locals 4

    .line 94
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getCurrentTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v0

    .line 95
    .local v0, "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 96
    const/4 v1, -0x1

    goto :goto_0

    .line 97
    :cond_0
    nop

    .line 98
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getCurrentWindowIndex()I

    move-result v1

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getRepeatModeForNavigation()I

    move-result v2

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getShuffleModeEnabled()Z

    move-result v3

    .line 97
    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPreviousWindowIndex(IIZ)I

    move-result v1

    .line 95
    :goto_0
    return v1
.end method

.method public final hasNext()Z
    .locals 2

    .line 67
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getNextWindowIndex()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final hasPrevious()Z
    .locals 2

    .line 54
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getPreviousWindowIndex()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final isCurrentWindowDynamic()Z
    .locals 3

    .line 126
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getCurrentTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v0

    .line 127
    .local v0, "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getCurrentWindowIndex()I

    move-result v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v1

    iget-boolean v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->isDynamic:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final isCurrentWindowLive()Z
    .locals 3

    .line 132
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getCurrentTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v0

    .line 133
    .local v0, "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getCurrentWindowIndex()I

    move-result v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v1

    iget-boolean v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->isLive:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final isCurrentWindowSeekable()Z
    .locals 3

    .line 138
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getCurrentTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v0

    .line 139
    .local v0, "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getCurrentWindowIndex()I

    move-result v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v1

    iget-boolean v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->isSeekable:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final isPlaying()Z
    .locals 2

    .line 32
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getPlaybackState()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 33
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getPlayWhenReady()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 34
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getPlaybackSuppressionReason()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 32
    :goto_0
    return v0
.end method

.method public final next()V
    .locals 2

    .line 72
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getNextWindowIndex()I

    move-result v0

    .line 73
    .local v0, "nextWindowIndex":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 74
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->seekToDefaultPosition(I)V

    .line 76
    :cond_0
    return-void
.end method

.method public final previous()V
    .locals 2

    .line 59
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getPreviousWindowIndex()I

    move-result v0

    .line 60
    .local v0, "previousWindowIndex":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 61
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->seekToDefaultPosition(I)V

    .line 63
    :cond_0
    return-void
.end method

.method public final seekTo(J)V
    .locals 1
    .param p1, "positionMs"    # J

    .line 49
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getCurrentWindowIndex()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->seekTo(IJ)V

    .line 50
    return-void
.end method

.method public final seekToDefaultPosition()V
    .locals 1

    .line 39
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->getCurrentWindowIndex()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->seekToDefaultPosition(I)V

    .line 40
    return-void
.end method

.method public final seekToDefaultPosition(I)V
    .locals 2
    .param p1, "windowIndex"    # I

    .line 44
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    invoke-virtual {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->seekTo(IJ)V

    .line 45
    return-void
.end method

.method public final stop()V
    .locals 1

    .line 80
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;->stop(Z)V

    .line 81
    return-void
.end method
