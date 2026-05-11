.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;
.source "MediaCodecRenderer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderException;
    }
.end annotation


# static fields
.field private static final ADAPTATION_WORKAROUND_BUFFER:[B

.field private static final ADAPTATION_WORKAROUND_MODE_ALWAYS:I = 0x2

.field private static final ADAPTATION_WORKAROUND_MODE_NEVER:I = 0x0

.field private static final ADAPTATION_WORKAROUND_MODE_SAME_RESOLUTION:I = 0x1

.field private static final ADAPTATION_WORKAROUND_SLICE_WIDTH_HEIGHT:I = 0x20

.field protected static final CODEC_OPERATING_RATE_UNSET:F = -1.0f

.field private static final DRAIN_ACTION_FLUSH:I = 0x1

.field private static final DRAIN_ACTION_NONE:I = 0x0

.field private static final DRAIN_ACTION_REINITIALIZE:I = 0x3

.field private static final DRAIN_ACTION_UPDATE_DRM_SESSION:I = 0x2

.field private static final DRAIN_STATE_NONE:I = 0x0

.field private static final DRAIN_STATE_SIGNAL_END_OF_STREAM:I = 0x1

.field private static final DRAIN_STATE_WAIT_END_OF_STREAM:I = 0x2

.field protected static final KEEP_CODEC_RESULT_NO:I = 0x0

.field protected static final KEEP_CODEC_RESULT_YES_WITHOUT_RECONFIGURATION:I = 0x3

.field protected static final KEEP_CODEC_RESULT_YES_WITH_FLUSH:I = 0x1

.field protected static final KEEP_CODEC_RESULT_YES_WITH_RECONFIGURATION:I = 0x2

.field private static final MAX_CODEC_HOTSWAP_TIME_MS:J = 0x3e8L

.field private static final RECONFIGURATION_STATE_NONE:I = 0x0

.field private static final RECONFIGURATION_STATE_QUEUE_PENDING:I = 0x2

.field private static final RECONFIGURATION_STATE_WRITE_PENDING:I = 0x1

.field private static final TAG:Ljava/lang/String; = "MediaCodecRenderer"


# instance fields
.field private final assumedMinimumCodecOperatingRate:F

.field private availableCodecInfos:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

.field private codec:Landroid/media/MediaCodec;

.field private codecAdaptationWorkaroundMode:I

.field private codecDrainAction:I

.field private codecDrainState:I

.field private codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;"
        }
    .end annotation
.end field

.field private codecFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private codecHasOutputMediaFormat:Z

.field private codecHotswapDeadlineMs:J

.field private codecInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

.field private codecNeedsAdaptationWorkaroundBuffer:Z

.field private codecNeedsDiscardToSpsWorkaround:Z

.field private codecNeedsEosFlushWorkaround:Z

.field private codecNeedsEosOutputExceptionWorkaround:Z

.field private codecNeedsEosPropagation:Z

.field private codecNeedsFlushWorkaround:Z

.field private codecNeedsMonoChannelCountWorkaround:Z

.field private codecNeedsReconfigureWorkaround:Z

.field private codecNeedsSosFlushWorkaround:Z

.field private codecOperatingRate:F

.field private codecReceivedBuffers:Z

.field private codecReceivedEos:Z

.field private codecReconfigurationState:I

.field private codecReconfigured:Z

.field private final decodeOnlyPresentationTimestamps:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field protected decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

.field private drmResourcesAcquired:Z

.field private final drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;"
        }
    .end annotation
.end field

.field private final enableDecoderFallback:Z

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

.field private inputBuffers:[Ljava/nio/ByteBuffer;

.field private inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private inputIndex:I

.field private inputStreamEnded:Z

.field private isDecodeOnlyOutputBuffer:Z

.field private isLastOutputBuffer:Z

.field private largestQueuedPresentationTimeUs:J

.field private lastBufferInStreamPresentationTimeUs:J

.field private final mediaCodecSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

.field private mediaCrypto:Landroid/media/MediaCrypto;

.field private mediaCryptoRequiresSecureDecoder:Z

.field private outputBuffer:Ljava/nio/ByteBuffer;

.field private final outputBufferInfo:Landroid/media/MediaCodec$BufferInfo;

.field private outputBuffers:[Ljava/nio/ByteBuffer;

.field private outputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private outputIndex:I

.field private outputStreamEnded:Z

.field private pendingOutputEndOfStream:Z

.field private final playClearSamplesWithoutKeys:Z

.field private preferredDecoderInitializationException:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;

.field private renderTimeLimitMs:J

.field private rendererOperatingRate:F

.field private shouldSkipAdaptationWorkaroundOutputBuffer:Z

.field private skipMediaCodecStopOnRelease:Z

.field private sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;"
        }
    .end annotation
.end field

.field private waitingForFirstSampleInFormat:Z

.field private waitingForFirstSyncSample:Z

.field private waitingForKeys:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 309
    const/16 v0, 0x26

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->ADAPTATION_WORKAROUND_BUFFER:[B

    return-void

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x1t
        0x67t
        0x42t
        -0x40t
        0xbt
        -0x26t
        0x25t
        -0x70t
        0x0t
        0x0t
        0x1t
        0x68t
        -0x32t
        0xft
        0x13t
        0x20t
        0x0t
        0x0t
        0x1t
        0x65t
        -0x78t
        -0x7ct
        0xdt
        -0x32t
        0x71t
        0x18t
        -0x60t
        0x0t
        0x2ft
        -0x41t
        0x1ct
        0x31t
        -0x3dt
        0x27t
        0x5dt
        0x78t
    .end array-data
.end method

.method public constructor <init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZF)V
    .locals 2
    .param p1, "trackType"    # I
    .param p2, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .param p4, "playClearSamplesWithoutKeys"    # Z
    .param p5, "enableDecoderFallback"    # Z
    .param p6, "assumedMinimumCodecOperatingRate"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;ZZF)V"
        }
    .end annotation

    .line 406
    .local p3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;-><init>(I)V

    .line 407
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCodecSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    .line 408
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    .line 409
    iput-boolean p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->playClearSamplesWithoutKeys:Z

    .line 410
    iput-boolean p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->enableDecoderFallback:Z

    .line 411
    iput p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->assumedMinimumCodecOperatingRate:F

    .line 412
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 413
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->newFlagsOnlyInstance()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->flagsOnlyBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 414
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->formatQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;

    .line 415
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->decodeOnlyPresentationTimestamps:Ljava/util/ArrayList;

    .line 416
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    .line 417
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReconfigurationState:I

    .line 418
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainState:I

    .line 419
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainAction:I

    .line 420
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecOperatingRate:F

    .line 421
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->rendererOperatingRate:F

    .line 422
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->renderTimeLimitMs:J

    .line 423
    return-void
.end method

.method private codecAdaptationWorkaroundMode(Ljava/lang/String;)I
    .locals 2
    .param p1, "name"    # Ljava/lang/String;

    .line 1879
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x19

    if-gt v0, v1, :cond_1

    const-string v0, "OMX.Exynos.avc.dec.secure"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MODEL:Ljava/lang/String;

    .line 1880
    const-string v1, "SM-T585"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MODEL:Ljava/lang/String;

    const-string v1, "SM-A510"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MODEL:Ljava/lang/String;

    .line 1881
    const-string v1, "SM-A520"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MODEL:Ljava/lang/String;

    const-string v1, "SM-J700"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1882
    :cond_0
    const/4 v0, 0x2

    return v0

    .line 1883
    :cond_1
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_4

    .line 1884
    const-string v0, "OMX.Nvidia.h264.decode"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "OMX.Nvidia.h264.decode.secure"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_2
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    .line 1885
    const-string v1, "flounder"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "flounder_lte"

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    .line 1886
    const-string v1, "grouper"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string/jumbo v0, "tilapia"

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1887
    :cond_3
    const/4 v0, 0x1

    return v0

    .line 1889
    :cond_4
    const/4 v0, 0x0

    return v0
.end method

