.class public interface abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;
.super Ljava/lang/Object;
.source "Player.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "EventListener"
.end annotation


# virtual methods
.method public onIsPlayingChanged(Z)V
    .locals 0
    .param p1, "isPlaying"    # Z

    .line 433
    return-void
.end method

.method public onLoadingChanged(Z)V
    .locals 0
    .param p1, "isLoading"    # Z

    .line 409
    return-void
.end method

.method public onPlaybackParametersChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V
    .locals 0
    .param p1, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 480
    return-void
.end method

.method public onPlaybackSuppressionReasonChanged(I)V
    .locals 0
    .param p1, "playbackSuppressionReason"    # I

    .line 426
    return-void
.end method

.method public onPlayerError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;)V
    .locals 0
    .param p1, "error"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    .line 456
    return-void
.end method

.method public onPlayerStateChanged(ZI)V
    .locals 0
    .param p1, "playWhenReady"    # Z
    .param p2, "playbackState"    # I

    .line 418
    return-void
.end method

.method public onPositionDiscontinuity(I)V
    .locals 0
    .param p1, "reason"    # I

    .line 470
    return-void
.end method

.method public onRepeatModeChanged(I)V
    .locals 0
    .param p1, "repeatMode"    # I

    .line 440
    return-void
.end method

.method public onSeekProcessed()V
    .locals 0

    .line 487
    return-void
.end method

.method public onShuffleModeEnabledChanged(Z)V
    .locals 0
    .param p1, "shuffleModeEnabled"    # Z

    .line 447
    return-void
.end method

.method public onTimelineChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;I)V
    .locals 3
    .param p1, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .param p2, "reason"    # I

    .line 365
    const/4 v0, 0x0

    .line 366
    .local v0, "manifest":Ljava/lang/Object;
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 368
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;-><init>()V

    .line 369
    .local v1, "window":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v2

    iget-object v0, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->manifest:Ljava/lang/Object;

    .line 372
    .end local v1    # "window":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    :cond_0
    invoke-interface {p0, p1, v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;->onTimelineChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Ljava/lang/Object;I)V

    .line 373
    return-void
.end method

.method public onTimelineChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Ljava/lang/Object;I)V
    .locals 0
    .param p1, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .param p2, "manifest"    # Ljava/lang/Object;
    .param p3, "reason"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 392
    return-void
.end method

.method public onTracksChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;)V
    .locals 0
    .param p1, "trackGroups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .param p2, "trackSelections"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    .line 402
    return-void
.end method
