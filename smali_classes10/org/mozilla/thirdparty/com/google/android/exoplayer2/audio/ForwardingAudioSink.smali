.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;
.super Ljava/lang/Object;
.source "ForwardingAudioSink.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;


# instance fields
.field private final sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;)V
    .locals 0
    .param p1, "sink"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    .line 29
    return-void
.end method


# virtual methods
.method public configure(IIII[III)V
    .locals 8
    .param p1, "inputEncoding"    # I
    .param p2, "inputChannelCount"    # I
    .param p3, "inputSampleRate"    # I
    .param p4, "specifiedBufferSize"    # I
    .param p5, "outputChannels"    # [I
    .param p6, "trimStartFrames"    # I
    .param p7, "trimEndFrames"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$ConfigurationException;
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    move v7, p7

    .end local p1    # "inputEncoding":I
    .end local p2    # "inputChannelCount":I
    .end local p3    # "inputSampleRate":I
    .end local p4    # "specifiedBufferSize":I
    .end local p5    # "outputChannels":[I
    .end local p6    # "trimStartFrames":I
    .end local p7    # "trimEndFrames":I
    .local v1, "inputEncoding":I
    .local v2, "inputChannelCount":I
    .local v3, "inputSampleRate":I
    .local v4, "specifiedBufferSize":I
    .local v5, "outputChannels":[I
    .local v6, "trimStartFrames":I
    .local v7, "trimEndFrames":I
    invoke-interface/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->configure(IIII[III)V

    .line 64
    return-void
.end method

.method public disableTunneling()V
    .locals 1

    .line 129
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->disableTunneling()V

    .line 130
    return-void
.end method

.method public enableTunnelingV21(I)V
    .locals 1
    .param p1, "tunnelingAudioSessionId"    # I

    .line 124
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->enableTunnelingV21(I)V

    .line 125
    return-void
.end method

.method public flush()V
    .locals 1

    .line 144
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->flush()V

    .line 145
    return-void
.end method

.method public getCurrentPositionUs(Z)J
    .locals 2
    .param p1, "sourceEnded"    # Z

    .line 43
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->getCurrentPositionUs(Z)J

    move-result-wide v0

    return-wide v0
.end method

.method public getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    .locals 1

    .line 104
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v0

    return-object v0
.end method

.method public handleBuffer(Ljava/nio/ByteBuffer;J)Z
    .locals 1
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;
    .param p2, "presentationTimeUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$InitializationException;,
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException;
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->handleBuffer(Ljava/nio/ByteBuffer;J)Z

    move-result v0

    return v0
.end method

.method public handleDiscontinuity()V
    .locals 1

    .line 73
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->handleDiscontinuity()V

    .line 74
    return-void
.end method

.method public hasPendingData()Z
    .locals 1

    .line 94
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->hasPendingData()Z

    move-result v0

    return v0
.end method

.method public isEnded()Z
    .locals 1

    .line 89
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->isEnded()Z

    move-result v0

    return v0
.end method

.method public pause()V
    .locals 1

    .line 139
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->pause()V

    .line 140
    return-void
.end method

.method public play()V
    .locals 1

    .line 68
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->play()V

    .line 69
    return-void
.end method

.method public playToEndOfStream()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException;
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->playToEndOfStream()V

    .line 85
    return-void
.end method

.method public reset()V
    .locals 1

    .line 149
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->reset()V

    .line 150
    return-void
.end method

.method public setAudioAttributes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)V
    .locals 1
    .param p1, "audioAttributes"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    .line 109
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setAudioAttributes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)V

    .line 110
    return-void
.end method

.method public setAudioSessionId(I)V
    .locals 1
    .param p1, "audioSessionId"    # I

    .line 114
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setAudioSessionId(I)V

    .line 115
    return-void
.end method

.method public setAuxEffectInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;)V
    .locals 1
    .param p1, "auxEffectInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;

    .line 119
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setAuxEffectInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;)V

    .line 120
    return-void
.end method

.method public setListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;

    .line 33
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;)V

    .line 34
    return-void
.end method

.method public setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V
    .locals 1
    .param p1, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 99
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    .line 100
    return-void
.end method

.method public setVolume(F)V
    .locals 1
    .param p1, "volume"    # F

    .line 134
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setVolume(F)V

    .line 135
    return-void
.end method

.method public supportsOutput(II)Z
    .locals 1
    .param p1, "channelCount"    # I
    .param p2, "encoding"    # I

    .line 38
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ForwardingAudioSink;->sink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->supportsOutput(II)Z

    move-result v0

    return v0
.end method
