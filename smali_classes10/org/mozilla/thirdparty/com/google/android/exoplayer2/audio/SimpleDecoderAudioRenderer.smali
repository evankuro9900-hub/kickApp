.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;
.source "SimpleDecoderAudioRenderer.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer$AudioSinkListener;
    }
.end annotation


# static fields
.field private static final REINITIALIZATION_STATE_NONE:I = 0x0

.field private static final REINITIALIZATION_STATE_SIGNAL_END_OF_STREAM:I = 0x1

.field private static final REINITIALIZATION_STATE_WAIT_END_OF_STREAM:I = 0x2


# instance fields
.field private allowFirstBufferPositionDiscontinuity:Z

.field private allowPositionDiscontinuity:Z

.field private final audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

.field private audioTrackNeedsConfigure:Z

.field private currentPositionUs:J

.field private decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioDecoderException;",
            ">;"
        }
    .end annotation
.end field

.field private decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

.field private decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ">;"
        }
    .end annotation
.end field

.field private decoderReceivedBuffers:Z

.field private decoderReinitializationState:I

.field private drmResourcesAcquired:Z

.field private final drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ">;"
        }
    .end annotation
.end field

.field private encoderDelay:I

.field private encoderPadding:I

.field private final eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

.field private final flagsOnlyBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

.field private inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

.field private inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private inputStreamEnded:Z

.field private outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

.field private outputStreamEnded:Z

.field private final playClearSamplesWithoutKeys:Z

.field private sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ">;"
        }
    .end annotation
.end field

.field private waitingForKeys:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 124
    const/4 v0, 0x0

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    const/4 v1, 0x0

    invoke-direct {p0, v1, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;-><init>(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;)V

    .line 125
    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;)V
    .locals 8
    .param p1, "eventHandler"    # Landroid/os/Handler;
    .param p2, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .param p3, "audioCapabilities"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;

    .line 157
    const/4 v0, 0x0

    new-array v7, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    .end local p1    # "eventHandler":Landroid/os/Handler;
    .end local p2    # "eventListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .end local p3    # "audioCapabilities":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;
    .local v2, "eventHandler":Landroid/os/Handler;
    .local v3, "eventListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .local v4, "audioCapabilities":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;
    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;-><init>(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;)V

    .line 163
    return-void
.end method

