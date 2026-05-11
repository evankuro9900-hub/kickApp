.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;
.super Ljava/lang/Object;
.source "AudioRendererEventListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "EventDispatcher"
.end annotation


# instance fields
.field private final handler:Landroid/os/Handler;

.field private final listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;


# direct methods
.method public constructor <init>(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;)V
    .locals 1
    .param p1, "handler"    # Landroid/os/Handler;
    .param p2, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    if-eqz p2, :cond_0

    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    .line 103
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    .line 104
    return-void
.end method


# virtual methods
.method public audioSessionId(I)V
    .locals 2
    .param p1, "audioSessionId"    # I

    .line 169
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 170
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 172
    :cond_0
    return-void
.end method

.method public audioTrackUnderrun(IJJ)V
    .locals 8
    .param p1, "bufferSize"    # I
    .param p2, "bufferSizeMs"    # J
    .param p4, "elapsedSinceLastFeedMs"    # J

    .line 143
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 144
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher$$ExternalSyntheticLambda3;

    move-object v2, p0

    move v3, p1

    move-wide v4, p2

    move-wide v6, p4

    .end local p1    # "bufferSize":I
    .end local p2    # "bufferSizeMs":J
    .end local p4    # "elapsedSinceLastFeedMs":J
    .local v3, "bufferSize":I
    .local v4, "bufferSizeMs":J
    .local v6, "elapsedSinceLastFeedMs":J
    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;IJJ)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 143
    .end local v3    # "bufferSize":I
    .end local v4    # "bufferSizeMs":J
    .end local v6    # "elapsedSinceLastFeedMs":J
    .restart local p1    # "bufferSize":I
    .restart local p2    # "bufferSizeMs":J
    .restart local p4    # "elapsedSinceLastFeedMs":J
    :cond_0
    move v3, p1

    move-wide v4, p2

    move-wide v6, p4

    .line 149
    .end local p1    # "bufferSize":I
    .end local p2    # "bufferSizeMs":J
    .end local p4    # "elapsedSinceLastFeedMs":J
    .restart local v3    # "bufferSize":I
    .restart local v4    # "bufferSizeMs":J
    .restart local v6    # "elapsedSinceLastFeedMs":J
    :goto_0
    return-void
.end method

.method public decoderInitialized(Ljava/lang/String;JJ)V
    .locals 8
    .param p1, "decoderName"    # Ljava/lang/String;
    .param p2, "initializedTimestampMs"    # J
    .param p4, "initializationDurationMs"    # J

    .line 120
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 121
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher$$ExternalSyntheticLambda0;

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-wide v6, p4

    .end local p1    # "decoderName":Ljava/lang/String;
    .end local p2    # "initializedTimestampMs":J
    .end local p4    # "initializationDurationMs":J
    .local v3, "decoderName":Ljava/lang/String;
    .local v4, "initializedTimestampMs":J
    .local v6, "initializationDurationMs":J
    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;Ljava/lang/String;JJ)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 120
    .end local v3    # "decoderName":Ljava/lang/String;
    .end local v4    # "initializedTimestampMs":J
    .end local v6    # "initializationDurationMs":J
    .restart local p1    # "decoderName":Ljava/lang/String;
    .restart local p2    # "initializedTimestampMs":J
    .restart local p4    # "initializationDurationMs":J
    :cond_0
    move-object v3, p1

    move-wide v4, p2

    move-wide v6, p4

    .line 127
    .end local p1    # "decoderName":Ljava/lang/String;
    .end local p2    # "initializedTimestampMs":J
    .end local p4    # "initializationDurationMs":J
    .restart local v3    # "decoderName":Ljava/lang/String;
    .restart local v4    # "initializedTimestampMs":J
    .restart local v6    # "initializationDurationMs":J
    :goto_0
    return-void
.end method

.method public disabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 2
    .param p1, "counters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 155
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->ensureUpdated()V

    .line 156
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 157
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 163
    :cond_0
    return-void
.end method

.method public enabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 2
    .param p1, "decoderCounters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 110
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 111
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 113
    :cond_0
    return-void
.end method

.method public inputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 2
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 133
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 134
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->handler:Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 136
    :cond_0
    return-void
.end method

.method synthetic lambda$audioSessionId$5$org-mozilla-thirdparty-com-google-android-exoplayer2-audio-AudioRendererEventListener$EventDispatcher(I)V
    .locals 1
    .param p1, "audioSessionId"    # I

    .line 170
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;->onAudioSessionId(I)V

    return-void
.end method

.method synthetic lambda$audioTrackUnderrun$3$org-mozilla-thirdparty-com-google-android-exoplayer2-audio-AudioRendererEventListener$EventDispatcher(IJJ)V
    .locals 7
    .param p1, "bufferSize"    # I
    .param p2, "bufferSizeMs"    # J
    .param p4, "elapsedSinceLastFeedMs"    # J

    .line 146
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    .line 147
    move v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .end local p1    # "bufferSize":I
    .end local p2    # "bufferSizeMs":J
    .end local p4    # "elapsedSinceLastFeedMs":J
    .local v2, "bufferSize":I
    .local v3, "bufferSizeMs":J
    .local v5, "elapsedSinceLastFeedMs":J
    invoke-interface/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;->onAudioSinkUnderrun(IJJ)V

    .line 146
    return-void
.end method

.method synthetic lambda$decoderInitialized$1$org-mozilla-thirdparty-com-google-android-exoplayer2-audio-AudioRendererEventListener$EventDispatcher(Ljava/lang/String;JJ)V
    .locals 7
    .param p1, "decoderName"    # Ljava/lang/String;
    .param p2, "initializedTimestampMs"    # J
    .param p4, "initializationDurationMs"    # J

    .line 123
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    .line 124
    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .end local p1    # "decoderName":Ljava/lang/String;
    .end local p2    # "initializedTimestampMs":J
    .end local p4    # "initializationDurationMs":J
    .local v2, "decoderName":Ljava/lang/String;
    .local v3, "initializedTimestampMs":J
    .local v5, "initializationDurationMs":J
    invoke-interface/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;->onAudioDecoderInitialized(Ljava/lang/String;JJ)V

    .line 123
    return-void
.end method

.method synthetic lambda$disabled$4$org-mozilla-thirdparty-com-google-android-exoplayer2-audio-AudioRendererEventListener$EventDispatcher(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 1
    .param p1, "counters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 159
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->ensureUpdated()V

    .line 160
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;->onAudioDisabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 161
    return-void
.end method

.method synthetic lambda$enabled$0$org-mozilla-thirdparty-com-google-android-exoplayer2-audio-AudioRendererEventListener$EventDispatcher(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 1
    .param p1, "decoderCounters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 111
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;->onAudioEnabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    return-void
.end method

.method synthetic lambda$inputFormatChanged$2$org-mozilla-thirdparty-com-google-android-exoplayer2-audio-AudioRendererEventListener$EventDispatcher(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 1
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 134
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;->onAudioInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    return-void
.end method
