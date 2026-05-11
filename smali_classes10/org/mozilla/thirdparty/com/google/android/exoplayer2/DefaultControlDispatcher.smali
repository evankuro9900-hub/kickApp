.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultControlDispatcher;
.super Ljava/lang/Object;
.source "DefaultControlDispatcher.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ControlDispatcher;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dispatchSeekTo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;IJ)Z
    .locals 1
    .param p1, "player"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;
    .param p2, "windowIndex"    # I
    .param p3, "positionMs"    # J

    .line 34
    invoke-interface {p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;->seekTo(IJ)V

    .line 35
    const/4 v0, 0x1

    return v0
.end method

.method public dispatchSetPlayWhenReady(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;Z)Z
    .locals 1
    .param p1, "player"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;
    .param p2, "playWhenReady"    # Z

    .line 28
    invoke-interface {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;->setPlayWhenReady(Z)V

    .line 29
    const/4 v0, 0x1

    return v0
.end method

.method public dispatchSetRepeatMode(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;I)Z
    .locals 1
    .param p1, "player"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;
    .param p2, "repeatMode"    # I

    .line 40
    invoke-interface {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;->setRepeatMode(I)V

    .line 41
    const/4 v0, 0x1

    return v0
.end method

.method public dispatchSetShuffleModeEnabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;Z)Z
    .locals 1
    .param p1, "player"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;
    .param p2, "shuffleModeEnabled"    # Z

    .line 46
    invoke-interface {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;->setShuffleModeEnabled(Z)V

    .line 47
    const/4 v0, 0x1

    return v0
.end method

.method public dispatchStop(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;Z)Z
    .locals 1
    .param p1, "player"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;
    .param p2, "reset"    # Z

    .line 52
    invoke-interface {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;->stop(Z)V

    .line 53
    const/4 v0, 0x1

    return v0
.end method
