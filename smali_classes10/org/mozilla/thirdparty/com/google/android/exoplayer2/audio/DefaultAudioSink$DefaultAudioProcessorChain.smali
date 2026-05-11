.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$DefaultAudioProcessorChain;
.super Ljava/lang/Object;
.source "DefaultAudioSink.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$AudioProcessorChain;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DefaultAudioProcessorChain"
.end annotation


# instance fields
.field private final audioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

.field private final silenceSkippingAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SilenceSkippingAudioProcessor;

.field private final sonicAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;


# direct methods
.method public varargs constructor <init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;)V
    .locals 3
    .param p1, "audioProcessors"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    array-length v0, p1

    add-int/lit8 v0, v0, 0x2

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$DefaultAudioProcessorChain;->audioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    .line 129
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$DefaultAudioProcessorChain;->audioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 135
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SilenceSkippingAudioProcessor;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SilenceSkippingAudioProcessor;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$DefaultAudioProcessorChain;->silenceSkippingAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SilenceSkippingAudioProcessor;

    .line 136
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$DefaultAudioProcessorChain;->sonicAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;

    .line 137
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$DefaultAudioProcessorChain;->audioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    array-length v1, p1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$DefaultAudioProcessorChain;->silenceSkippingAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SilenceSkippingAudioProcessor;

    aput-object v2, v0, v1

    .line 138
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$DefaultAudioProcessorChain;->audioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    array-length v1, p1

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$DefaultAudioProcessorChain;->sonicAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;

    aput-object v2, v0, v1

    .line 139
    return-void
.end method


# virtual methods
.method public applyPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    .locals 4
    .param p1, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 148
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$DefaultAudioProcessorChain;->silenceSkippingAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SilenceSkippingAudioProcessor;

    iget-boolean v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->skipSilence:Z

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SilenceSkippingAudioProcessor;->setEnabled(Z)V

    .line 149
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$DefaultAudioProcessorChain;->sonicAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;

    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->speed:F

    .line 150
    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->setSpeed(F)F

    move-result v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$DefaultAudioProcessorChain;->sonicAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;

    iget v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->pitch:F

    .line 151
    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->setPitch(F)F

    move-result v2

    iget-boolean v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->skipSilence:Z

    invoke-direct {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;-><init>(FFZ)V

    .line 149
    return-object v0
.end method

.method public getAudioProcessors()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    .locals 1

    .line 143
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$DefaultAudioProcessorChain;->audioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    return-object v0
.end method

.method public getMediaDuration(J)J
    .locals 2
    .param p1, "playoutDuration"    # J

    .line 157
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$DefaultAudioProcessorChain;->sonicAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->scaleDurationForSpeedup(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getSkippedOutputFrameCount()J
    .locals 2

    .line 162
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$DefaultAudioProcessorChain;->silenceSkippingAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SilenceSkippingAudioProcessor;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SilenceSkippingAudioProcessor;->getSkippedFrames()J

    move-result-wide v0

    return-wide v0
.end method
