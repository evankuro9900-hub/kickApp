.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;
.source "SimpleDecoderVideoRenderer.java"


# static fields
.field private static final REINITIALIZATION_STATE_NONE:I = 0x0

.field private static final REINITIALIZATION_STATE_SIGNAL_END_OF_STREAM:I = 0x1

.field private static final REINITIALIZATION_STATE_WAIT_END_OF_STREAM:I = 0x2


# instance fields
.field private final allowedJoiningTimeMs:J

.field private buffersInCodecCount:I

.field private consecutiveDroppedFrameCount:I

.field private decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderException;",
            ">;"
        }
    .end annotation
.end field

.field protected decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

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

.field private droppedFrameAccumulationStartTimeMs:J

.field private droppedFrames:I

.field private final eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

.field private final flagsOnlyBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

.field private final formatQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;"
        }
    .end annotation
.end field

.field private initialPositionUs:J

.field private inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

.field private inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private inputStreamEnded:Z

.field private joiningDeadlineMs:J

.field private lastRenderTimeUs:J

.field private final maxDroppedFramesToNotify:I

.field private outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

.field private outputBufferRenderer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;

.field private outputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private outputMode:I

.field private outputStreamEnded:Z

.field private outputStreamOffsetUs:J

.field private final playClearSamplesWithoutKeys:Z

.field private renderedFirstFrame:Z

.field private reportedHeight:I

.field private reportedWidth:I

.field private sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ">;"
        }
    .end annotation
.end field

.field private surface:Landroid/view/Surface;

.field private waitingForFirstSampleInFormat:Z

.field private waitingForKeys:Z