.method public varargs constructor <init>(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;)V
    .locals 6
    .param p1, "eventHandler"    # Landroid/os/Handler;
    .param p2, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .param p3, "audioCapabilities"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;
    .param p5, "playClearSamplesWithoutKeys"    # Z
    .param p6, "audioProcessors"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Handler;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ">;Z[",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;",
            ")V"
        }
    .end annotation

    .line 187
    .local p4, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;>;"
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;

    invoke-direct {v5, p3, p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;)V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p4

    move v4, p5

    .end local p1    # "eventHandler":Landroid/os/Handler;
    .end local p2    # "eventListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .end local p4    # "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;>;"
    .end local p5    # "playClearSamplesWithoutKeys":Z
    .local v1, "eventHandler":Landroid/os/Handler;
    .local v2, "eventListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .local v3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;>;"
    .local v4, "playClearSamplesWithoutKeys":Z
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;-><init>(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;)V

    .line 189
    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;)V
    .locals 3
    .param p1, "eventHandler"    # Landroid/os/Handler;
    .param p2, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .param p4, "playClearSamplesWithoutKeys"    # Z
    .param p5, "audioSink"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Handler;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ">;Z",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;",
            ")V"
        }
    .end annotation

    .line 210
    .local p3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;>;"
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;-><init>(I)V

    .line 211
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    .line 212
    iput-boolean p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->playClearSamplesWithoutKeys:Z

    .line 213
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    invoke-direct {v1, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;-><init>(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    .line 214
    iput-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    .line 215
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer$AudioSinkListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer$AudioSinkListener;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer$1;)V

    invoke-interface {p5, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;)V

    .line 216
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->newFlagsOnlyInstance()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->flagsOnlyBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 217
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderReinitializationState:I

    .line 218
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioTrackNeedsConfigure:Z

    .line 219
    return-void
.end method

.method public varargs constructor <init>(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;)V
    .locals 7
    .param p1, "eventHandler"    # Landroid/os/Handler;
    .param p2, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .param p3, "audioProcessors"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    .line 137
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v6, p3

    .end local p1    # "eventHandler":Landroid/os/Handler;
    .end local p2    # "eventListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .end local p3    # "audioProcessors":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    .local v1, "eventHandler":Landroid/os/Handler;
    .local v2, "eventListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .local v6, "audioProcessors":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;-><init>(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;)V

    .line 144
    return-void
.end method

.method static synthetic access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;

    .line 67
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    return-object v0
.end method

.method static synthetic access$202(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;Z)Z
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;
    .param p1, "x1"    # Z

    .line 67
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->allowPositionDiscontinuity:Z

    return p1
.end method

.method private drainOutputBuffer()Z
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;,
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioDecoderException;,
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$ConfigurationException;,
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$InitializationException;,
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException;
        }
    .end annotation

    .line 372
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 373
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->dequeueOutputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

    .line 374
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

    if-nez v0, :cond_0

    .line 375
    return v1

    .line 377
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->skippedOutputBufferCount:I

    if-lez v0, :cond_1

    .line 378
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->skippedOutputBufferCount:I

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->skippedOutputBufferCount:I

    add-int/2addr v2, v3

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->skippedOutputBufferCount:I

    .line 379
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->handleDiscontinuity()V

    .line 383
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->isEndOfStream()Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_3

    .line 384
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderReinitializationState:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_2

    .line 386
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->releaseDecoder()V

    .line 387
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->maybeInitDecoder()V

    .line 389
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioTrackNeedsConfigure:Z

    goto :goto_0

    .line 391
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->release()V

    .line 392
    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

    .line 393
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->processEndOfStream()V

    .line 395
    :goto_0
    return v1

    .line 398
    :cond_3
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioTrackNeedsConfigure:Z

    if-eqz v0, :cond_4

    .line 399
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->getOutputFormat()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    .line 400
    .local v0, "outputFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    iget v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->encoderDelay:I

    iget v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->encoderPadding:I

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-interface/range {v4 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->configure(IIII[III)V

    .line 402
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioTrackNeedsConfigure:Z

    .line 405
    .end local v0    # "outputFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :cond_4
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->data:Ljava/nio/ByteBuffer;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

    iget-wide v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->timeUs:J

    invoke-interface {v0, v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->handleBuffer(Ljava/nio/ByteBuffer;J)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 406
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->renderedOutputBufferCount:I

    add-int/2addr v1, v3

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->renderedOutputBufferCount:I

    .line 407
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->release()V

    .line 408
    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

    .line 409
    return v3

    .line 412
    :cond_5
    return v1
.end method

.method private feedInputBuffer()Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioDecoderException;,
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 416
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderReinitializationState:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_8

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputStreamEnded:Z

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 422
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    if-nez v0, :cond_1

    .line 423
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->dequeueInputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 424
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    if-nez v0, :cond_1

    .line 425
    return v1

    .line 429
    :cond_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderReinitializationState:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v0, v4, :cond_2

    .line 430
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    const/4 v4, 0x4

    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->setFlags(I)V

    .line 431
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queueInputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V

    .line 432
    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 433
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderReinitializationState:I

    .line 434
    return v1

    .line 438
    :cond_2
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->getFormatHolder()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    move-result-object v0

    .line 439
    .local v0, "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->waitingForKeys:Z

    if-eqz v2, :cond_3

    .line 441
    const/4 v2, -0x4

    .local v2, "result":I
    goto :goto_0

    .line 443
    .end local v2    # "result":I
    :cond_3
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {p0, v0, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->readSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I

    move-result v2

    .line 446
    .restart local v2    # "result":I
    :goto_0
    const/4 v5, -0x3

    if-ne v2, v5, :cond_4

    .line 447
    return v1

    .line 449
    :cond_4
    const/4 v5, -0x5

    if-ne v2, v5, :cond_5

    .line 450
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->onInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;)V

    .line 451
    return v4

    .line 453
    :cond_5
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 454
    iput-boolean v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputStreamEnded:Z

    .line 455
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queueInputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V

    .line 456
    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 457
    return v1

    .line 459
    :cond_6
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isEncrypted()Z

    move-result v5

    .line 460
    .local v5, "bufferEncrypted":Z
    invoke-direct {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->shouldWaitForKeys(Z)Z

    move-result v6

    iput-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->waitingForKeys:Z

    .line 461
    iget-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->waitingForKeys:Z

    if-eqz v6, :cond_7

    .line 462
    return v1

    .line 464
    :cond_7
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->flip()V

    .line 465
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->onQueueInputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V

    .line 466
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queueInputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V

    .line 467
    iput-boolean v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderReceivedBuffers:Z

    .line 468
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->inputBufferCount:I

    add-int/2addr v6, v4

    iput v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->inputBufferCount:I

    .line 469
    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 470
    return v4

    .line 419
    .end local v0    # "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .end local v2    # "result":I
    .end local v5    # "bufferEncrypted":Z
    :cond_8
    :goto_1
    return v1
.end method

.method private flushDecoder()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 497
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->waitingForKeys:Z

    .line 498
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderReinitializationState:I

    if-eqz v1, :cond_0

    .line 499
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->releaseDecoder()V

    .line 500
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->maybeInitDecoder()V

    goto :goto_0

    .line 502
    :cond_0
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 503
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

    if-eqz v2, :cond_1

    .line 504
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->release()V

    .line 505
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

    .line 507
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->flush()V

    .line 508
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderReceivedBuffers:Z

    .line 510
    :goto_0
    return-void
.end method

.method private maybeInitDecoder()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 624
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    if-eqz v0, :cond_0

    .line 625
    return-void

    .line 628
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->setDecoderDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 630
    const/4 v0, 0x0

    .line 631
    .local v0, "mediaCrypto":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    if-eqz v1, :cond_3

    .line 632
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getMediaCrypto()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;

    move-result-object v0

    .line 633
    if-nez v0, :cond_2

    .line 634
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getError()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;

    move-result-object v1

    .line 635
    .local v1, "drmError":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;
    if-eqz v1, :cond_1

    goto :goto_0

    .line 640
    :cond_1
    return-void

    .line 646
    .end local v1    # "drmError":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;
    :cond_2
    :goto_0
    move-object v1, v0

    goto :goto_1

    .line 631
    :cond_3
    move-object v1, v0

    .line 646
    .end local v0    # "mediaCrypto":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;
    .local v1, "mediaCrypto":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;
    :goto_1
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 647
    .local v2, "codecInitializingTimestamp":J
    const-string v0, "createAudioDecoder"

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->beginSection(Ljava/lang/String;)V

    .line 648
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->createDecoder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    .line 649
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->endSection()V

    .line 650
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    move-wide v8, v4

    .line 651
    .local v8, "codecInitializedTimestamp":J
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->getName()Ljava/lang/String;

    move-result-object v7

    sub-long v10, v8, v2

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->decoderInitialized(Ljava/lang/String;JJ)V

    .line 653
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->decoderInitCount:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->decoderInitCount:I
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioDecoderException; {:try_start_0 .. :try_end_0} :catch_0

    .line 656
    .end local v2    # "codecInitializingTimestamp":J
    .end local v8    # "codecInitializedTimestamp":J
    nop

    .line 657
    return-void

    .line 654
    :catch_0
    move-exception v0

    .line 655
    .local v0, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioDecoderException;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v2

    throw v2
.end method

.method private onInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;)V
    .locals 4
    .param p1, "formatHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 684
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 685
    .local v0, "newFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget-boolean v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->includesDrmSession:Z

    if-eqz v1, :cond_0

    .line 686
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->drmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->setSourceDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    goto :goto_0

    .line 688
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 689
    invoke-virtual {p0, v1, v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->getUpdatedSourceDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 691
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 692
    .local v1, "oldFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 694
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->canKeepCodec(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 695
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderReceivedBuffers:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 697
    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderReinitializationState:I

    goto :goto_1

    .line 700
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->releaseDecoder()V

    .line 701
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->maybeInitDecoder()V

    .line 702
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioTrackNeedsConfigure:Z

    .line 706
    :cond_2
    :goto_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->encoderDelay:I

    .line 707
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->encoderPadding:I

    .line 709
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->inputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 710
    return-void
.end method

.method private onQueueInputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    .locals 4
    .param p1, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 713
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->allowFirstBufferPositionDiscontinuity:Z

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isDecodeOnly()Z

    move-result v0

    if-nez v0, :cond_1

    .line 717
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->timeUs:J

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->currentPositionUs:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/32 v2, 0x7a120

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 718
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->timeUs:J

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->currentPositionUs:J

    .line 720
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->allowFirstBufferPositionDiscontinuity:Z

    .line 722
    :cond_1
    return-void
.end method

.method private processEndOfStream()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 487
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputStreamEnded:Z

    .line 489
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->playToEndOfStream()V
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 493
    nop

    .line 494
    return-void

    .line 490
    :catch_0
    move-exception v0

    .line 492
    .local v0, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v1

    throw v1
.end method

.method private releaseDecoder()V
    .locals 3

    .line 660
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 661
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

    .line 662
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderReinitializationState:I

    .line 663
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderReceivedBuffers:Z

    .line 664
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    if-eqz v1, :cond_0

    .line 665
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->release()V

    .line 666
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    .line 667
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->decoderReleaseCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->decoderReleaseCount:I

    .line 669
    :cond_0
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->setDecoderDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 670
    return-void
.end method

.method private setDecoderDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ">;)V"
        }
    .end annotation

    .line 678
    .local p1, "session":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->replaceSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 679
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 680
    return-void
.end method

.method private setSourceDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ">;)V"
        }
    .end annotation

    .line 673
    .local p1, "session":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->replaceSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 674
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 675
    return-void
.end method

.method private shouldWaitForKeys(Z)Z
    .locals 4
    .param p1, "bufferEncrypted"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 474
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    if-nez p1, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->playClearSamplesWithoutKeys:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 476
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->playClearSamplesWithoutKeys()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 479
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getState()I

    move-result v0

    .line 480
    .local v0, "drmSessionState":I
    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    .line 483
    const/4 v3, 0x4

    if-eq v0, v3, :cond_1

    move v1, v2

    :cond_1
    return v1

    .line 481
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getError()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v1

    throw v1

    .line 477
    .end local v0    # "drmSessionState":I
    :cond_3
    :goto_0
    return v1
.end method

.method private updateCurrentPosition()V
    .locals 4

    .line 725
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->isEnded()Z

    move-result v1

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->getCurrentPositionUs(Z)J

    move-result-wide v0

    .line 726
    .local v0, "newCurrentPositionUs":J
    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v2, v0, v2

    if-eqz v2, :cond_1

    .line 727
    nop

    .line 728
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->allowPositionDiscontinuity:Z

    if-eqz v2, :cond_0

    .line 729
    move-wide v2, v0

    goto :goto_0

    .line 730
    :cond_0
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->currentPositionUs:J

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    :goto_0
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->currentPositionUs:J

    .line 731
    const/4 v2, 0x0

    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->allowPositionDiscontinuity:Z

    .line 733
    :cond_1
    return-void
.end method


# virtual methods
.method protected canKeepCodec(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z
    .locals 1
    .param p1, "oldFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p2, "newFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 366
    const/4 v0, 0x0

    return v0
.end method

.method protected abstract createDecoder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioDecoderException;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioDecoderException;
        }
    .end annotation
.end method

.method public getMediaClock()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;
    .locals 0

    .line 224
    return-object p0
.end method

.method protected abstract getOutputFormat()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
.end method

.method public getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    .locals 1

    .line 538
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v0

    return-object v0
.end method

.method public getPositionUs()J
    .locals 2

    .line 525
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->getState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 526
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->updateCurrentPosition()V

    .line 528
    :cond_0
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->currentPositionUs:J

    return-wide v0
.end method

.method public handleMessage(ILjava/lang/Object;)V
    .locals 2
    .param p1, "messageType"    # I
    .param p2, "message"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 605
    packed-switch p1, :pswitch_data_0

    .line 618
    :pswitch_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->handleMessage(ILjava/lang/Object;)V

    goto :goto_0

    .line 614
    :pswitch_1
    move-object v0, p2

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;

    .line 615
    .local v0, "auxEffectInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setAuxEffectInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;)V

    .line 616
    goto :goto_0

    .line 610
    .end local v0    # "auxEffectInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;
    :pswitch_2
    move-object v0, p2

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    .line 611
    .local v0, "audioAttributes":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setAudioAttributes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)V

    .line 612
    goto :goto_0

    .line 607
    .end local v0    # "audioAttributes":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;
    :pswitch_3
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    move-object v1, p2

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setVolume(F)V

    .line 608
    nop

    .line 621
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public isEnded()Z
    .locals 1

    .line 514
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputStreamEnded:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->isEnded()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isReady()Z
    .locals 1

    .line 519
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->hasPendingData()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->waitingForKeys:Z

    if-nez v0, :cond_0

    .line 520
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->isSourceReady()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 519
    :goto_1
    return v0
.end method

.method protected onAudioSessionId(I)V
    .locals 0
    .param p1, "audioSessionId"    # I

    .line 321
    return-void
.end method

.method protected onAudioTrackPositionDiscontinuity()V
    .locals 0

    .line 328
    return-void
.end method

.method protected onAudioTrackUnderrun(IJJ)V
    .locals 0
    .param p1, "bufferSize"    # I
    .param p2, "bufferSizeMs"    # J
    .param p4, "elapsedSinceLastFeedMs"    # J

    .line 336
    return-void
.end method

.method protected onDisabled()V
    .locals 3

    .line 583
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 584
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioTrackNeedsConfigure:Z

    .line 585
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->waitingForKeys:Z

    .line 587
    :try_start_0
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->setSourceDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 588
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->releaseDecoder()V

    .line 589
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->reset()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 591
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->disabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 592
    nop

    .line 593
    return-void

    .line 591
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->disabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 592
    throw v0
.end method

.method protected onEnabled(Z)V
    .locals 2
    .param p1, "joining"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 543
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->drmResourcesAcquired:Z

    if-nez v0, :cond_0

    .line 544
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->drmResourcesAcquired:Z

    .line 545
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->prepare()V

    .line 547
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 548
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->enabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 549
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->getConfiguration()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    move-result-object v0

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;->tunnelingAudioSessionId:I

    .line 550
    .local v0, "tunnelingAudioSessionId":I
    nop

    .line 553
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    .line 550
    if-eqz v0, :cond_1

    .line 551
    invoke-interface {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->enableTunnelingV21(I)V

    goto :goto_0

    .line 553
    :cond_1
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->disableTunneling()V

    .line 555
    :goto_0
    return-void
.end method

.method protected onPositionReset(JZ)V
    .locals 1
    .param p1, "positionUs"    # J
    .param p3, "joining"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 559
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->flush()V

    .line 560
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->currentPositionUs:J

    .line 561
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->allowFirstBufferPositionDiscontinuity:Z

    .line 562
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->allowPositionDiscontinuity:Z

    .line 563
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputStreamEnded:Z

    .line 564
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputStreamEnded:Z

    .line 565
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    if-eqz v0, :cond_0

    .line 566
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->flushDecoder()V

    .line 568
    :cond_0
    return-void
.end method

.method protected onReset()V
    .locals 1

    .line 597
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->drmResourcesAcquired:Z

    if-eqz v0, :cond_0

    .line 598
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->drmResourcesAcquired:Z

    .line 599
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->release()V

    .line 601
    :cond_0
    return-void
.end method

.method protected onStarted()V
    .locals 1

    .line 572
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->play()V

    .line 573
    return-void
.end method

.method protected onStopped()V
    .locals 1

    .line 577
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->updateCurrentPosition()V

    .line 578
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->pause()V

    .line 579
    return-void
.end method

.method public render(JJ)V
    .locals 4
    .param p1, "positionUs"    # J
    .param p3, "elapsedRealtimeUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 264
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->outputStreamEnded:Z

    if-eqz v0, :cond_0

    .line 266
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->playToEndOfStream()V
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 269
    nop

    .line 270
    return-void

    .line 267
    :catch_0
    move-exception v0

    .line 268
    .local v0, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v1

    throw v1

    .line 274
    .end local v0    # "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException;
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-nez v0, :cond_3

    .line 276
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->getFormatHolder()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    move-result-object v0

    .line 277
    .local v0, "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->flagsOnlyBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->clear()V

    .line 278
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->flagsOnlyBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->readSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I

    move-result v1

    .line 279
    .local v1, "result":I
    const/4 v3, -0x5

    if-ne v1, v3, :cond_1

    .line 280
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->onInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;)V

    goto :goto_0

    .line 281
    :cond_1
    const/4 v3, -0x4

    if-ne v1, v3, :cond_2

    .line 283
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->flagsOnlyBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v3

    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 284
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputStreamEnded:Z

    .line 285
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->processEndOfStream()V

    .line 286
    return-void

    .line 289
    :cond_2
    return-void

    .line 294
    .end local v0    # "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .end local v1    # "result":I
    :cond_3
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->maybeInitDecoder()V

    .line 296
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    if-eqz v0, :cond_6

    .line 299
    :try_start_1
    const-string v0, "drainAndFeed"

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->beginSection(Ljava/lang/String;)V

    .line 300
    :goto_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->drainOutputBuffer()Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_1

    .line 301
    :cond_4
    :goto_2
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->feedInputBuffer()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    .line 302
    :cond_5
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->endSection()V
    :try_end_1
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioDecoderException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$ConfigurationException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$InitializationException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 306
    nop

    .line 307
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->ensureUpdated()V

    goto :goto_4

    .line 303
    :catch_1
    move-exception v0

    goto :goto_3

    :catch_2
    move-exception v0

    goto :goto_3

    :catch_3
    move-exception v0

    goto :goto_3

    :catch_4
    move-exception v0

    .line 305
    .local v0, "e":Ljava/lang/Exception;
    :goto_3
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v1

    throw v1

    .line 309
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_6
    :goto_4
    return-void
.end method

.method public setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V
    .locals 1
    .param p1, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 533
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    .line 534
    return-void
.end method

.method public final supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 4
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 230
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->isAudio(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 231
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result v0

    return v0

    .line 233
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    invoke-virtual {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->supportsFormatInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v0

    .line 234
    .local v0, "formatSupport":I
    const/4 v2, 0x2

    if-gt v0, v2, :cond_1

    .line 235
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result v1

    return v1

    .line 238
    :cond_1
    sget v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v3, 0x15

    if-lt v2, v3, :cond_2

    const/16 v1, 0x20

    .line 239
    .local v1, "tunnelingSupport":I
    :cond_2
    const/16 v2, 0x8

    invoke-static {v0, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(III)I

    move-result v2

    return v2
.end method

.method protected abstract supportsFormatInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ")I"
        }
    .end annotation
.end method

.method protected final supportsOutput(II)Z
    .locals 1
    .param p1, "channelCount"    # I
    .param p2, "encoding"    # I

    .line 259
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->supportsOutput(II)Z

    move-result v0

    return v0
.end method
