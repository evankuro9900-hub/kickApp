.class public interface abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
.super Ljava/lang/Object;
.source "AudioRendererEventListener.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;
    }
.end annotation


# virtual methods
.method public onAudioDecoderInitialized(Ljava/lang/String;JJ)V
    .locals 0
    .param p1, "decoderName"    # Ljava/lang/String;
    .param p2, "initializedTimestampMs"    # J
    .param p4, "initializationDurationMs"    # J

    .line 59
    return-void
.end method

.method public onAudioDisabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 0
    .param p1, "counters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 85
    return-void
.end method

.method public onAudioEnabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 0
    .param p1, "counters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 41
    return-void
.end method

.method public onAudioInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 0
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 66
    return-void
.end method

.method public onAudioSessionId(I)V
    .locals 0
    .param p1, "audioSessionId"    # I

    .line 48
    return-void
.end method

.method public onAudioSinkUnderrun(IJJ)V
    .locals 0
    .param p1, "bufferSize"    # I
    .param p2, "bufferSizeMs"    # J
    .param p4, "elapsedSinceLastFeedMs"    # J

    .line 78
    return-void
.end method