# direct methods
.method protected constructor <init>(JLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Z)V
    .locals 2
    .param p1, "allowedJoiningTimeMs"    # J
    .param p3, "eventHandler"    # Landroid/os/Handler;
    .param p4, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    .param p5, "maxDroppedFramesToNotify"    # I
    .param p7, "playClearSamplesWithoutKeys"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Landroid/os/Handler;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;",
            "I",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ">;Z)V"
        }
    .end annotation

    .line 144
    .local p6, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;>;"
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;-><init>(I)V

    .line 145
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->allowedJoiningTimeMs:J

    .line 146
    iput p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->maxDroppedFramesToNotify:I

    .line 147
    iput-object p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    .line 148
    iput-boolean p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->playClearSamplesWithoutKeys:Z

    .line 149
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->joiningDeadlineMs:J

    .line 150
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->clearReportedVideoSize()V

    .line 151
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->formatQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;

    .line 152
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->newFlagsOnlyInstance()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->flagsOnlyBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 153
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    invoke-direct {v0, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;-><init>(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    .line 154
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderReinitializationState:I

    .line 155
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputMode:I

    .line 156
    return-void
.end method

.method private clearRenderedFirstFrame()V
    .locals 1

    .line 916
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->renderedFirstFrame:Z

    .line 917
    return-void
.end method

.method private clearReportedVideoSize()V
    .locals 1

    .line 933
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->reportedWidth:I

    .line 934
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->reportedHeight:I

    .line 935
    return-void
.end method

.method private drainOutputBuffer(JJ)Z
    .locals 5
    .param p1, "positionUs"    # J
    .param p3, "elapsedRealtimeUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;,
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderException;
        }
    .end annotation

    .line 778
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 779
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->dequeueOutputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    .line 780
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    if-nez v0, :cond_0

    .line 781
    return v1

    .line 783
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->skippedOutputBufferCount:I

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->skippedOutputBufferCount:I

    add-int/2addr v2, v3

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->skippedOutputBufferCount:I

    .line 784
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->buffersInCodecCount:I

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->skippedOutputBufferCount:I

    sub-int/2addr v0, v2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->buffersInCodecCount:I

    .line 787
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->isEndOfStream()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 788
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderReinitializationState:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_2

    .line 790
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->releaseDecoder()V

    .line 791
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->maybeInitDecoder()V

    goto :goto_0

    .line 793
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->release()V

    .line 794
    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    .line 795
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputStreamEnded:Z

    .line 797
    :goto_0
    return v1

    .line 800
    :cond_3
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->processOutputBuffer(JJ)Z

    move-result v0

    .line 801
    .local v0, "processedOutputBuffer":Z
    if-eqz v0, :cond_4

    .line 802
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    iget-wide v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->timeUs:J

    invoke-virtual {p0, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->onProcessedOutputBuffer(J)V

    .line 803
    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    .line 805
    :cond_4
    return v0
.end method

.method private feedInputBuffer()Z
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderException;,
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 702
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderReinitializationState:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_9

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputStreamEnded:Z

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 709
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    if-nez v0, :cond_1

    .line 710
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->dequeueInputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    .line 711
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    if-nez v0, :cond_1

    .line 712
    return v1

    .line 716
    :cond_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderReinitializationState:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v0, v4, :cond_2

    .line 717
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    const/4 v4, 0x4

    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;->setFlags(I)V

    .line 718
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queueInputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V

    .line 719
    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    .line 720
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderReinitializationState:I

    .line 721
    return v1

    .line 725
    :cond_2
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->getFormatHolder()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    move-result-object v0

    .line 726
    .local v0, "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->waitingForKeys:Z

    if-eqz v2, :cond_3

    .line 728
    const/4 v2, -0x4

    .local v2, "result":I
    goto :goto_0

    .line 730
    .end local v2    # "result":I
    :cond_3
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    invoke-virtual {p0, v0, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->readSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I

    move-result v2

    .line 733
    .restart local v2    # "result":I
    :goto_0
    const/4 v5, -0x3

    if-ne v2, v5, :cond_4

    .line 734
    return v1

    .line 736
    :cond_4
    const/4 v5, -0x5

    if-ne v2, v5, :cond_5

    .line 737
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->onInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;)V

    .line 738
    return v4

    .line 740
    :cond_5
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;->isEndOfStream()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 741
    iput-boolean v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputStreamEnded:Z

    .line 742
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queueInputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V

    .line 743
    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    .line 744
    return v1

    .line 746
    :cond_6
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;->isEncrypted()Z

    move-result v5

    .line 747
    .local v5, "bufferEncrypted":Z
    invoke-direct {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->shouldWaitForKeys(Z)Z

    move-result v6

    iput-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->waitingForKeys:Z

    .line 748
    iget-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->waitingForKeys:Z

    if-eqz v6, :cond_7

    .line 749
    return v1

    .line 751
    :cond_7
    iget-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->waitingForFirstSampleInFormat:Z

    if-eqz v6, :cond_8

    .line 752
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->formatQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    iget-wide v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;->timeUs:J

    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v6, v7, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;->add(JLjava/lang/Object;)V

    .line 753
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->waitingForFirstSampleInFormat:Z

    .line 755
    :cond_8
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;->flip()V

    .line 756
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    iput-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    .line 757
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->onQueueInputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;)V

    .line 758
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    invoke-virtual {v1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queueInputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V

    .line 759
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->buffersInCodecCount:I

    add-int/2addr v1, v4

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->buffersInCodecCount:I

    .line 760
    iput-boolean v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderReceivedBuffers:Z

    .line 761
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->inputBufferCount:I

    add-int/2addr v6, v4

    iput v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->inputBufferCount:I

    .line 762
    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    .line 763
    return v4

    .line 706
    .end local v0    # "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .end local v2    # "result":I
    .end local v5    # "bufferEncrypted":Z
    :cond_9
    :goto_1
    return v1
.end method

.method private hasOutput()Z
    .locals 2

    .line 870
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputMode:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isBufferLate(J)Z
    .locals 2
    .param p0, "earlyUs"    # J

    .line 968
    const-wide/16 v0, -0x7530

    cmp-long v0, p0, v0

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isBufferVeryLate(J)Z
    .locals 2
    .param p0, "earlyUs"    # J

    .line 973
    const-wide/32 v0, -0x7a120

    cmp-long v0, p0, v0

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private maybeInitDecoder()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 665
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    if-eqz v0, :cond_0

    .line 666
    return-void

    .line 669
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->setDecoderDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 671
    const/4 v0, 0x0

    .line 672
    .local v0, "mediaCrypto":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    if-eqz v1, :cond_3

    .line 673
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getMediaCrypto()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;

    move-result-object v0

    .line 674
    if-nez v0, :cond_2

    .line 675
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getError()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;

    move-result-object v1

    .line 676
    .local v1, "drmError":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;
    if-eqz v1, :cond_1

    goto :goto_0

    .line 681
    :cond_1
    return-void

    .line 687
    .end local v1    # "drmError":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;
    :cond_2
    :goto_0
    move-object v1, v0

    goto :goto_1

    .line 672
    :cond_3
    move-object v1, v0

    .line 687
    .end local v0    # "mediaCrypto":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;
    .local v1, "mediaCrypto":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;
    :goto_1
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 688
    .local v2, "decoderInitializingTimestamp":J
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->createDecoder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    .line 689
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputMode:I

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->setDecoderOutputMode(I)V

    .line 690
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    move-wide v8, v4

    .line 691
    .local v8, "decoderInitializedTimestamp":J
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    .line 692
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->getName()Ljava/lang/String;

    move-result-object v7

    sub-long v10, v8, v2

    .line 691
    move-object v6, p0

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->onDecoderInitialized(Ljava/lang/String;JJ)V

    .line 695
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->decoderInitCount:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->decoderInitCount:I
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderException; {:try_start_0 .. :try_end_0} :catch_0

    .line 698
    .end local v2    # "decoderInitializingTimestamp":J
    .end local v8    # "decoderInitializedTimestamp":J
    nop

    .line 699
    return-void

    .line 696
    :catch_0
    move-exception v0

    .line 697
    .local v0, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderException;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v2

    throw v2
.end method

.method private maybeNotifyDroppedFrames()V
    .locals 6

    .line 957
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->droppedFrames:I

    if-lez v0, :cond_0

    .line 958
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 959
    .local v0, "now":J
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->droppedFrameAccumulationStartTimeMs:J

    sub-long v2, v0, v2

    .line 960
    .local v2, "elapsedMs":J
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->droppedFrames:I

    invoke-virtual {v4, v5, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->droppedFrames(IJ)V

    .line 961
    const/4 v4, 0x0

    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->droppedFrames:I

    .line 962
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->droppedFrameAccumulationStartTimeMs:J

    .line 964
    .end local v0    # "now":J
    .end local v2    # "elapsedMs":J
    :cond_0
    return-void
.end method

.method private maybeNotifyRenderedFirstFrame()V
    .locals 2

    .line 920
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->renderedFirstFrame:Z

    if-nez v0, :cond_0

    .line 921
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->renderedFirstFrame:Z

    .line 922
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->surface:Landroid/view/Surface;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->renderedFirstFrame(Landroid/view/Surface;)V

    .line 924
    :cond_0
    return-void
.end method

.method private maybeNotifyVideoSizeChanged(II)V
    .locals 3
    .param p1, "width"    # I
    .param p2, "height"    # I

    .line 938
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->reportedWidth:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->reportedHeight:I

    if-eq v0, p2, :cond_1

    .line 939
    :cond_0
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->reportedWidth:I

    .line 940
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->reportedHeight:I

    .line 941
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, p1, p2, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->videoSizeChanged(IIIF)V

    .line 944
    :cond_1
    return-void
.end method

.method private maybeRenotifyRenderedFirstFrame()V
    .locals 2

    .line 927
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->renderedFirstFrame:Z

    if-eqz v0, :cond_0

    .line 928
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->surface:Landroid/view/Surface;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->renderedFirstFrame(Landroid/view/Surface;)V

    .line 930
    :cond_0
    return-void
.end method

.method private maybeRenotifyVideoSizeChanged()V
    .locals 5

    .line 947
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->reportedWidth:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->reportedHeight:I

    if-eq v0, v1, :cond_1

    .line 948
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->reportedWidth:I

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->reportedHeight:I

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->videoSizeChanged(IIIF)V

    .line 954
    :cond_1
    return-void
.end method

.method private onOutputChanged()V
    .locals 2

    .line 875
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->maybeRenotifyVideoSizeChanged()V

    .line 877
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->clearRenderedFirstFrame()V

    .line 878
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->getState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 879
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->setJoiningDeadlineMs()V

    .line 881
    :cond_0
    return-void
.end method

.method private onOutputRemoved()V
    .locals 0

    .line 884
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->clearReportedVideoSize()V

    .line 885
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->clearRenderedFirstFrame()V

    .line 886
    return-void
.end method

.method private onOutputReset()V
    .locals 0

    .line 891
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->maybeRenotifyVideoSizeChanged()V

    .line 892
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->maybeRenotifyRenderedFirstFrame()V

    .line 893
    return-void
.end method

.method private processOutputBuffer(JJ)Z
    .locals 17
    .param p1, "positionUs"    # J
    .param p3, "elapsedRealtimeUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;,
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderException;
        }
    .end annotation

    .line 820
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    iget-wide v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->initialPositionUs:J

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v5, v5, v7

    if-nez v5, :cond_0

    .line 821
    iput-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->initialPositionUs:J

    .line 824
    :cond_0
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    iget-wide v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->timeUs:J

    sub-long/2addr v5, v1

    .line 825
    .local v5, "earlyUs":J
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->hasOutput()Z

    move-result v7

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-nez v7, :cond_2

    .line 827
    invoke-static {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->isBufferLate(J)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 828
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->skipOutputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;)V

    .line 829
    return v8

    .line 831
    :cond_1
    return v9

    .line 834
    :cond_2
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    iget-wide v10, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->timeUs:J

    iget-wide v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputStreamOffsetUs:J

    sub-long/2addr v10, v12

    .line 835
    .local v10, "presentationTimeUs":J
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->formatQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;

    invoke-virtual {v7, v10, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;->pollFloor(J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 836
    .local v7, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    if-eqz v7, :cond_3

    .line 837
    iput-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 840
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    const-wide/16 v14, 0x3e8

    mul-long/2addr v12, v14

    .line 841
    .local v12, "elapsedRealtimeNowUs":J
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->getState()I

    move-result v14

    const/4 v15, 0x2

    if-ne v14, v15, :cond_4

    move v14, v8

    goto :goto_0

    :cond_4
    move v14, v9

    .line 842
    .local v14, "isStarted":Z
    :goto_0
    iget-boolean v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->renderedFirstFrame:Z

    if-eqz v15, :cond_c

    if-eqz v14, :cond_5

    move v15, v8

    move/from16 v16, v9

    iget-wide v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->lastRenderTimeUs:J

    sub-long v8, v12, v8

    .line 844
    invoke-virtual {v0, v5, v6, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->shouldForceRenderOutputBuffer(JJ)Z

    move-result v8

    if-eqz v8, :cond_6

    goto :goto_2

    .line 842
    :cond_5
    move v15, v8

    move/from16 v16, v9

    .line 849
    :cond_6
    if-eqz v14, :cond_b

    iget-wide v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->initialPositionUs:J

    cmp-long v8, v1, v8

    if-nez v8, :cond_7

    goto :goto_1

    .line 853
    :cond_7
    invoke-virtual {v0, v5, v6, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->shouldDropBuffersToKeyframe(JJ)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 854
    invoke-virtual/range {p0 .. p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->maybeDropBuffersToKeyframe(J)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 855
    return v16

    .line 856
    :cond_8
    invoke-virtual {v0, v5, v6, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->shouldDropOutputBuffer(JJ)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 857
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    invoke-virtual {v0, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->dropOutputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;)V

    .line 858
    return v15

    .line 861
    :cond_9
    const-wide/16 v8, 0x7530

    cmp-long v8, v5, v8

    if-gez v8, :cond_a

    .line 862
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v0, v8, v10, v11, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->renderOutputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 863
    return v15

    .line 866
    :cond_a
    return v16

    .line 850
    :cond_b
    :goto_1
    return v16

    .line 842
    :cond_c
    move v15, v8

    .line 845
    :goto_2
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v0, v8, v10, v11, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->renderOutputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 846
    return v15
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

    .line 660
    .local p1, "session":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->replaceSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 661
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 662
    return-void
.end method

.method private setJoiningDeadlineMs()V
    .locals 4

    .line 909
    nop

    .line 910
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->allowedJoiningTimeMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 911
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->allowedJoiningTimeMs:J

    add-long/2addr v0, v2

    goto :goto_0

    .line 912
    :cond_0
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    :goto_0
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->joiningDeadlineMs:J

    .line 913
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

    .line 655
    .local p1, "session":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->replaceSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 656
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 657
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

    .line 896
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    if-nez p1, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->playClearSamplesWithoutKeys:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 898
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->playClearSamplesWithoutKeys()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 901
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getState()I

    move-result v0

    .line 902
    .local v0, "drmSessionState":I
    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    .line 905
    const/4 v3, 0x4

    if-eq v0, v3, :cond_1

    move v1, v2

    :cond_1
    return v1

    .line 903
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getError()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v1

    throw v1

    .line 899
    .end local v0    # "drmSessionState":I
    :cond_3
    :goto_0
    return v1
.end method


# virtual methods
.method protected abstract createDecoder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderException;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderException;
        }
    .end annotation
.end method

.method protected dropOutputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;)V
    .locals 1
    .param p1, "outputBuffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    .line 471
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->updateDroppedBufferCounters(I)V

    .line 472
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->release()V

    .line 473
    return-void
.end method

.method protected flushDecoder()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 331
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->waitingForKeys:Z

    .line 332
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->buffersInCodecCount:I

    .line 333
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderReinitializationState:I

    if-eqz v1, :cond_0

    .line 334
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->releaseDecoder()V

    .line 335
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->maybeInitDecoder()V

    goto :goto_0

    .line 337
    :cond_0
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    .line 338
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    if-eqz v2, :cond_1

    .line 339
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->release()V

    .line 340
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    .line 342
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->flush()V

    .line 343
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderReceivedBuffers:Z

    .line 345
    :goto_0
    return-void
.end method

.method public isEnded()Z
    .locals 1

    .line 210
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputStreamEnded:Z

    return v0
.end method

.method public isReady()Z
    .locals 9

    .line 215
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->waitingForKeys:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 216
    return v1

    .line 218
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    const/4 v2, 0x1

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v0, :cond_3

    .line 219
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->isSourceReady()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    if-eqz v0, :cond_3

    :cond_1
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->renderedFirstFrame:Z

    if-nez v0, :cond_2

    .line 220
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->hasOutput()Z

    move-result v0

    if-nez v0, :cond_3

    .line 222
    :cond_2
    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->joiningDeadlineMs:J

    .line 223
    return v2

    .line 224
    :cond_3
    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->joiningDeadlineMs:J

    cmp-long v0, v5, v3

    if-nez v0, :cond_4

    .line 226
    return v1

    .line 227
    :cond_4
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-wide v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->joiningDeadlineMs:J

    cmp-long v0, v5, v7

    if-gez v0, :cond_5

    .line 229
    return v2

    .line 232
    :cond_5
    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->joiningDeadlineMs:J

    .line 233
    return v1
.end method

.method protected maybeDropBuffersToKeyframe(J)Z
    .locals 4
    .param p1, "positionUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 485
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->skipSource(J)I

    move-result v0

    .line 486
    .local v0, "droppedSourceBufferCount":I
    if-nez v0, :cond_0

    .line 487
    const/4 v1, 0x0

    return v1

    .line 489
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->droppedToKeyframeCount:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->droppedToKeyframeCount:I

    .line 492
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->buffersInCodecCount:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->updateDroppedBufferCounters(I)V

    .line 493
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->flushDecoder()V

    .line 494
    return v3
.end method

.method protected onDecoderInitialized(Ljava/lang/String;JJ)V
    .locals 6
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "initializedTimestampMs"    # J
    .param p4, "initializationDurationMs"    # J

    .line 321
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "initializedTimestampMs":J
    .end local p4    # "initializationDurationMs":J
    .local v1, "name":Ljava/lang/String;
    .local v2, "initializedTimestampMs":J
    .local v4, "initializationDurationMs":J
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->decoderInitialized(Ljava/lang/String;JJ)V

    .line 322
    return-void
.end method

.method protected onDisabled()V
    .locals 3

    .line 282
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 283
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->waitingForKeys:Z

    .line 284
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->clearReportedVideoSize()V

    .line 285
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->clearRenderedFirstFrame()V

    .line 287
    :try_start_0
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->setSourceDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 288
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->releaseDecoder()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 290
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->disabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 291
    nop

    .line 292
    return-void

    .line 290
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->disabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 291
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

    .line 241
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->drmResourcesAcquired:Z

    if-nez v0, :cond_0

    .line 242
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->drmResourcesAcquired:Z

    .line 243
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->prepare()V

    .line 245
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 246
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->enabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 247
    return-void
.end method

.method protected onInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;)V
    .locals 5
    .param p1, "formatHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 372
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->waitingForFirstSampleInFormat:Z

    .line 373
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 374
    .local v1, "newFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget-boolean v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->includesDrmSession:Z

    if-eqz v2, :cond_0

    .line 375
    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->drmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->setSourceDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    goto :goto_0

    .line 377
    :cond_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 378
    invoke-virtual {p0, v2, v1, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->getUpdatedSourceDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 380
    :goto_0
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 382
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    if-eq v2, v3, :cond_2

    .line 383
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderReceivedBuffers:Z

    if-eqz v2, :cond_1

    .line 385
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderReinitializationState:I

    goto :goto_1

    .line 388
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->releaseDecoder()V

    .line 389
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->maybeInitDecoder()V

    .line 393
    :cond_2
    :goto_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->inputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 394
    return-void
.end method

.method protected onPositionReset(JZ)V
    .locals 3
    .param p1, "positionUs"    # J
    .param p3, "joining"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 251
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputStreamEnded:Z

    .line 252
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputStreamEnded:Z

    .line 253
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->clearRenderedFirstFrame()V

    .line 254
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->initialPositionUs:J

    .line 255
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->consecutiveDroppedFrameCount:I

    .line 256
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    if-eqz v0, :cond_0

    .line 257
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->flushDecoder()V

    .line 259
    :cond_0
    if-eqz p3, :cond_1

    .line 260
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->setJoiningDeadlineMs()V

    goto :goto_0

    .line 262
    :cond_1
    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->joiningDeadlineMs:J

    .line 264
    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->formatQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;->clear()V

    .line 265
    return-void
.end method

.method protected onProcessedOutputBuffer(J)V
    .locals 1
    .param p1, "presentationTimeUs"    # J

    .line 414
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->buffersInCodecCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->buffersInCodecCount:I

    .line 415
    return-void
.end method

.method protected onQueueInputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;)V
    .locals 0
    .param p1, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    .line 405
    return-void
.end method

.method protected onReset()V
    .locals 1

    .line 296
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->drmResourcesAcquired:Z

    if-eqz v0, :cond_0

    .line 297
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->drmResourcesAcquired:Z

    .line 298
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->release()V

    .line 300
    :cond_0
    return-void
.end method

.method protected onStarted()V
    .locals 4

    .line 269
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->droppedFrames:I

    .line 270
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->droppedFrameAccumulationStartTimeMs:J

    .line 271
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->lastRenderTimeUs:J

    .line 272
    return-void
.end method

.method protected onStopped()V
    .locals 2

    .line 276
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->joiningDeadlineMs:J

    .line 277
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->maybeNotifyDroppedFrames()V

    .line 278
    return-void
.end method

.method protected onStreamChanged([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;J)V
    .locals 0
    .param p1, "formats"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p2, "offsetUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 304
    iput-wide p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputStreamOffsetUs:J

    .line 305
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;->onStreamChanged([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;J)V

    .line 306
    return-void
.end method

.method protected releaseDecoder()V
    .locals 3

    .line 350
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderInputBuffer;

    .line 351
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    .line 352
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderReinitializationState:I

    .line 353
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderReceivedBuffers:Z

    .line 354
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->buffersInCodecCount:I

    .line 355
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    if-eqz v1, :cond_0

    .line 356
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->release()V

    .line 357
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    .line 358
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->decoderReleaseCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->decoderReleaseCount:I

    .line 360
    :cond_0
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->setDecoderDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 361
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

    .line 168
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputStreamEnded:Z

    if-eqz v0, :cond_0

    .line 169
    return-void

    .line 172
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-nez v0, :cond_3

    .line 174
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->getFormatHolder()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    move-result-object v0

    .line 175
    .local v0, "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->flagsOnlyBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->clear()V

    .line 176
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->flagsOnlyBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->readSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I

    move-result v1

    .line 177
    .local v1, "result":I
    const/4 v3, -0x5

    if-ne v1, v3, :cond_1

    .line 178
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->onInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;)V

    goto :goto_0

    .line 179
    :cond_1
    const/4 v3, -0x4

    if-ne v1, v3, :cond_2

    .line 181
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->flagsOnlyBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v3

    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 182
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputStreamEnded:Z

    .line 183
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputStreamEnded:Z

    .line 184
    return-void

    .line 187
    :cond_2
    return-void

    .line 192
    .end local v0    # "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .end local v1    # "result":I
    :cond_3
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->maybeInitDecoder()V

    .line 194
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    if-eqz v0, :cond_6

    .line 197
    :try_start_0
    const-string v0, "drainAndFeed"

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->beginSection(Ljava/lang/String;)V

    .line 198
    :goto_1
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->drainOutputBuffer(JJ)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_1

    .line 199
    :cond_4
    :goto_2
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->feedInputBuffer()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    .line 200
    :cond_5
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->endSection()V
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderException; {:try_start_0 .. :try_end_0} :catch_0

    .line 203
    nop

    .line 204
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->ensureUpdated()V

    goto :goto_3

    .line 201
    :catch_0
    move-exception v0

    .line 202
    .local v0, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderException;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v1

    throw v1

    .line 206
    .end local v0    # "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderException;
    :cond_6
    :goto_3
    return-void
.end method

.method protected renderOutputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 7
    .param p1, "outputBuffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;
    .param p2, "presentationTimeUs"    # J
    .param p4, "outputFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderException;
        }
    .end annotation

    .line 556
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->msToUs(J)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->lastRenderTimeUs:J

    .line 557
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->mode:I

    .line 558
    .local v0, "bufferMode":I
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->surface:Landroid/view/Surface;

    if-eqz v3, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    .line 559
    .local v3, "renderSurface":Z
    :goto_0
    if-nez v0, :cond_1

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBufferRenderer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;

    if-eqz v4, :cond_1

    move v4, v2

    goto :goto_1

    :cond_1
    move v4, v1

    .line 560
    .local v4, "renderYuv":Z
    :goto_1
    if-nez v4, :cond_2

    if-nez v3, :cond_2

    .line 561
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->dropOutputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;)V

    goto :goto_3

    .line 563
    :cond_2
    iget v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->width:I

    iget v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->height:I

    invoke-direct {p0, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->maybeNotifyVideoSizeChanged(II)V

    .line 564
    if-eqz v4, :cond_3

    .line 565
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBufferRenderer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;

    invoke-interface {v5, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;->setOutputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;)V

    goto :goto_2

    .line 567
    :cond_3
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->surface:Landroid/view/Surface;

    invoke-virtual {p0, p1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->renderOutputBufferToSurface(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;Landroid/view/Surface;)V

    .line 569
    :goto_2
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->consecutiveDroppedFrameCount:I

    .line 570
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->renderedOutputBufferCount:I

    add-int/2addr v5, v2

    iput v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->renderedOutputBufferCount:I

    .line 571
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->maybeNotifyRenderedFirstFrame()V

    .line 573
    :goto_3
    return-void
.end method

.method protected abstract renderOutputBufferToSurface(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;Landroid/view/Surface;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderException;
        }
    .end annotation
.end method

.method protected abstract setDecoderOutputMode(I)V
.end method

.method protected final setOutputBufferRenderer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;)V
    .locals 1
    .param p1, "outputBufferRenderer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;

    .line 623
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBufferRenderer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;

    if-eq v0, p1, :cond_2

    .line 625
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBufferRenderer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;

    .line 626
    if-eqz p1, :cond_1

    .line 627
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->surface:Landroid/view/Surface;

    .line 628
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputMode:I

    .line 629
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    if-eqz v0, :cond_0

    .line 630
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputMode:I

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->setDecoderOutputMode(I)V

    .line 632
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->onOutputChanged()V

    goto :goto_0

    .line 636
    :cond_1
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputMode:I

    .line 637
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->onOutputRemoved()V

    goto :goto_0

    .line 639
    :cond_2
    if-eqz p1, :cond_3

    .line 641
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->onOutputReset()V

    .line 643
    :cond_3
    :goto_0
    return-void
.end method

.method protected final setOutputSurface(Landroid/view/Surface;)V
    .locals 1
    .param p1, "surface"    # Landroid/view/Surface;

    .line 594
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->surface:Landroid/view/Surface;

    if-eq v0, p1, :cond_2

    .line 596
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->surface:Landroid/view/Surface;

    .line 597
    if-eqz p1, :cond_1

    .line 598
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputBufferRenderer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;

    .line 599
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputMode:I

    .line 600
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    if-eqz v0, :cond_0

    .line 601
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputMode:I

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->setDecoderOutputMode(I)V

    .line 603
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->onOutputChanged()V

    goto :goto_0

    .line 607
    :cond_1
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->outputMode:I

    .line 608
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->onOutputRemoved()V

    goto :goto_0

    .line 610
    :cond_2
    if-eqz p1, :cond_3

    .line 612
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->onOutputReset()V

    .line 614
    :cond_3
    :goto_0
    return-void
.end method

.method protected shouldDropBuffersToKeyframe(JJ)Z
    .locals 1
    .param p1, "earlyUs"    # J
    .param p3, "elapsedRealtimeUs"    # J

    .line 439
    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->isBufferVeryLate(J)Z

    move-result v0

    return v0
.end method

.method protected shouldDropOutputBuffer(JJ)Z
    .locals 1
    .param p1, "earlyUs"    # J
    .param p3, "elapsedRealtimeUs"    # J

    .line 426
    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->isBufferLate(J)Z

    move-result v0

    return v0
.end method

.method protected shouldForceRenderOutputBuffer(JJ)Z
    .locals 2
    .param p1, "earlyUs"    # J
    .param p3, "elapsedSinceLastRenderUs"    # J

    .line 452
    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->isBufferLate(J)Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/32 v0, 0x186a0

    cmp-long v0, p3, v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected skipOutputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;)V
    .locals 2
    .param p1, "outputBuffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    .line 461
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->skippedOutputBufferCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->skippedOutputBufferCount:I

    .line 462
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->release()V

    .line 463
    return-void
.end method

.method public final supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 1
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 163
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    invoke-virtual {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->supportsFormatInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v0

    return v0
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

.method protected updateDroppedBufferCounters(I)V
    .locals 3
    .param p1, "droppedBufferCount"    # I

    .line 504
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->droppedBufferCount:I

    add-int/2addr v1, p1

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->droppedBufferCount:I

    .line 505
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->droppedFrames:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->droppedFrames:I

    .line 506
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->consecutiveDroppedFrameCount:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->consecutiveDroppedFrameCount:I

    .line 507
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->consecutiveDroppedFrameCount:I

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->maxConsecutiveDroppedBufferCount:I

    .line 508
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->maxConsecutiveDroppedBufferCount:I

    .line 509
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->maxDroppedFramesToNotify:I

    if-lez v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->droppedFrames:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->maxDroppedFramesToNotify:I

    if-lt v0, v1, :cond_0

    .line 510
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/SimpleDecoderVideoRenderer;->maybeNotifyDroppedFrames()V

    .line 512
    :cond_0
    return-void
.end method
