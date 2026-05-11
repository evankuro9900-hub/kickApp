.class public interface abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;
.super Ljava/lang/Object;
.source "AudioListener.java"


# virtual methods
.method public onAudioAttributesChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)V
    .locals 0
    .param p1, "audioAttributes"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    .line 33
    return-void
.end method

.method public onAudioSessionId(I)V
    .locals 0
    .param p1, "audioSessionId"    # I

    .line 26
    return-void
.end method

.method public onVolumeChanged(F)V
    .locals 0
    .param p1, "volume"    # F

    .line 40
    return-void
.end method