.method private static codecNeedsDiscardToSpsWorkaround(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z
    .locals 2
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1920
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_0

    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1921
    const-string v0, "OMX.MTK.VIDEO.DECODER.AVC"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1920
    :goto_0
    return v0
.end method

.method private static codecNeedsEosFlushWorkaround(Ljava/lang/String;)Z
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .line 1957
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x17

    if-gt v0, v1, :cond_0

    const-string v0, "OMX.google.vorbis.decoder"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_0
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x13

    if-gt v0, v1, :cond_3

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    .line 1959
    const-string v1, "hb2000"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string/jumbo v0, "stvm8"

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1960
    :cond_1
    const-string v0, "OMX.amlogic.avc.decoder.awesome"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1961
    const-string v0, "OMX.amlogic.avc.decoder.awesome.secure"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    const/4 v0, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    .line 1957
    :goto_0
    return v0
.end method

.method private static codecNeedsEosOutputExceptionWorkaround(Ljava/lang/String;)Z
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .line 1976
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x15

    if-ne v0, v1, :cond_0

    const-string v0, "OMX.google.aac.decoder"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static codecNeedsEosPropagationWorkaround(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;)Z
    .locals 3
    .param p0, "codecInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    .line 1937
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->name:Ljava/lang/String;

    .line 1938
    .local v0, "name":Ljava/lang/String;
    sget v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v2, 0x19

    if-gt v1, v2, :cond_0

    const-string v1, "OMX.rk.video_decoder.avc"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_0
    sget v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v2, 0x11

    if-gt v1, v2, :cond_1

    .line 1939
    const-string v1, "OMX.allwinner.video.decoder.avc"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MANUFACTURER:Ljava/lang/String;

    .line 1940
    const-string v2, "Amazon"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "AFTS"

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->secure:Z

    if-eqz v1, :cond_3

    :cond_2
    const/4 v1, 0x1

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    .line 1938
    :goto_0
    return v1
.end method

.method private static codecNeedsFlushWorkaround(Ljava/lang/String;)Z
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .line 1858
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x12

    if-lt v0, v1, :cond_2

    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    if-ne v0, v1, :cond_0

    .line 1860
    const-string v0, "OMX.SEC.avc.dec"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "OMX.SEC.avc.dec.secure"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_0
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x13

    if-ne v0, v1, :cond_1

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MODEL:Ljava/lang/String;

    .line 1861
    const-string v1, "SM-G800"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1862
    const-string v0, "OMX.Exynos.avc.dec"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "OMX.Exynos.avc.dec.secure"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    .line 1858
    :goto_1
    return v0
.end method

.method private static codecNeedsMonoChannelCountWorkaround(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z
    .locals 2
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1994
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x12

    if-gt v0, v1, :cond_0

    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 1995
    const-string v0, "OMX.MTK.AUDIO.DECODER.MP3"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 1994
    :goto_0
    return v1
.end method

.method private static codecNeedsReconfigureWorkaround(Ljava/lang/String;)Z
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .line 1905
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MODEL:Ljava/lang/String;

    const-string v1, "SM-T230"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "OMX.MARVELL.VIDEO.HW.CODA7542DECODER"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static codecNeedsSosFlushWorkaround(Ljava/lang/String;)Z
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .line 2012
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x1d

    if-ne v0, v1, :cond_0

    const-string v0, "c2.android.aac.decoder"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private drainAndFlushCodec()V
    .locals 1

    .line 1455
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReceivedBuffers:Z

    if-eqz v0, :cond_0

    .line 1456
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainState:I

    .line 1457
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainAction:I

    .line 1459
    :cond_0
    return-void
.end method

.method private drainAndReinitializeCodec()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1489
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReceivedBuffers:Z

    if-eqz v0, :cond_0

    .line 1490
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainState:I

    .line 1491
    const/4 v0, 0x3

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainAction:I

    goto :goto_0

    .line 1494
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->reinitializeCodec()V

    .line 1496
    :goto_0
    return-void
.end method

.method private drainAndUpdateCodecDrmSession()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1468
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    .line 1470
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drainAndReinitializeCodec()V

    .line 1471
    return-void

    .line 1473
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReceivedBuffers:Z

    if-eqz v0, :cond_1

    .line 1474
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainState:I

    .line 1475
    const/4 v0, 0x2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainAction:I

    goto :goto_0

    .line 1478
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->updateDrmSessionOrReinitializeCodecV23()V

    .line 1480
    :goto_0
    return-void
.end method

.method private drainOutputBuffer(JJ)Z
    .locals 17
    .param p1, "positionUs"    # J
    .param p3, "elapsedRealtimeUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1504
    move-object/from16 v1, p0

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->hasOutputBuffer()Z

    move-result v0

    const/4 v15, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_b

    .line 1506
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsEosOutputExceptionWorkaround:Z

    if-eqz v0, :cond_1

    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReceivedEos:Z

    if-eqz v0, :cond_1

    .line 1508
    :try_start_0
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    .line 1509
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getDequeueOutputBufferTimeoutUs()J

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1517
    .local v0, "outputIndex":I
    goto :goto_0

    .line 1510
    .end local v0    # "outputIndex":I
    :catch_0
    move-exception v0

    .line 1511
    .local v0, "e":Ljava/lang/IllegalStateException;
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->processEndOfStream()V

    .line 1512
    iget-boolean v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputStreamEnded:Z

    if-eqz v3, :cond_0

    .line 1514
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->releaseCodec()V

    .line 1516
    :cond_0
    return v2

    .line 1519
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :cond_1
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    .line 1520
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getDequeueOutputBufferTimeoutUs()J

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v0

    .line 1523
    .local v0, "outputIndex":I
    :goto_0
    if-gez v0, :cond_6

    .line 1524
    const/4 v3, -0x2

    if-ne v0, v3, :cond_2

    .line 1525
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->processOutputFormat()V

    .line 1526
    return v15

    .line 1527
    :cond_2
    const/4 v3, -0x3

    if-ne v0, v3, :cond_3

    .line 1528
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->processOutputBuffersChanged()V

    .line 1529
    return v15

    .line 1532
    :cond_3
    iget-boolean v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsEosPropagation:Z

    if-eqz v3, :cond_5

    iget-boolean v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputStreamEnded:Z

    if-nez v3, :cond_4

    iget v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainState:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_5

    .line 1534
    :cond_4
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->processEndOfStream()V

    .line 1536
    :cond_5
    return v2

    .line 1540
    :cond_6
    iget-boolean v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->shouldSkipAdaptationWorkaroundOutputBuffer:Z

    if-eqz v3, :cond_7

    .line 1541
    iput-boolean v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->shouldSkipAdaptationWorkaroundOutputBuffer:Z

    .line 1542
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v3, v0, v2}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 1543
    return v15

    .line 1544
    :cond_7
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v3, v3, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-nez v3, :cond_8

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v3, v3, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v3, v3, 0x4

    if-eqz v3, :cond_8

    .line 1547
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->processEndOfStream()V

    .line 1548
    return v2

    .line 1551
    :cond_8
    iput v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputIndex:I

    .line 1552
    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    iput-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBuffer:Ljava/nio/ByteBuffer;

    .line 1555
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBuffer:Ljava/nio/ByteBuffer;

    if-eqz v3, :cond_9

    .line 1556
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBuffer:Ljava/nio/ByteBuffer;

    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v4, v4, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 1557
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBuffer:Ljava/nio/ByteBuffer;

    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v4, v4, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v5, v5, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v4, v5

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 1559
    :cond_9
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v3, v3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-direct {v1, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->isDecodeOnlyBuffer(J)Z

    move-result v3

    iput-boolean v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->isDecodeOnlyOutputBuffer:Z

    .line 1560
    iget-wide v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->lastBufferInStreamPresentationTimeUs:J

    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v5, v5, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_a

    move v3, v15

    goto :goto_1

    :cond_a
    move v3, v2

    :goto_1
    iput-boolean v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->isLastOutputBuffer:Z

    .line 1562
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v3, v3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v1, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->updateOutputFormatForTime(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1566
    .end local v0    # "outputIndex":I
    :cond_b
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsEosOutputExceptionWorkaround:Z

    if-eqz v0, :cond_d

    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReceivedEos:Z

    if-eqz v0, :cond_d

    .line 1568
    :try_start_1
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBuffer:Ljava/nio/ByteBuffer;

    iget v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputIndex:I

    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v9, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v10, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-boolean v12, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->isDecodeOnlyOutputBuffer:Z

    iget-boolean v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->isLastOutputBuffer:Z

    iget-object v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_2

    .line 1569
    move-wide/from16 v4, p3

    move/from16 v16, v2

    move-wide/from16 v2, p1

    :try_start_2
    invoke-virtual/range {v1 .. v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->processOutputBuffer(JJLandroid/media/MediaCodec;Ljava/nio/ByteBuffer;IIJZZLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v0
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_1

    .line 1587
    .local v0, "processedOutputBuffer":Z
    goto :goto_3

    .line 1580
    .end local v0    # "processedOutputBuffer":Z
    :catch_1
    move-exception v0

    goto :goto_2

    :catch_2
    move-exception v0

    move/from16 v16, v2

    .line 1581
    .local v0, "e":Ljava/lang/IllegalStateException;
    :goto_2
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->processEndOfStream()V

    .line 1582
    iget-boolean v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputStreamEnded:Z

    if-eqz v2, :cond_c

    .line 1584
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->releaseCodec()V

    .line 1586
    :cond_c
    return v16

    .line 1566
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :cond_d
    move/from16 v16, v2

    .line 1589
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBuffer:Ljava/nio/ByteBuffer;

    iget v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputIndex:I

    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v9, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v10, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-boolean v12, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->isDecodeOnlyOutputBuffer:Z

    iget-boolean v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->isLastOutputBuffer:Z

    iget-object v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1590
    move-wide/from16 v2, p1

    move-wide/from16 v4, p3

    invoke-virtual/range {v1 .. v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->processOutputBuffer(JJLandroid/media/MediaCodec;Ljava/nio/ByteBuffer;IIJZZLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v0

    .line 1603
    .local v0, "processedOutputBuffer":Z
    :goto_3
    if-eqz v0, :cond_10

    .line 1604
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v2, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onProcessedOutputBuffer(J)V

    .line 1605
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v2, v2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_e

    move v2, v15

    goto :goto_4

    :cond_e
    move/from16 v2, v16

    .line 1606
    .local v2, "isEndOfStream":Z
    :goto_4
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->resetOutputBuffer()V

    .line 1607
    if-nez v2, :cond_f

    .line 1608
    return v15

    .line 1610
    :cond_f
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->processEndOfStream()V

    .line 1613
    .end local v2    # "isEndOfStream":Z
    :cond_10
    return v16
.end method

.method private feedInputBuffer()Z
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1048
    move-object/from16 v1, p0

    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    const/4 v2, 0x0

    if-eqz v0, :cond_1a

    iget v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainState:I

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1a

    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputStreamEnded:Z

    if-eqz v0, :cond_0

    goto/16 :goto_5

    .line 1052
    :cond_0
    iget v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputIndex:I

    if-gez v0, :cond_2

    .line 1053
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    const-wide/16 v4, 0x0

    invoke-virtual {v0, v4, v5}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v0

    iput v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputIndex:I

    .line 1054
    iget v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputIndex:I

    if-gez v0, :cond_1

    .line 1055
    return v2

    .line 1057
    :cond_1
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    iget v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputIndex:I

    invoke-direct {v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    iput-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    .line 1058
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->clear()V

    .line 1061
    :cond_2
    iget v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainState:I

    const/4 v4, 0x1

    if-ne v0, v4, :cond_4

    .line 1064
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsEosPropagation:Z

    if-eqz v0, :cond_3

    goto :goto_0

    .line 1067
    :cond_3
    iput-boolean v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReceivedEos:Z

    .line 1068
    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputIndex:I

    const-wide/16 v9, 0x0

    const/4 v11, 0x4

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v5 .. v11}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 1069
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->resetInputBuffer()V

    .line 1071
    :goto_0
    iput v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainState:I

    .line 1072
    return v2

    .line 1075
    :cond_4
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsAdaptationWorkaroundBuffer:Z

    if-eqz v0, :cond_5

    .line 1076
    iput-boolean v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsAdaptationWorkaroundBuffer:Z

    .line 1077
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->ADAPTATION_WORKAROUND_BUFFER:[B

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1078
    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputIndex:I

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->ADAPTATION_WORKAROUND_BUFFER:[B

    array-length v8, v0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v5 .. v11}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 1079
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->resetInputBuffer()V

    .line 1080
    iput-boolean v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReceivedBuffers:Z

    .line 1081
    return v4

    .line 1085
    :cond_5
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getFormatHolder()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    move-result-object v5

    .line 1086
    .local v5, "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    const/4 v0, 0x0

    .line 1087
    .local v0, "adaptiveReconfigurationBytes":I
    iget-boolean v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->waitingForKeys:Z

    if-eqz v6, :cond_6

    .line 1089
    const/4 v6, -0x4

    move v7, v6

    move v6, v0

    .local v6, "result":I
    goto :goto_2

    .line 1093
    .end local v6    # "result":I
    :cond_6
    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReconfigurationState:I

    if-ne v6, v4, :cond_8

    .line 1094
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_1
    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_7

    .line 1095
    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    .line 1096
    .local v7, "data":[B
    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    iget-object v8, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v8, v7}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1094
    .end local v7    # "data":[B
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 1098
    .end local v6    # "i":I
    :cond_7
    iput v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReconfigurationState:I

    .line 1100
    :cond_8
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 1101
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v1, v5, v6, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->readSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I

    move-result v6

    move v7, v6

    move v6, v0

    .line 1104
    .end local v0    # "adaptiveReconfigurationBytes":I
    .local v6, "adaptiveReconfigurationBytes":I
    .local v7, "result":I
    :goto_2
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->hasReadStreamToEnd()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1106
    iget-wide v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->largestQueuedPresentationTimeUs:J

    iput-wide v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->lastBufferInStreamPresentationTimeUs:J

    .line 1109
    :cond_9
    const/4 v0, -0x3

    if-ne v7, v0, :cond_a

    .line 1110
    return v2

    .line 1112
    :cond_a
    const/4 v0, -0x5

    if-ne v7, v0, :cond_c

    .line 1113
    iget v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReconfigurationState:I

    if-ne v0, v3, :cond_b

    .line 1116
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->clear()V

    .line 1117
    iput v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReconfigurationState:I

    .line 1119
    :cond_b
    invoke-virtual {v1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;)V

    .line 1120
    return v4

    .line 1124
    :cond_c
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 1125
    iget v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReconfigurationState:I

    if-ne v0, v3, :cond_d

    .line 1129
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->clear()V

    .line 1130
    iput v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReconfigurationState:I

    .line 1132
    :cond_d
    iput-boolean v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputStreamEnded:Z

    .line 1133
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReceivedBuffers:Z

    if-nez v0, :cond_e

    .line 1134
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->processEndOfStream()V

    .line 1135
    return v2

    .line 1138
    :cond_e
    :try_start_0
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsEosPropagation:Z

    if-eqz v0, :cond_f

    goto :goto_3

    .line 1141
    :cond_f
    iput-boolean v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReceivedEos:Z

    .line 1142
    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    iget v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputIndex:I

    const-wide/16 v12, 0x0

    const/4 v14, 0x4

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {v8 .. v14}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 1143
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->resetInputBuffer()V
    :try_end_0
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1147
    :goto_3
    nop

    .line 1148
    return v2

    .line 1145
    :catch_0
    move-exception v0

    .line 1146
    .local v0, "e":Landroid/media/MediaCodec$CryptoException;
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v2

    throw v2

    .line 1150
    .end local v0    # "e":Landroid/media/MediaCodec$CryptoException;
    :cond_10
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->waitingForFirstSyncSample:Z

    if-eqz v0, :cond_12

    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isKeyFrame()Z

    move-result v0

    if-nez v0, :cond_12

    .line 1151
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->clear()V

    .line 1152
    iget v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReconfigurationState:I

    if-ne v0, v3, :cond_11

    .line 1155
    iput v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReconfigurationState:I

    .line 1157
    :cond_11
    return v4

    .line 1159
    :cond_12
    iput-boolean v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->waitingForFirstSyncSample:Z

    .line 1160
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isEncrypted()Z

    move-result v3

    .line 1161
    .local v3, "bufferEncrypted":Z
    invoke-direct {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->shouldWaitForKeys(Z)Z

    move-result v0

    iput-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->waitingForKeys:Z

    .line 1162
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->waitingForKeys:Z

    if-eqz v0, :cond_13

    .line 1163
    return v2

    .line 1165
    :cond_13
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsDiscardToSpsWorkaround:Z

    if-eqz v0, :cond_15

    if-nez v3, :cond_15

    .line 1166
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->discardToSps(Ljava/nio/ByteBuffer;)V

    .line 1167
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    if-nez v0, :cond_14

    .line 1168
    return v4

    .line 1170
    :cond_14
    iput-boolean v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsDiscardToSpsWorkaround:Z

    .line 1173
    :cond_15
    :try_start_1
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    iget-wide v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->timeUs:J

    move-wide v14, v8

    .line 1174
    .local v14, "presentationTimeUs":J
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isDecodeOnly()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 1175
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->decodeOnlyPresentationTimestamps:Ljava/util/ArrayList;

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1177
    :cond_16
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->waitingForFirstSampleInFormat:Z

    if-eqz v0, :cond_17

    .line 1178
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->formatQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;

    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v0, v14, v15, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;->add(JLjava/lang/Object;)V

    .line 1179
    iput-boolean v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->waitingForFirstSampleInFormat:Z

    .line 1181
    :cond_17
    iget-wide v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->largestQueuedPresentationTimeUs:J

    .line 1182
    invoke-static {v8, v9, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    iput-wide v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->largestQueuedPresentationTimeUs:J

    .line 1184
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->flip()V

    .line 1185
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->hasSupplementalData()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 1186
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->handleInputBufferSupplementalData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V

    .line 1188
    :cond_18
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onQueueInputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V

    .line 1190
    if-eqz v3, :cond_19

    .line 1191
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-static {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getFrameworkCryptoInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;I)Landroid/media/MediaCodec$CryptoInfo;

    move-result-object v13

    .line 1193
    .local v13, "cryptoInfo":Landroid/media/MediaCodec$CryptoInfo;
    iget-object v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    iget v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputIndex:I

    const/4 v12, 0x0

    const/16 v16, 0x0

    invoke-virtual/range {v10 .. v16}, Landroid/media/MediaCodec;->queueSecureInputBuffer(IILandroid/media/MediaCodec$CryptoInfo;JI)V

    .line 1194
    .end local v13    # "cryptoInfo":Landroid/media/MediaCodec$CryptoInfo;
    goto :goto_4

    .line 1195
    :cond_19
    iget-object v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    iget v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputIndex:I

    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v13

    const/16 v16, 0x0

    const/4 v12, 0x0

    invoke-virtual/range {v10 .. v16}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 1197
    :goto_4
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->resetInputBuffer()V

    .line 1198
    iput-boolean v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReceivedBuffers:Z

    .line 1199
    iput v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReconfigurationState:I

    .line 1200
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->inputBufferCount:I

    add-int/2addr v2, v4

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->inputBufferCount:I
    :try_end_1
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_1 .. :try_end_1} :catch_1

    .line 1203
    .end local v14    # "presentationTimeUs":J
    nop

    .line 1204
    return v4

    .line 1201
    :catch_1
    move-exception v0

    .line 1202
    .restart local v0    # "e":Landroid/media/MediaCodec$CryptoException;
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v2

    throw v2

    .line 1049
    .end local v0    # "e":Landroid/media/MediaCodec$CryptoException;
    .end local v3    # "bufferEncrypted":Z
    .end local v5    # "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .end local v6    # "adaptiveReconfigurationBytes":I
    .end local v7    # "result":I
    :cond_1a
    :goto_5
    return v2
.end method

.method private getAvailableCodecInfos(Z)Ljava/util/List;
    .locals 4
    .param p1, "mediaCryptoRequiresSecureDecoder"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil$DecoderQueryException;
        }
    .end annotation

    .line 887
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCodecSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 888
    invoke-virtual {p0, v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getDecoderInfos(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Z)Ljava/util/List;

    move-result-object v0

    .line 889
    .local v0, "codecInfos":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz p1, :cond_0

    .line 894
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCodecSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 895
    const/4 v3, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getDecoderInfos(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Z)Ljava/util/List;

    move-result-object v0

    .line 896
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 897
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Drm session requires secure decoder for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", but no secure decoder available. Trying to proceed with "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MediaCodecRenderer"

    invoke-static {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 906
    :cond_0
    return-object v0
.end method

.method private getCodecBuffers(Landroid/media/MediaCodec;)V
    .locals 2
    .param p1, "codec"    # Landroid/media/MediaCodec;

    .line 990
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_0

    .line 991
    invoke-virtual {p1}, Landroid/media/MediaCodec;->getInputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputBuffers:[Ljava/nio/ByteBuffer;

    .line 992
    invoke-virtual {p1}, Landroid/media/MediaCodec;->getOutputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBuffers:[Ljava/nio/ByteBuffer;

    .line 994
    :cond_0
    return-void
.end method

.method private static getFrameworkCryptoInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;I)Landroid/media/MediaCodec$CryptoInfo;
    .locals 4
    .param p0, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .param p1, "adaptiveReconfigurationBytes"    # I

    .line 1819
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->cryptoInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/CryptoInfo;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/CryptoInfo;->getFrameworkCryptoInfo()Landroid/media/MediaCodec$CryptoInfo;

    move-result-object v0

    .line 1820
    .local v0, "cryptoInfo":Landroid/media/MediaCodec$CryptoInfo;
    if-nez p1, :cond_0

    .line 1821
    return-object v0

    .line 1826
    :cond_0
    iget-object v1, v0, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfClearData:[I

    if-nez v1, :cond_1

    .line 1827
    const/4 v1, 0x1

    new-array v1, v1, [I

    iput-object v1, v0, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfClearData:[I

    .line 1829
    :cond_1
    iget-object v1, v0, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfClearData:[I

    const/4 v2, 0x0

    aget v3, v1, v2

    add-int/2addr v3, p1

    aput v3, v1, v2

    .line 1830
    return-object v0
.end method

.method private getInputBuffer(I)Ljava/nio/ByteBuffer;
    .locals 2
    .param p1, "inputIndex"    # I

    .line 1004
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 1005
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v0, p1}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0

    .line 1007
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputBuffers:[Ljava/nio/ByteBuffer;

    aget-object v0, v0, p1

    return-object v0
.end method

.method private getOutputBuffer(I)Ljava/nio/ByteBuffer;
    .locals 2
    .param p1, "outputIndex"    # I

    .line 1012
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 1013
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v0, p1}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0

    .line 1015
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBuffers:[Ljava/nio/ByteBuffer;

    aget-object v0, v0, p1

    return-object v0
.end method

.method private hasOutputBuffer()Z
    .locals 1

    .line 1020
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputIndex:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private initCodec(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Landroid/media/MediaCrypto;)V
    .locals 21
    .param p1, "codecInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    .param p2, "crypto"    # Landroid/media/MediaCrypto;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 912
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v3, 0x0

    .line 913
    .local v3, "codec":Landroid/media/MediaCodec;
    iget-object v7, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->name:Ljava/lang/String;

    .line 916
    .local v7, "codecName":Ljava/lang/String;
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v4, 0x17

    if-ge v0, v4, :cond_0

    .line 917
    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_0

    .line 918
    :cond_0
    iget v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->rendererOperatingRate:F

    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getStreamFormats()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v5

    invoke-virtual {v1, v0, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getCodecOperatingRateV23(FLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)F

    move-result v0

    :goto_0
    nop

    .line 919
    .local v0, "codecOperatingRate":F
    iget v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->assumedMinimumCodecOperatingRate:F

    cmpg-float v4, v0, v4

    if-gtz v4, :cond_1

    .line 920
    const/high16 v0, -0x40800000    # -1.0f

    move v6, v0

    goto :goto_1

    .line 919
    :cond_1
    move v6, v0

    .line 923
    .end local v0    # "codecOperatingRate":F
    .local v6, "codecOperatingRate":F
    :goto_1
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    move-wide v8, v4

    .line 924
    .local v8, "codecInitializingTimestamp":J
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "createCodec:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->beginSection(Ljava/lang/String;)V

    .line 925
    invoke-static {v7}, Landroid/media/MediaCodec;->createByCodecName(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    move-object v3, v0

    .line 926
    :try_start_1
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->endSection()V

    .line 927
    const-string v0, "configureCodec"

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->beginSection(Ljava/lang/String;)V

    .line 928
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-object/from16 v5, p2

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->configureCodec(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Landroid/media/MediaCodec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Landroid/media/MediaCrypto;F)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object v11, v2

    move-object v10, v3

    move v12, v6

    .line 929
    .end local v3    # "codec":Landroid/media/MediaCodec;
    .end local v6    # "codecOperatingRate":F
    .local v10, "codec":Landroid/media/MediaCodec;
    .local v12, "codecOperatingRate":F
    :try_start_2
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->endSection()V

    .line 930
    const-string/jumbo v0, "startCodec"

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->beginSection(Ljava/lang/String;)V

    .line 931
    invoke-virtual {v10}, Landroid/media/MediaCodec;->start()V

    .line 932
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->endSection()V

    .line 933
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 934
    .local v3, "codecInitializedTimestamp":J
    invoke-direct {v1, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getCodecBuffers(Landroid/media/MediaCodec;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 941
    nop

    .line 943
    iput-object v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    .line 944
    iput-object v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    .line 945
    iput v12, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecOperatingRate:F

    .line 946
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iput-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 947
    invoke-direct {v1, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecAdaptationWorkaroundMode(Ljava/lang/String;)I

    move-result v0

    iput v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecAdaptationWorkaroundMode:I

    .line 948
    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsReconfigureWorkaround(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsReconfigureWorkaround:Z

    .line 949
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {v7, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsDiscardToSpsWorkaround(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v0

    iput-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsDiscardToSpsWorkaround:Z

    .line 950
    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsFlushWorkaround(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsFlushWorkaround:Z

    .line 951
    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsSosFlushWorkaround(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsSosFlushWorkaround:Z

    .line 952
    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsEosFlushWorkaround(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsEosFlushWorkaround:Z

    .line 953
    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsEosOutputExceptionWorkaround(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsEosOutputExceptionWorkaround:Z

    .line 954
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 955
    invoke-static {v7, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsMonoChannelCountWorkaround(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v0

    iput-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsMonoChannelCountWorkaround:Z

    .line 956
    nop

    .line 957
    invoke-static {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsEosPropagationWorkaround(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;)Z

    move-result v0

    const/4 v5, 0x0

    if-nez v0, :cond_3

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getCodecNeedsEosPropagation()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    move v0, v5

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v0, 0x1

    :goto_3
    iput-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsEosPropagation:Z

    .line 959
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->resetInputBuffer()V

    .line 960
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->resetOutputBuffer()V

    .line 961
    nop

    .line 962
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getState()I

    move-result v0

    const/4 v6, 0x2

    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    if-ne v0, v6, :cond_4

    .line 963
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v15

    const-wide/16 v17, 0x3e8

    add-long v15, v15, v17

    move-wide/from16 v19, v15

    move-wide v15, v3

    move-wide/from16 v2, v19

    goto :goto_4

    .line 964
    :cond_4
    move-wide v15, v3

    move-wide v2, v13

    .end local v3    # "codecInitializedTimestamp":J
    .local v15, "codecInitializedTimestamp":J
    :goto_4
    iput-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecHotswapDeadlineMs:J

    .line 965
    iput-boolean v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReconfigured:Z

    .line 966
    iput v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReconfigurationState:I

    .line 967
    iput-boolean v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReceivedEos:Z

    .line 968
    iput-boolean v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReceivedBuffers:Z

    .line 969
    iput-wide v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->largestQueuedPresentationTimeUs:J

    .line 970
    iput-wide v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->lastBufferInStreamPresentationTimeUs:J

    .line 971
    iput v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainState:I

    .line 972
    iput v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainAction:I

    .line 973
    iput-boolean v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsAdaptationWorkaroundBuffer:Z

    .line 974
    iput-boolean v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->shouldSkipAdaptationWorkaroundOutputBuffer:Z

    .line 975
    iput-boolean v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->isDecodeOnlyOutputBuffer:Z

    .line 976
    iput-boolean v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->isLastOutputBuffer:Z

    .line 977
    const/4 v0, 0x1

    iput-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->waitingForFirstSyncSample:Z

    .line 979
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->decoderInitCount:I

    add-int/2addr v3, v0

    iput v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->decoderInitCount:I

    .line 980
    sub-long v5, v15, v8

    .line 981
    .local v5, "elapsed":J
    move-object v2, v7

    move-wide v3, v15

    .end local v7    # "codecName":Ljava/lang/String;
    .end local v15    # "codecInitializedTimestamp":J
    .local v2, "codecName":Ljava/lang/String;
    .restart local v3    # "codecInitializedTimestamp":J
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onCodecInitialized(Ljava/lang/String;JJ)V

    .line 982
    .end local v3    # "codecInitializedTimestamp":J
    .restart local v15    # "codecInitializedTimestamp":J
    return-void

    .line 935
    .end local v2    # "codecName":Ljava/lang/String;
    .end local v5    # "elapsed":J
    .end local v8    # "codecInitializingTimestamp":J
    .end local v15    # "codecInitializedTimestamp":J
    .restart local v7    # "codecName":Ljava/lang/String;
    :catch_0
    move-exception v0

    move-object v2, v7

    move-object v3, v10

    .end local v7    # "codecName":Ljava/lang/String;
    .restart local v2    # "codecName":Ljava/lang/String;
    goto :goto_5

    .end local v2    # "codecName":Ljava/lang/String;
    .end local v10    # "codec":Landroid/media/MediaCodec;
    .end local v12    # "codecOperatingRate":F
    .local v3, "codec":Landroid/media/MediaCodec;
    .restart local v6    # "codecOperatingRate":F
    .restart local v7    # "codecName":Ljava/lang/String;
    :catch_1
    move-exception v0

    move-object v11, v2

    move-object v10, v3

    move v12, v6

    move-object v2, v7

    .end local v3    # "codec":Landroid/media/MediaCodec;
    .end local v6    # "codecOperatingRate":F
    .end local v7    # "codecName":Ljava/lang/String;
    .restart local v2    # "codecName":Ljava/lang/String;
    .restart local v10    # "codec":Landroid/media/MediaCodec;
    .restart local v12    # "codecOperatingRate":F
    goto :goto_5

    .end local v2    # "codecName":Ljava/lang/String;
    .end local v10    # "codec":Landroid/media/MediaCodec;
    .end local v12    # "codecOperatingRate":F
    .restart local v3    # "codec":Landroid/media/MediaCodec;
    .restart local v6    # "codecOperatingRate":F
    .restart local v7    # "codecName":Ljava/lang/String;
    :catch_2
    move-exception v0

    move-object v11, v2

    move v12, v6

    move-object v2, v7

    .line 936
    .end local v6    # "codecOperatingRate":F
    .end local v7    # "codecName":Ljava/lang/String;
    .local v0, "e":Ljava/lang/Exception;
    .restart local v2    # "codecName":Ljava/lang/String;
    .restart local v12    # "codecOperatingRate":F
    :goto_5
    if-eqz v3, :cond_5

    .line 937
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->resetCodecBuffers()V

    .line 938
    invoke-virtual {v3}, Landroid/media/MediaCodec;->release()V

    .line 940
    :cond_5
    throw v0
.end method

.method private isDecodeOnlyBuffer(J)Z
    .locals 4
    .param p1, "presentationTimeUs"    # J

    .line 1737
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->decodeOnlyPresentationTimestamps:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 1738
    .local v0, "size":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_1

    .line 1739
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->decodeOnlyPresentationTimestamps:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long v2, v2, p1

    if-nez v2, :cond_0

    .line 1740
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->decodeOnlyPresentationTimestamps:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1741
    const/4 v2, 0x1

    return v2

    .line 1738
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1744
    .end local v1    # "i":I
    :cond_1
    const/4 v1, 0x0

    return v1
.end method

.method private static isMediaCodecException(Ljava/lang/IllegalStateException;)Z
    .locals 5
    .param p0, "error"    # Ljava/lang/IllegalStateException;

    .line 1834
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v2, 0x1

    if-lt v0, v1, :cond_0

    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->isMediaCodecExceptionV21(Ljava/lang/IllegalStateException;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1835
    return v2

    .line 1837
    :cond_0
    invoke-virtual {p0}, Ljava/lang/IllegalStateException;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    .line 1838
    .local v0, "stackTrace":[Ljava/lang/StackTraceElement;
    array-length v1, v0

    const/4 v3, 0x0

    if-lez v1, :cond_1

    aget-object v1, v0, v3

    invoke-virtual {v1}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v1

    const-string v4, "android.media.MediaCodec"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    move v2, v3

    :goto_0
    return v2
.end method

.method private static isMediaCodecExceptionV21(Ljava/lang/IllegalStateException;)Z
    .locals 1
    .param p0, "error"    # Ljava/lang/IllegalStateException;

    .line 1843
    instance-of v0, p0, Landroid/media/MediaCodec$CodecException;

    return v0
.end method

.method private maybeInitCodecWithFallback(Landroid/media/MediaCrypto;Z)V
    .locals 5
    .param p1, "crypto"    # Landroid/media/MediaCrypto;
    .param p2, "mediaCryptoRequiresSecureDecoder"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;
        }
    .end annotation

    .line 826
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->availableCodecInfos:Ljava/util/ArrayDeque;

    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 828
    nop

    .line 829
    :try_start_0
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getAvailableCodecInfos(Z)Ljava/util/List;

    move-result-object v0

    .line 830
    .local v0, "allAvailableCodecInfos":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;>;"
    new-instance v2, Ljava/util/ArrayDeque;

    invoke-direct {v2}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->availableCodecInfos:Ljava/util/ArrayDeque;

    .line 831
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->enableDecoderFallback:Z

    if-eqz v2, :cond_0

    .line 832
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->availableCodecInfos:Ljava/util/ArrayDeque;

    invoke-virtual {v2, v0}, Ljava/util/ArrayDeque;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 833
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 834
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->availableCodecInfos:Ljava/util/ArrayDeque;

    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    invoke-virtual {v2, v3}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 836
    :cond_1
    :goto_0
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->preferredDecoderInitializationException:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil$DecoderQueryException; {:try_start_0 .. :try_end_0} :catch_0

    .line 843
    .end local v0    # "allAvailableCodecInfos":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;>;"
    goto :goto_1

    .line 837
    :catch_0
    move-exception v0

    .line 838
    .local v0, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil$DecoderQueryException;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    const v3, -0xc34e

    invoke-direct {v1, v2, v0, p2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/lang/Throwable;ZI)V

    throw v1

    .line 846
    .end local v0    # "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil$DecoderQueryException;
    :cond_2
    :goto_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->availableCodecInfos:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    .line 854
    :goto_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    if-nez v0, :cond_6

    .line 855
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->availableCodecInfos:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    .line 856
    .local v0, "codecInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->shouldInitCodec(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 857
    return-void

    .line 860
    :cond_3
    :try_start_1
    invoke-direct {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->initCodec(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Landroid/media/MediaCrypto;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 879
    goto :goto_4

    .line 861
    :catch_1
    move-exception v2

    .line 862
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to initialize decoder: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "MediaCodecRenderer"

    invoke-static {v4, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 866
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->availableCodecInfos:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 867
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-direct {v3, v4, v2, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/lang/Throwable;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;)V

    .line 870
    .local v3, "exception":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->preferredDecoderInitializationException:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;

    if-nez v4, :cond_4

    .line 871
    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->preferredDecoderInitializationException:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;

    goto :goto_3

    .line 873
    :cond_4
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->preferredDecoderInitializationException:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;

    .line 874
    invoke-static {v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;

    move-result-object v4

    iput-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->preferredDecoderInitializationException:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;

    .line 876
    :goto_3
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->availableCodecInfos:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    .line 880
    .end local v0    # "codecInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    .end local v2    # "e":Ljava/lang/Exception;
    .end local v3    # "exception":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;
    :goto_4
    goto :goto_2

    .line 877
    .restart local v0    # "codecInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    .restart local v2    # "e":Ljava/lang/Exception;
    .restart local v3    # "exception":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;
    :cond_5
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->preferredDecoderInitializationException:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;

    throw v1

    .line 882
    .end local v0    # "codecInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    .end local v2    # "e":Ljava/lang/Exception;
    .end local v3    # "exception":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;
    :cond_6
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->availableCodecInfos:Ljava/util/ArrayDeque;

    .line 883
    return-void

    .line 847
    :cond_7
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    const v3, -0xc34f

    invoke-direct {v0, v2, v1, p2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/lang/Throwable;ZI)V

    throw v0
.end method

.method private static maybeRequiresSecureDecoder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z
    .locals 5
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ")Z"
        }
    .end annotation

    .line 1792
    .local p0, "drmSession":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getMediaCrypto()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;

    .line 1793
    .local v0, "sessionMediaCrypto":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;
    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 1798
    return v1

    .line 1800
    :cond_0
    iget-boolean v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;->forceAllowInsecureDecoderComponents:Z

    if-eqz v2, :cond_1

    .line 1801
    const/4 v1, 0x0

    return v1

    .line 1805
    :cond_1
    :try_start_0
    new-instance v2, Landroid/media/MediaCrypto;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;->uuid:Ljava/util/UUID;

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;->sessionId:[B

    invoke-direct {v2, v3, v4}, Landroid/media/MediaCrypto;-><init>(Ljava/util/UUID;[B)V
    :try_end_0
    .catch Landroid/media/MediaCryptoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1809
    .local v2, "mediaCrypto":Landroid/media/MediaCrypto;
    nop

    .line 1811
    :try_start_1
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v2, v1}, Landroid/media/MediaCrypto;->requiresSecureDecoderComponent(Ljava/lang/String;)Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1813
    invoke-virtual {v2}, Landroid/media/MediaCrypto;->release()V

    .line 1811
    return v1

    .line 1813
    :catchall_0
    move-exception v1

    invoke-virtual {v2}, Landroid/media/MediaCrypto;->release()V

    .line 1814
    throw v1

    .line 1806
    .end local v2    # "mediaCrypto":Landroid/media/MediaCrypto;
    :catch_0
    move-exception v2

    .line 1808
    .local v2, "e":Landroid/media/MediaCryptoException;
    return v1
.end method

.method private processEndOfStream()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1703
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainAction:I

    packed-switch v0, :pswitch_data_0

    .line 1715
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputStreamEnded:Z

    .line 1716
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->renderToEndOfStream()V

    goto :goto_0

    .line 1705
    :pswitch_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->reinitializeCodec()V

    .line 1706
    goto :goto_0

    .line 1708
    :pswitch_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->updateDrmSessionOrReinitializeCodecV23()V

    .line 1709
    goto :goto_0

    .line 1711
    :pswitch_2
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->flushOrReinitializeCodec()Z

    .line 1712
    nop

    .line 1719
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private processOutputBuffersChanged()V
    .locals 2

    .line 1638
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_0

    .line 1639
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->getOutputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBuffers:[Ljava/nio/ByteBuffer;

    .line 1641
    :cond_0
    return-void
.end method

.method private processOutputFormat()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1618
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecHasOutputMediaFormat:Z

    .line 1619
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v1}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v1

    .line 1620
    .local v1, "mediaFormat":Landroid/media/MediaFormat;
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecAdaptationWorkaroundMode:I

    if-eqz v2, :cond_0

    .line 1621
    const-string/jumbo v2, "width"

    invoke-virtual {v1, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    const/16 v3, 0x20

    if-ne v2, v3, :cond_0

    .line 1622
    const-string v2, "height"

    invoke-virtual {v1, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    if-ne v2, v3, :cond_0

    .line 1625
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->shouldSkipAdaptationWorkaroundOutputBuffer:Z

    .line 1626
    return-void

    .line 1628
    :cond_0
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsMonoChannelCountWorkaround:Z

    if-eqz v2, :cond_1

    .line 1629
    const-string v2, "channel-count"

    invoke-virtual {v1, v2, v0}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 1631
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onOutputFormatChanged(Landroid/media/MediaCodec;Landroid/media/MediaFormat;)V

    .line 1632
    return-void
.end method

.method private readToFlagsOnlyBuffer(Z)Z
    .locals 4
    .param p1, "requireFormat"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 810
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getFormatHolder()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    move-result-object v0

    .line 811
    .local v0, "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->flagsOnlyBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->clear()V

    .line 812
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->flagsOnlyBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {p0, v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->readSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I

    move-result v1

    .line 813
    .local v1, "result":I
    const/4 v2, -0x5

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    .line 814
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;)V

    .line 815
    return v3

    .line 816
    :cond_0
    const/4 v2, -0x4

    if-ne v1, v2, :cond_1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->flagsOnlyBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 817
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputStreamEnded:Z

    .line 818
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->processEndOfStream()V

    .line 820
    :cond_1
    const/4 v2, 0x0

    return v2
.end method

.method private reinitializeCodec()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1730
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->releaseCodec()V

    .line 1731
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->maybeInitCodec()V

    .line 1732
    return-void
.end method

.method private resetCodecBuffers()V
    .locals 2

    .line 997
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_0

    .line 998
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputBuffers:[Ljava/nio/ByteBuffer;

    .line 999
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBuffers:[Ljava/nio/ByteBuffer;

    .line 1001
    :cond_0
    return-void
.end method

.method private resetInputBuffer()V
    .locals 2

    .line 1024
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputIndex:I

    .line 1025
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    const/4 v1, 0x0

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    .line 1026
    return-void
.end method

.method private resetOutputBuffer()V
    .locals 1

    .line 1029
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputIndex:I

    .line 1030
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputBuffer:Ljava/nio/ByteBuffer;

    .line 1031
    return-void
.end method

.method private setCodecDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;)V"
        }
    .end annotation

    .line 1039
    .local p1, "session":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->replaceSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 1040
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 1041
    return-void
.end method

.method private setSourceDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;)V"
        }
    .end annotation

    .line 1034
    .local p1, "session":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->replaceSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 1035
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 1036
    return-void
.end method

.method private shouldContinueFeeding(J)Z
    .locals 4
    .param p1, "drainStartTimeMs"    # J

    .line 985
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->renderTimeLimitMs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 986
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long/2addr v0, p1

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->renderTimeLimitMs:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 985
    :goto_1
    return v0
.end method

.method private shouldWaitForKeys(Z)Z
    .locals 4
    .param p1, "bufferEncrypted"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1208
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    if-nez p1, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->playClearSamplesWithoutKeys:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 1210
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->playClearSamplesWithoutKeys()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1213
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getState()I

    move-result v0

    .line 1214
    .local v0, "drmSessionState":I
    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    .line 1217
    const/4 v3, 0x4

    if-eq v0, v3, :cond_1

    move v1, v2

    :cond_1
    return v1

    .line 1215
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getError()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v1

    throw v1

    .line 1211
    .end local v0    # "drmSessionState":I
    :cond_3
    :goto_0
    return v1
.end method

.method private updateCodecOperatingRate()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1430
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    .line 1431
    return-void

    .line 1434
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->rendererOperatingRate:F

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1435
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getStreamFormats()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getCodecOperatingRateV23(FLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)F

    move-result v0

    .line 1436
    .local v0, "newCodecOperatingRate":F
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecOperatingRate:F

    cmpl-float v1, v1, v0

    if-nez v1, :cond_1

    goto :goto_0

    .line 1438
    :cond_1
    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v2, v0, v1

    if-nez v2, :cond_2

    .line 1441
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drainAndReinitializeCodec()V

    goto :goto_0

    .line 1442
    :cond_2
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecOperatingRate:F

    cmpl-float v1, v2, v1

    if-nez v1, :cond_3

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->assumedMinimumCodecOperatingRate:F

    cmpl-float v1, v0, v1

    if-lez v1, :cond_4

    .line 1446
    :cond_3
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 1447
    .local v1, "codecParameters":Landroid/os/Bundle;
    const-string v2, "operating-rate"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 1448
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v2, v1}, Landroid/media/MediaCodec;->setParameters(Landroid/os/Bundle;)V

    .line 1449
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecOperatingRate:F

    .line 1451
    .end local v1    # "codecParameters":Landroid/os/Bundle;
    :cond_4
    :goto_0
    return-void
.end method

.method private updateDrmSessionOrReinitializeCodecV23()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1749
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getMediaCrypto()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;

    .line 1750
    .local v0, "sessionMediaCrypto":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;
    if-nez v0, :cond_0

    .line 1757
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->reinitializeCodec()V

    .line 1758
    return-void

    .line 1760
    :cond_0
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->PLAYREADY_UUID:Ljava/util/UUID;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;->uuid:Ljava/util/UUID;

    invoke-virtual {v1, v2}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1763
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->reinitializeCodec()V

    .line 1764
    return-void

    .line 1767
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->flushOrReinitializeCodec()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1770
    return-void

    .line 1774
    :cond_2
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCrypto:Landroid/media/MediaCrypto;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;->sessionId:[B

    invoke-virtual {v1, v2}, Landroid/media/MediaCrypto;->setMediaDrmSession([B)V
    :try_end_0
    .catch Landroid/media/MediaCryptoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1777
    nop

    .line 1778
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->setCodecDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 1779
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainState:I

    .line 1780
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainAction:I

    .line 1781
    return-void

    .line 1775
    :catch_0
    move-exception v1

    .line 1776
    .local v1, "e":Landroid/media/MediaCryptoException;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v2

    throw v2
.end method


# virtual methods
.method protected canKeepCodec(Landroid/media/MediaCodec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 1
    .param p1, "codec"    # Landroid/media/MediaCodec;
    .param p2, "codecInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    .param p3, "oldFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p4, "newFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1380
    const/4 v0, 0x0

    return v0
.end method

.method protected abstract configureCodec(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Landroid/media/MediaCodec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Landroid/media/MediaCrypto;F)V
.end method

.method protected createDecoderException(Ljava/lang/Throwable;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderException;
    .locals 1
    .param p1, "cause"    # Ljava/lang/Throwable;
    .param p2, "codecInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    .line 805
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderException;

    invoke-direct {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderException;-><init>(Ljava/lang/Throwable;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;)V

    return-object v0
.end method

.method public experimental_setRenderTimeLimitMs(J)V
    .locals 0
    .param p1, "renderTimeLimitMs"    # J

    .line 436
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->renderTimeLimitMs:J

    .line 437
    return-void
.end method

.method public experimental_setSkipMediaCodecStopOnRelease(Z)V
    .locals 0
    .param p1, "enabled"    # Z

    .line 452
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->skipMediaCodecStopOnRelease:Z

    .line 453
    return-void
.end method

.method protected final flushOrReinitializeCodec()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 752
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->flushOrReleaseCodec()Z

    move-result v0

    .line 753
    .local v0, "released":Z
    if-eqz v0, :cond_0

    .line 754
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->maybeInitCodec()V

    .line 756
    :cond_0
    return v0
.end method

.method protected flushOrReleaseCodec()Z
    .locals 6

    .line 766
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 767
    return v1

    .line 769
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainAction:I

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-eq v0, v2, :cond_3

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsFlushWorkaround:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsSosFlushWorkaround:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecHasOutputMediaFormat:Z

    if-eqz v0, :cond_3

    :cond_1
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsEosFlushWorkaround:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReceivedEos:Z

    if-eqz v0, :cond_2

    goto :goto_0

    .line 777
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->flush()V

    .line 778
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->resetInputBuffer()V

    .line 779
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->resetOutputBuffer()V

    .line 780
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecHotswapDeadlineMs:J

    .line 781
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReceivedEos:Z

    .line 782
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReceivedBuffers:Z

    .line 783
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->waitingForFirstSyncSample:Z

    .line 784
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsAdaptationWorkaroundBuffer:Z

    .line 785
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->shouldSkipAdaptationWorkaroundOutputBuffer:Z

    .line 786
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->isDecodeOnlyOutputBuffer:Z

    .line 787
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->isLastOutputBuffer:Z

    .line 789
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->waitingForKeys:Z

    .line 790
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->decodeOnlyPresentationTimestamps:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 791
    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->largestQueuedPresentationTimeUs:J

    .line 792
    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->lastBufferInStreamPresentationTimeUs:J

    .line 793
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainState:I

    .line 794
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainAction:I

    .line 798
    nop

    .line 799
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReconfigured:Z

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReconfigurationState:I

    .line 800
    return v1

    .line 773
    :cond_3
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->releaseCodec()V

    .line 774
    return v3
.end method

.method protected final getCodec()Landroid/media/MediaCodec;
    .locals 1

    .line 594
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    return-object v0
.end method

.method protected final getCodecInfo()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    .locals 1

    .line 598
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    return-object v0
.end method

.method protected getCodecNeedsEosPropagation()Z
    .locals 1

    .line 576
    const/4 v0, 0x0

    return v0
.end method

.method protected getCodecOperatingRateV23(FLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)F
    .locals 1
    .param p1, "operatingRate"    # F
    .param p2, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p3, "streamFormats"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1421
    const/high16 v0, -0x40800000    # -1.0f

    return v0
.end method

.method protected abstract getDecoderInfos(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Z)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            "Z)",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil$DecoderQueryException;
        }
    .end annotation
.end method

.method protected getDequeueOutputBufferTimeoutUs()J
    .locals 2

    .line 1404
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method protected handleInputBufferSupplementalData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    .locals 0
    .param p1, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1342
    return-void
.end method

.method public isEnded()Z
    .locals 1

    .line 1385
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputStreamEnded:Z

    return v0
.end method

.method public isReady()Z
    .locals 4

    .line 1390
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->waitingForKeys:Z

    if-nez v0, :cond_1

    .line 1392
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->isSourceReady()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1393
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->hasOutputBuffer()Z

    move-result v0

    if-nez v0, :cond_0

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecHotswapDeadlineMs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 1395
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecHotswapDeadlineMs:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1390
    :goto_0
    return v0
.end method

.method protected final maybeInitCodec()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 518
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    if-nez v0, :cond_7

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 523
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->setCodecDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 525
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 526
    .local v0, "mimeType":Ljava/lang/String;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    if-eqz v1, :cond_6

    .line 527
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCrypto:Landroid/media/MediaCrypto;

    const/4 v2, 0x1

    if-nez v1, :cond_4

    .line 528
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getMediaCrypto()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;

    .line 529
    .local v1, "sessionMediaCrypto":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;
    if-nez v1, :cond_2

    .line 530
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getError()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;

    move-result-object v3

    .line 531
    .local v3, "drmError":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;
    if-eqz v3, :cond_1

    .line 538
    .end local v3    # "drmError":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;
    goto :goto_1

    .line 536
    .restart local v3    # "drmError":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;
    :cond_1
    return-void

    .line 540
    .end local v3    # "drmError":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;
    :cond_2
    :try_start_0
    new-instance v3, Landroid/media/MediaCrypto;

    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;->uuid:Ljava/util/UUID;

    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;->sessionId:[B

    invoke-direct {v3, v4, v5}, Landroid/media/MediaCrypto;-><init>(Ljava/util/UUID;[B)V

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCrypto:Landroid/media/MediaCrypto;
    :try_end_0
    .catch Landroid/media/MediaCryptoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 543
    nop

    .line 544
    iget-boolean v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;->forceAllowInsecureDecoderComponents:Z

    if-nez v3, :cond_3

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCrypto:Landroid/media/MediaCrypto;

    .line 546
    invoke-virtual {v3, v0}, Landroid/media/MediaCrypto;->requiresSecureDecoderComponent(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    move v3, v2

    goto :goto_0

    :cond_3
    const/4 v3, 0x0

    :goto_0
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCryptoRequiresSecureDecoder:Z

    goto :goto_1

    .line 541
    :catch_0
    move-exception v2

    .line 542
    .local v2, "e":Landroid/media/MediaCryptoException;
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v3

    throw v3

    .line 549
    .end local v1    # "sessionMediaCrypto":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;
    .end local v2    # "e":Landroid/media/MediaCryptoException;
    :cond_4
    :goto_1
    sget-boolean v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;->WORKAROUND_DEVICE_NEEDS_KEYS_TO_CONFIGURE_CODEC:Z

    if-eqz v1, :cond_6

    .line 550
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getState()I

    move-result v1

    .line 551
    .local v1, "drmSessionState":I
    if-eq v1, v2, :cond_5

    .line 553
    const/4 v2, 0x4

    if-eq v1, v2, :cond_6

    .line 555
    return-void

    .line 552
    :cond_5
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getError()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v2

    throw v2

    .line 561
    .end local v1    # "drmSessionState":I
    :cond_6
    :try_start_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCrypto:Landroid/media/MediaCrypto;

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCryptoRequiresSecureDecoder:Z

    invoke-direct {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->maybeInitCodecWithFallback(Landroid/media/MediaCrypto;Z)V
    :try_end_1
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException; {:try_start_1 .. :try_end_1} :catch_1

    .line 564
    nop

    .line 565
    return-void

    .line 562
    :catch_1
    move-exception v1

    .line 563
    .local v1, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v2

    throw v2

    .line 520
    .end local v0    # "mimeType":Ljava/lang/String;
    .end local v1    # "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderInitializationException;
    :cond_7
    :goto_2
    return-void
.end method

.method protected onCodecInitialized(Ljava/lang/String;JJ)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "initializedTimestampMs"    # J
    .param p4, "initializationDurationMs"    # J

    .line 1233
    return-void
.end method

.method protected onDisabled()V
    .locals 1

    .line 631
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 632
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 636
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->flushOrReleaseCodec()Z

    goto :goto_1

    .line 634
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onReset()V

    .line 638
    :goto_1
    return-void
.end method

.method protected onEnabled(Z)V
    .locals 1
    .param p1, "joining"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 603
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drmResourcesAcquired:Z

    if-nez v0, :cond_0

    .line 604
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drmResourcesAcquired:Z

    .line 605
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->prepare()V

    .line 607
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 608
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

    .line 1243
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->waitingForFirstSampleInFormat:Z

    .line 1244
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1245
    .local v1, "newFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget-boolean v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->includesDrmSession:Z

    if-eqz v2, :cond_0

    .line 1246
    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->drmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->setSourceDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    goto :goto_0

    .line 1248
    :cond_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 1249
    invoke-virtual {p0, v2, v1, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getUpdatedSourceDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 1251
    :goto_0
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1253
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    if-nez v2, :cond_1

    .line 1254
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->maybeInitCodec()V

    .line 1255
    return-void

    .line 1261
    :cond_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    if-nez v2, :cond_2

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    if-nez v2, :cond_5

    :cond_2
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    if-eqz v2, :cond_5

    :cond_3
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    if-eq v2, v3, :cond_4

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    iget-boolean v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->secure:Z

    if-nez v2, :cond_4

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 1265
    invoke-static {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->maybeRequiresSecureDecoder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v2

    if-nez v2, :cond_5

    :cond_4
    sget v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v3, 0x17

    if-ge v2, v3, :cond_6

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    if-eq v2, v3, :cond_6

    .line 1270
    :cond_5
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drainAndReinitializeCodec()V

    .line 1271
    return-void

    .line 1274
    :cond_6
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v2, v3, v4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->canKeepCodec(Landroid/media/MediaCodec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v2

    packed-switch v2, :pswitch_data_0

    .line 1313
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 1306
    :pswitch_0
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1307
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->updateCodecOperatingRate()V

    .line 1308
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    if-eq v0, v2, :cond_b

    .line 1309
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drainAndUpdateCodecDrmSession()V

    goto :goto_2

    .line 1288
    :pswitch_1
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsReconfigureWorkaround:Z

    if-eqz v2, :cond_7

    .line 1289
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drainAndReinitializeCodec()V

    goto :goto_2

    .line 1291
    :cond_7
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReconfigured:Z

    .line 1292
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecReconfigurationState:I

    .line 1293
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecAdaptationWorkaroundMode:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_9

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecAdaptationWorkaroundMode:I

    if-ne v2, v0, :cond_8

    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    if-ne v2, v3, :cond_8

    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    if-ne v2, v3, :cond_8

    goto :goto_1

    :cond_8
    const/4 v0, 0x0

    :cond_9
    :goto_1
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecNeedsAdaptationWorkaroundBuffer:Z

    .line 1298
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1299
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->updateCodecOperatingRate()V

    .line 1300
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    if-eq v0, v2, :cond_b

    .line 1301
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drainAndUpdateCodecDrmSession()V

    goto :goto_2

    .line 1279
    :pswitch_2
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1280
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->updateCodecOperatingRate()V

    .line 1281
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->sourceDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    if-eq v0, v2, :cond_a

    .line 1282
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drainAndUpdateCodecDrmSession()V

    goto :goto_2

    .line 1284
    :cond_a
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drainAndFlushCodec()V

    .line 1286
    goto :goto_2

    .line 1276
    :pswitch_3
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drainAndReinitializeCodec()V

    .line 1277
    nop

    .line 1315
    :cond_b
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onOutputFormatChanged(Landroid/media/MediaCodec;Landroid/media/MediaFormat;)V
    .locals 0
    .param p1, "codec"    # Landroid/media/MediaCodec;
    .param p2, "outputMediaFormat"    # Landroid/media/MediaFormat;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1329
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

    .line 612
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputStreamEnded:Z

    .line 613
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputStreamEnded:Z

    .line 614
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->pendingOutputEndOfStream:Z

    .line 615
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->flushOrReinitializeCodec()Z

    .line 616
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->formatQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;->clear()V

    .line 617
    return-void
.end method

.method protected onProcessedOutputBuffer(J)V
    .locals 0
    .param p1, "presentationTimeUs"    # J

    .line 1364
    return-void
.end method

.method protected onQueueInputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    .locals 0
    .param p1, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 1353
    return-void
.end method

.method protected onReset()V
    .locals 2

    .line 643
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->releaseCodec()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 645
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->setSourceDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 646
    nop

    .line 647
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drmResourcesAcquired:Z

    if-eqz v0, :cond_0

    .line 648
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drmResourcesAcquired:Z

    .line 649
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;->release()V

    .line 651
    :cond_0
    return-void

    .line 645
    :catchall_0
    move-exception v1

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->setSourceDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 646
    throw v1
.end method

.method protected onStarted()V
    .locals 0

    .line 694
    return-void
.end method

.method protected onStopped()V
    .locals 0

    .line 699
    return-void
.end method

.method protected abstract processOutputBuffer(JJLandroid/media/MediaCodec;Ljava/nio/ByteBuffer;IIJZZLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation
.end method

.method protected releaseCodec()V
    .locals 5

    .line 654
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->availableCodecInfos:Ljava/util/ArrayDeque;

    .line 655
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    .line 656
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 657
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecHasOutputMediaFormat:Z

    .line 658
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->resetInputBuffer()V

    .line 659
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->resetOutputBuffer()V

    .line 660
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->resetCodecBuffers()V

    .line 661
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->waitingForKeys:Z

    .line 662
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecHotswapDeadlineMs:J

    .line 663
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->decodeOnlyPresentationTimestamps:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    .line 664
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->largestQueuedPresentationTimeUs:J

    .line 665
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->lastBufferInStreamPresentationTimeUs:J

    .line 667
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    if-eqz v2, :cond_1

    .line 668
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->decoderReleaseCount:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->decoderReleaseCount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 670
    :try_start_1
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->skipMediaCodecStopOnRelease:Z

    if-nez v2, :cond_0

    .line 671
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->stop()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 674
    :cond_0
    :try_start_2
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->release()V

    .line 675
    goto :goto_0

    .line 674
    :catchall_0
    move-exception v2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v3}, Landroid/media/MediaCodec;->release()V

    .line 675
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 678
    :cond_1
    :goto_0
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    .line 680
    :try_start_3
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCrypto:Landroid/media/MediaCrypto;

    if-eqz v2, :cond_2

    .line 681
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCrypto:Landroid/media/MediaCrypto;

    invoke-virtual {v2}, Landroid/media/MediaCrypto;->release()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 684
    :cond_2
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCrypto:Landroid/media/MediaCrypto;

    .line 685
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCryptoRequiresSecureDecoder:Z

    .line 686
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->setCodecDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 687
    nop

    .line 688
    nop

    .line 689
    return-void

    .line 684
    :catchall_1
    move-exception v2

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCrypto:Landroid/media/MediaCrypto;

    .line 685
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCryptoRequiresSecureDecoder:Z

    .line 686
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->setCodecDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 687
    throw v2

    .line 678
    :catchall_2
    move-exception v2

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    .line 680
    :try_start_4
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCrypto:Landroid/media/MediaCrypto;

    if-eqz v3, :cond_3

    .line 681
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCrypto:Landroid/media/MediaCrypto;

    invoke-virtual {v3}, Landroid/media/MediaCrypto;->release()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 684
    :cond_3
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCrypto:Landroid/media/MediaCrypto;

    .line 685
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCryptoRequiresSecureDecoder:Z

    .line 686
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->setCodecDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 687
    nop

    .line 688
    throw v2

    .line 684
    :catchall_3
    move-exception v2

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCrypto:Landroid/media/MediaCrypto;

    .line 685
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCryptoRequiresSecureDecoder:Z

    .line 686
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->setCodecDrmSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)V

    .line 687
    throw v2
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

    .line 703
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->pendingOutputEndOfStream:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 704
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->pendingOutputEndOfStream:Z

    .line 705
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->processEndOfStream()V

    .line 708
    :cond_0
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputStreamEnded:Z

    if-eqz v0, :cond_1

    .line 709
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->renderToEndOfStream()V

    .line 710
    return-void

    .line 712
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-nez v0, :cond_2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->readToFlagsOnlyBuffer(Z)Z

    move-result v0

    if-nez v0, :cond_2

    .line 714
    return-void

    .line 717
    :cond_2
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->maybeInitCodec()V

    .line 718
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    if-eqz v0, :cond_5

    .line 719
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 720
    .local v0, "drainStartTimeMs":J
    const-string v2, "drainAndFeed"

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->beginSection(Ljava/lang/String;)V

    .line 721
    :goto_0
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drainOutputBuffer(JJ)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    .line 722
    :cond_3
    :goto_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->feedInputBuffer()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->shouldContinueFeeding(J)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_1

    .line 723
    :cond_4
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->endSection()V

    .line 724
    .end local v0    # "drainStartTimeMs":J
    goto :goto_2

    .line 725
    :cond_5
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->skippedInputBufferCount:I

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->skipSource(J)I

    move-result v3

    add-int/2addr v2, v3

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->skippedInputBufferCount:I

    .line 730
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->readToFlagsOnlyBuffer(Z)Z

    .line 732
    :goto_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->ensureUpdated()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 738
    nop

    .line 739
    return-void

    .line 733
    :catch_0
    move-exception v0

    .line 734
    .local v0, "e":Ljava/lang/IllegalStateException;
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->isMediaCodecException(Ljava/lang/IllegalStateException;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 735
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v1

    throw v1

    .line 737
    :cond_6
    throw v0
.end method

.method protected renderToEndOfStream()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1695
    return-void
.end method

.method public final setOperatingRate(F)V
    .locals 2
    .param p1, "operatingRate"    # F
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 621
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->rendererOperatingRate:F

    .line 622
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codec:Landroid/media/MediaCodec;

    if-eqz v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->codecDrainAction:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    .line 624
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->getState()I

    move-result v0

    if-eqz v0, :cond_0

    .line 625
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->updateCodecOperatingRate()V

    .line 627
    :cond_0
    return-void
.end method

.method protected final setPendingOutputEndOfStream()V
    .locals 1

    .line 1726
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->pendingOutputEndOfStream:Z

    .line 1727
    return-void
.end method

.method protected shouldInitCodec(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;)Z
    .locals 1
    .param p1, "codecInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    .line 568
    const/4 v0, 0x1

    return v0
.end method

.method public final supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 2
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 465
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->mediaCodecSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    invoke-virtual {p0, v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v0
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil$DecoderQueryException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 466
    :catch_0
    move-exception v0

    .line 467
    .local v0, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil$DecoderQueryException;
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v1

    throw v1
.end method

.method protected abstract supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil$DecoderQueryException;
        }
    .end annotation
.end method

.method public final supportsMixedMimeTypeAdaptation()I
    .locals 1

    .line 458
    const/16 v0, 0x8

    return v0
.end method

.method protected final updateOutputFormatForTime(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 1
    .param p1, "presentationTimeUs"    # J

    .line 586
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->formatQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimedValueQueue;->pollFloor(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 587
    .local v0, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    if-eqz v0, :cond_0

    .line 588
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->outputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 590
    :cond_0
    return-object v0
.end method
