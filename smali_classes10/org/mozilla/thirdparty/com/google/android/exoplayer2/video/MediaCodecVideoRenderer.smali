.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;
.source "MediaCodecVideoRenderer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$VideoDecoderException;
    }
.end annotation


# static fields
.field private static final INITIAL_FORMAT_MAX_INPUT_SIZE_SCALE_FACTOR:F = 1.5f

.field private static final KEY_CROP_BOTTOM:Ljava/lang/String; = "crop-bottom"

.field private static final KEY_CROP_LEFT:Ljava/lang/String; = "crop-left"

.field private static final KEY_CROP_RIGHT:Ljava/lang/String; = "crop-right"

.field private static final KEY_CROP_TOP:Ljava/lang/String; = "crop-top"

.field private static final MAX_PENDING_OUTPUT_STREAM_OFFSET_COUNT:I = 0xa

.field private static final STANDARD_LONG_EDGE_VIDEO_PX:[I

.field private static final TAG:Ljava/lang/String; = "MediaCodecVideoRenderer"

.field private static final TUNNELING_EOS_PRESENTATION_TIME_US:J = 0x7fffffffffffffffL

.field private static deviceNeedsSetOutputSurfaceWorkaround:Z

.field private static evaluatedDeviceNeedsSetOutputSurfaceWorkaround:Z


# instance fields
.field private final allowedJoiningTimeMs:J

.field private buffersInCodecCount:I

.field private codecHandlesHdr10PlusOutOfBandMetadata:Z

.field private codecMaxValues:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;

.field private codecNeedsSetOutputSurfaceWorkaround:Z

.field private consecutiveDroppedFrameCount:I

.field private final context:Landroid/content/Context;

.field private currentHeight:I

.field private currentMediaFormat:Landroid/media/MediaFormat;

.field private currentPixelWidthHeightRatio:F

.field private currentUnappliedRotationDegrees:I

.field private currentWidth:I

.field private final deviceNeedsNoPostProcessWorkaround:Z

.field private droppedFrameAccumulationStartTimeMs:J

.field private droppedFrames:I

.field private dummySurface:Landroid/view/Surface;

.field private final eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

.field private frameMetadataListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameMetadataListener;

.field private final frameReleaseTimeHelper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;

.field private initialPositionUs:J

.field private joiningDeadlineMs:J

.field private lastInputTimeUs:J

.field private lastRenderTimeUs:J

.field private final maxDroppedFramesToNotify:I

.field private outputStreamOffsetUs:J

.field private pendingOutputStreamOffsetCount:I

.field private final pendingOutputStreamOffsetsUs:[J

.field private final pendingOutputStreamSwitchTimesUs:[J

.field private pendingPixelWidthHeightRatio:F

.field private pendingRotationDegrees:I

.field private renderedFirstFrame:Z

.field private reportedHeight:I

.field private reportedPixelWidthHeightRatio:F

.field private reportedUnappliedRotationDegrees:I

.field private reportedWidth:I

.field private scalingMode:I

.field private surface:Landroid/view/Surface;

.field private tunneling:Z

.field private tunnelingAudioSessionId:I

.field tunnelingOnFrameRenderedListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 87
    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->STANDARD_LONG_EDGE_VIDEO_PX:[I

    return-void

    :array_0
    .array-data 4
        0x780
        0x640
        0x5a0
        0x500
        0x3c0
        0x356
        0x280
        0x21c
        0x1e0
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    .line 174
    const-wide/16 v0, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;J)V

    .line 175
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;J)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .param p3, "allowedJoiningTimeMs"    # J

    .line 185
    const/4 v6, 0x0

    const/4 v7, -0x1

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "mediaCodecSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .end local p3    # "allowedJoiningTimeMs":J
    .local v1, "context":Landroid/content/Context;
    .local v2, "mediaCodecSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .local v3, "allowedJoiningTimeMs":J
    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;JLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;I)V

    .line 192
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;JLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;I)V
    .locals 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .param p3, "allowedJoiningTimeMs"    # J
    .param p5, "eventHandler"    # Landroid/os/Handler;
    .param p6, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    .param p7, "maxDroppedFramesToNotify"    # I

    .line 213
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v7, p5

    move-object/from16 v8, p6

    move/from16 v9, p7

    invoke-direct/range {v0 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;I)V

    .line 222
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;I)V
    .locals 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .param p3, "allowedJoiningTimeMs"    # J
    .param p6, "playClearSamplesWithoutKeys"    # Z
    .param p7, "eventHandler"    # Landroid/os/Handler;
    .param p8, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    .param p9, "maxDroppedFramesToNotify"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;",
            "J",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;Z",
            "Landroid/os/Handler;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;",
            "I)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 256
    .local p5, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;I)V

    .line 266
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;I)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .param p3, "allowedJoiningTimeMs"    # J
    .param p6, "playClearSamplesWithoutKeys"    # Z
    .param p7, "enableDecoderFallback"    # Z
    .param p8, "eventHandler"    # Landroid/os/Handler;
    .param p9, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    .param p10, "maxDroppedFramesToNotify"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;",
            "J",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;ZZ",
            "Landroid/os/Handler;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;",
            "I)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 338
    .local p5, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    const/4 v1, 0x2

    const/high16 v6, 0x41f00000    # 30.0f

    move-object v0, p0

    move-object v2, p2

    move-object v3, p5

    move v4, p6

    move v5, p7

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;-><init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZF)V

    .line 345
    iput-wide p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->allowedJoiningTimeMs:J

    .line 346
    move/from16 v1, p10

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->maxDroppedFramesToNotify:I

    .line 347
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->context:Landroid/content/Context;

    .line 348
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->frameReleaseTimeHelper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;

    .line 349
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    move-object/from16 v4, p9

    invoke-direct {v2, p8, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;-><init>(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;)V

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    .line 350
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->deviceNeedsNoPostProcessWorkaround()Z

    move-result v2

    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->deviceNeedsNoPostProcessWorkaround:Z

    .line 351
    const/16 v2, 0xa

    new-array v5, v2, [J

    iput-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetsUs:[J

    .line 352
    new-array v2, v2, [J

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamSwitchTimesUs:[J

    .line 353
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->outputStreamOffsetUs:J

    .line 354
    iput-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->lastInputTimeUs:J

    .line 355
    iput-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->joiningDeadlineMs:J

    .line 356
    const/4 v2, -0x1

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentWidth:I

    .line 357
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentHeight:I

    .line 358
    const/high16 v2, -0x40800000    # -1.0f

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentPixelWidthHeightRatio:F

    .line 359
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingPixelWidthHeightRatio:F

    .line 360
    const/4 v2, 0x1

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->scalingMode:I

    .line 361
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->clearReportedVideoSize()V

    .line 362
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;JZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;I)V
    .locals 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .param p3, "allowedJoiningTimeMs"    # J
    .param p5, "enableDecoderFallback"    # Z
    .param p6, "eventHandler"    # Landroid/os/Handler;
    .param p7, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    .param p8, "maxDroppedFramesToNotify"    # I

    .line 291
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move/from16 v10, p8

    invoke-direct/range {v0 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;I)V

    .line 301
    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;

    .line 78
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->onProcessedTunneledEndOfStream()V

    return-void
.end method

.method private clearRenderedFirstFrame()V
    .locals 2

    .line 1224
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->renderedFirstFrame:Z

    .line 1229
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunneling:Z

    if-eqz v0, :cond_0

    .line 1230
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getCodec()Landroid/media/MediaCodec;

    move-result-object v0

    .line 1232
    .local v0, "codec":Landroid/media/MediaCodec;
    if-eqz v0, :cond_0

    .line 1233
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;

    invoke-direct {v1, p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;Landroid/media/MediaCodec;)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunnelingOnFrameRenderedListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;

    .line 1236
    .end local v0    # "codec":Landroid/media/MediaCodec;
    :cond_0
    return-void
.end method

.method private clearReportedVideoSize()V
    .locals 2

    .line 1252
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->reportedWidth:I

    .line 1253
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->reportedHeight:I

    .line 1254
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->reportedPixelWidthHeightRatio:F

    .line 1255
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->reportedUnappliedRotationDegrees:I

    .line 1256
    return-void
.end method

.method private static configureTunnelingV21(Landroid/media/MediaFormat;I)V
    .locals 2
    .param p0, "mediaFormat"    # Landroid/media/MediaFormat;
    .param p1, "tunnelingAudioSessionId"    # I

    .line 1313
    const-string/jumbo v0, "tunneled-playback"

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/media/MediaFormat;->setFeatureEnabled(Ljava/lang/String;Z)V

    .line 1314
    const-string v0, "audio-session-id"

    invoke-virtual {p0, v0, p1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 1315
    return-void
.end method

.method private static deviceNeedsNoPostProcessWorkaround()Z
    .locals 2

    .line 1587
    const-string v0, "NVIDIA"

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static getCodecMaxInputSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Ljava/lang/String;II)I
    .locals 4
    .param p0, "codecInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    .param p1, "sampleMimeType"    # Ljava/lang/String;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .line 1527
    const/4 v0, -0x1

    if-eq p2, v0, :cond_4

    if-ne p3, v0, :cond_0

    goto/16 :goto_4

    .line 1535
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    :cond_1
    goto :goto_0

    :sswitch_0
    const-string/jumbo v1, "video/x-vnd.on2.vp9"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x5

    goto :goto_1

    :sswitch_1
    const-string/jumbo v1, "video/x-vnd.on2.vp8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x3

    goto :goto_1

    :sswitch_2
    const-string/jumbo v1, "video/avc"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x2

    goto :goto_1

    :sswitch_3
    const-string/jumbo v1, "video/mp4v-es"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :sswitch_4
    const-string/jumbo v1, "video/hevc"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x4

    goto :goto_1

    :sswitch_5
    const-string/jumbo v1, "video/3gpp"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :goto_0
    move v1, v0

    :goto_1
    packed-switch v1, :pswitch_data_0

    .line 1566
    return v0

    .line 1561
    :pswitch_0
    mul-int v0, p2, p3

    .line 1562
    .local v0, "maxPixels":I
    const/4 v1, 0x4

    .line 1563
    .local v1, "minCompressionRatio":I
    goto :goto_3

    .line 1556
    .end local v0    # "maxPixels":I
    .end local v1    # "minCompressionRatio":I
    :pswitch_1
    mul-int v0, p2, p3

    .line 1557
    .restart local v0    # "maxPixels":I
    const/4 v1, 0x2

    .line 1558
    .restart local v1    # "minCompressionRatio":I
    goto :goto_3

    .line 1542
    .end local v0    # "maxPixels":I
    .end local v1    # "minCompressionRatio":I
    :pswitch_2
    const-string v1, "BRAVIA 4K 2015"

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MANUFACTURER:Ljava/lang/String;

    .line 1543
    const-string v2, "Amazon"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MODEL:Ljava/lang/String;

    .line 1544
    const-string v2, "KFSOWI"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MODEL:Ljava/lang/String;

    .line 1545
    const-string v2, "AFTS"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->secure:Z

    if-eqz v1, :cond_2

    goto :goto_2

    .line 1551
    :cond_2
    const/16 v0, 0x10

    invoke-static {p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->ceilDivide(II)I

    move-result v1

    invoke-static {p3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->ceilDivide(II)I

    move-result v2

    mul-int/2addr v1, v2

    mul-int/2addr v1, v0

    mul-int/2addr v0, v1

    .line 1552
    .restart local v0    # "maxPixels":I
    const/4 v1, 0x2

    .line 1553
    .restart local v1    # "minCompressionRatio":I
    goto :goto_3

    .line 1548
    .end local v0    # "maxPixels":I
    .end local v1    # "minCompressionRatio":I
    :cond_3
    :goto_2
    return v0

    .line 1538
    :pswitch_3
    mul-int v0, p2, p3

    .line 1539
    .restart local v0    # "maxPixels":I
    const/4 v1, 0x2

    .line 1540
    .restart local v1    # "minCompressionRatio":I
    nop

    .line 1569
    :goto_3
    mul-int/lit8 v2, v0, 0x3

    mul-int/lit8 v3, v1, 0x2

    div-int/2addr v2, v3

    return v2

    .line 1529
    .end local v0    # "maxPixels":I
    .end local v1    # "minCompressionRatio":I
    :cond_4
    :goto_4
    return v0

    :sswitch_data_0
    .sparse-switch
        -0x63306f58 -> :sswitch_5
        -0x63185e82 -> :sswitch_4
        0x46cdc642 -> :sswitch_3
        0x4f62373a -> :sswitch_2
        0x5f50bed8 -> :sswitch_1
        0x5f50bed9 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private static getCodecMaxSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Landroid/graphics/Point;
    .locals 16
    .param p0, "codecInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1455
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget v0, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    iget v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    const/4 v4, 0x0

    if-le v0, v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v4

    :goto_0
    move v3, v0

    .line 1456
    .local v3, "isVerticalVideo":Z
    if-eqz v3, :cond_1

    iget v0, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    goto :goto_1

    :cond_1
    iget v0, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    :goto_1
    move v5, v0

    .line 1457
    .local v5, "formatLongEdgePx":I
    if-eqz v3, :cond_2

    iget v0, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    goto :goto_2

    :cond_2
    iget v0, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    :goto_2
    move v6, v0

    .line 1458
    .local v6, "formatShortEdgePx":I
    int-to-float v0, v6

    int-to-float v7, v5

    div-float v7, v0, v7

    .line 1459
    .local v7, "aspectRatio":F
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->STANDARD_LONG_EDGE_VIDEO_PX:[I

    array-length v8, v0

    :goto_3
    const/4 v9, 0x0

    if-ge v4, v8, :cond_c

    aget v10, v0, v4

    .line 1460
    .local v10, "longEdgePx":I
    int-to-float v11, v10

    mul-float/2addr v11, v7

    float-to-int v11, v11

    .line 1461
    .local v11, "shortEdgePx":I
    if-le v10, v5, :cond_b

    if-gt v11, v6, :cond_3

    move v15, v3

    goto/16 :goto_9

    .line 1464
    :cond_3
    sget v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v13, 0x15

    if-lt v12, v13, :cond_7

    .line 1465
    if-eqz v3, :cond_4

    move v9, v11

    goto :goto_4

    :cond_4
    move v9, v10

    .line 1466
    :goto_4
    if-eqz v3, :cond_5

    move v12, v10

    goto :goto_5

    :cond_5
    move v12, v11

    .line 1465
    :goto_5
    invoke-virtual {v1, v9, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->alignVideoSizeV21(II)Landroid/graphics/Point;

    move-result-object v9

    .line 1467
    .local v9, "alignedSize":Landroid/graphics/Point;
    iget v12, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    .line 1468
    .local v12, "frameRate":F
    iget v13, v9, Landroid/graphics/Point;->x:I

    iget v14, v9, Landroid/graphics/Point;->y:I

    move v15, v3

    .end local v3    # "isVerticalVideo":Z
    .local v15, "isVerticalVideo":Z
    float-to-double v2, v12

    invoke-virtual {v1, v13, v14, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->isVideoSizeAndRateSupportedV21(IID)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1469
    return-object v9

    .line 1471
    .end local v9    # "alignedSize":Landroid/graphics/Point;
    .end local v12    # "frameRate":F
    :cond_6
    goto :goto_8

    .line 1474
    .end local v15    # "isVerticalVideo":Z
    .restart local v3    # "isVerticalVideo":Z
    :cond_7
    move v15, v3

    .end local v3    # "isVerticalVideo":Z
    .restart local v15    # "isVerticalVideo":Z
    const/16 v2, 0x10

    :try_start_0
    invoke-static {v10, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->ceilDivide(II)I

    move-result v3

    mul-int/lit8 v10, v3, 0x10

    .line 1475
    invoke-static {v11, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->ceilDivide(II)I

    move-result v3

    mul-int/lit8 v11, v3, 0x10

    .line 1476
    mul-int v2, v10, v11

    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil;->maxH264DecodableFrameSize()I

    move-result v3

    if-gt v2, v3, :cond_a

    .line 1477
    new-instance v0, Landroid/graphics/Point;

    .line 1478
    if-eqz v15, :cond_8

    move v2, v11

    goto :goto_6

    :cond_8
    move v2, v10

    .line 1479
    :goto_6
    if-eqz v15, :cond_9

    move v3, v10

    goto :goto_7

    :cond_9
    move v3, v11

    :goto_7
    invoke-direct {v0, v2, v3}, Landroid/graphics/Point;-><init>(II)V
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil$DecoderQueryException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1477
    return-object v0

    .line 1484
    :cond_a
    nop

    .line 1459
    .end local v10    # "longEdgePx":I
    .end local v11    # "shortEdgePx":I
    :goto_8
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v2, p1

    move v3, v15

    goto :goto_3

    .line 1481
    .restart local v10    # "longEdgePx":I
    .restart local v11    # "shortEdgePx":I
    :catch_0
    move-exception v0

    .line 1483
    .local v0, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil$DecoderQueryException;
    return-object v9

    .line 1461
    .end local v0    # "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil$DecoderQueryException;
    .end local v15    # "isVerticalVideo":Z
    .restart local v3    # "isVerticalVideo":Z
    :cond_b
    move v15, v3

    .line 1463
    .end local v3    # "isVerticalVideo":Z
    .restart local v15    # "isVerticalVideo":Z
    :goto_9
    return-object v9

    .line 1487
    .end local v10    # "longEdgePx":I
    .end local v11    # "shortEdgePx":I
    .end local v15    # "isVerticalVideo":Z
    .restart local v3    # "isVerticalVideo":Z
    :cond_c
    return-object v9
.end method

.method private static getDecoderInfos(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ZZ)Ljava/util/List;
    .locals 5
    .param p0, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p2, "requiresSecureDecoder"    # Z
    .param p3, "requiresTunnelingDecoder"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            "ZZ)",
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

    .line 446
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 447
    .local v0, "mimeType":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 448
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 450
    :cond_0
    nop

    .line 451
    invoke-interface {p0, v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;->getDecoderInfos(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v1

    .line 453
    .local v1, "decoderInfos":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;>;"
    invoke-static {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil;->getDecoderInfosSortedByFormatSupport(Ljava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Ljava/util/List;

    move-result-object v1

    .line 454
    const-string/jumbo v2, "video/dolby-vision"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 457
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil;->getCodecProfileAndLevel(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Landroid/util/Pair;

    move-result-object v2

    .line 458
    .local v2, "codecProfileAndLevel":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    if-eqz v2, :cond_3

    .line 459
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 460
    .local v3, "profile":I
    const/16 v4, 0x10

    if-eq v3, v4, :cond_2

    const/16 v4, 0x100

    if-ne v3, v4, :cond_1

    goto :goto_0

    .line 465
    :cond_1
    const/16 v4, 0x200

    if-ne v3, v4, :cond_3

    .line 466
    nop

    .line 467
    const-string/jumbo v4, "video/avc"

    invoke-interface {p0, v4, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;->getDecoderInfos(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v4

    .line 466
    invoke-interface {v1, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    .line 462
    :cond_2
    :goto_0
    nop

    .line 463
    const-string/jumbo v4, "video/hevc"

    invoke-interface {p0, v4, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;->getDecoderInfos(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v4

    .line 462
    invoke-interface {v1, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 472
    .end local v2    # "codecProfileAndLevel":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .end local v3    # "profile":I
    :cond_3
    :goto_1
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    return-object v2
.end method

.method private static getMaxInputSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 4
    .param p0, "codecInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1499
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 1502
    const/4 v0, 0x0

    .line 1503
    .local v0, "totalInitializationDataSize":I
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 1504
    .local v1, "initializationDataCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_0

    .line 1505
    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    array-length v3, v3

    add-int/2addr v0, v3

    .line 1504
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1507
    .end local v2    # "i":I
    :cond_0
    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    add-int/2addr v2, v0

    return v2

    .line 1511
    .end local v0    # "totalInitializationDataSize":I
    .end local v1    # "initializationDataCount":I
    :cond_1
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    invoke-static {p0, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getCodecMaxInputSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Ljava/lang/String;II)I

    move-result v0

    return v0
.end method

.method private static isBufferLate(J)Z
    .locals 2
    .param p0, "earlyUs"    # J

    .line 1291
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

    .line 1296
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

.method private maybeNotifyDroppedFrames()V
    .locals 6

    .line 1280
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->droppedFrames:I

    if-lez v0, :cond_0

    .line 1281
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 1282
    .local v0, "now":J
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->droppedFrameAccumulationStartTimeMs:J

    sub-long v2, v0, v2

    .line 1283
    .local v2, "elapsedMs":J
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->droppedFrames:I

    invoke-virtual {v4, v5, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->droppedFrames(IJ)V

    .line 1284
    const/4 v4, 0x0

    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->droppedFrames:I

    .line 1285
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->droppedFrameAccumulationStartTimeMs:J

    .line 1287
    .end local v0    # "now":J
    .end local v2    # "elapsedMs":J
    :cond_0
    return-void
.end method

.method private maybeNotifyVideoSizeChanged()V
    .locals 5

    .line 1259
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentWidth:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentHeight:I

    if-eq v0, v1, :cond_2

    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->reportedWidth:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentWidth:I

    if-ne v0, v1, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->reportedHeight:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentHeight:I

    if-ne v0, v1, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->reportedUnappliedRotationDegrees:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentUnappliedRotationDegrees:I

    if-ne v0, v1, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->reportedPixelWidthHeightRatio:F

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentPixelWidthHeightRatio:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_2

    .line 1263
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentWidth:I

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentHeight:I

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentUnappliedRotationDegrees:I

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentPixelWidthHeightRatio:F

    invoke-virtual {v0, v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->videoSizeChanged(IIIF)V

    .line 1265
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentWidth:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->reportedWidth:I

    .line 1266
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentHeight:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->reportedHeight:I

    .line 1267
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentUnappliedRotationDegrees:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->reportedUnappliedRotationDegrees:I

    .line 1268
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentPixelWidthHeightRatio:F

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->reportedPixelWidthHeightRatio:F

    .line 1270
    :cond_2
    return-void
.end method

.method private maybeRenotifyRenderedFirstFrame()V
    .locals 2

    .line 1246
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->renderedFirstFrame:Z

    if-eqz v0, :cond_0

    .line 1247
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->surface:Landroid/view/Surface;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->renderedFirstFrame(Landroid/view/Surface;)V

    .line 1249
    :cond_0
    return-void
.end method

.method private maybeRenotifyVideoSizeChanged()V
    .locals 5

    .line 1273
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->reportedWidth:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->reportedHeight:I

    if-eq v0, v1, :cond_1

    .line 1274
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->reportedWidth:I

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->reportedHeight:I

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->reportedUnappliedRotationDegrees:I

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->reportedPixelWidthHeightRatio:F

    invoke-virtual {v0, v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->videoSizeChanged(IIIF)V

    .line 1277
    :cond_1
    return-void
.end method

.method private notifyFrameMetadataListener(JJLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Landroid/media/MediaFormat;)V
    .locals 8
    .param p1, "presentationTimeUs"    # J
    .param p3, "releaseTimeNs"    # J
    .param p5, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p6, "mediaFormat"    # Landroid/media/MediaFormat;

    .line 981
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->frameMetadataListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameMetadataListener;

    if-eqz v0, :cond_0

    .line 982
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->frameMetadataListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameMetadataListener;

    move-wide v2, p1

    move-wide v4, p3

    move-object v6, p5

    move-object v7, p6

    .end local p1    # "presentationTimeUs":J
    .end local p3    # "releaseTimeNs":J
    .end local p5    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local p6    # "mediaFormat":Landroid/media/MediaFormat;
    .local v2, "presentationTimeUs":J
    .local v4, "releaseTimeNs":J
    .local v6, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .local v7, "mediaFormat":Landroid/media/MediaFormat;
    invoke-interface/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameMetadataListener;->onVideoFrameAboutToBeRendered(JJLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Landroid/media/MediaFormat;)V

    goto :goto_0

    .line 981
    .end local v2    # "presentationTimeUs":J
    .end local v4    # "releaseTimeNs":J
    .end local v6    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v7    # "mediaFormat":Landroid/media/MediaFormat;
    .restart local p1    # "presentationTimeUs":J
    .restart local p3    # "releaseTimeNs":J
    .restart local p5    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .restart local p6    # "mediaFormat":Landroid/media/MediaFormat;
    :cond_0
    move-wide v2, p1

    move-wide v4, p3

    move-object v6, p5

    move-object v7, p6

    .line 985
    .end local p1    # "presentationTimeUs":J
    .end local p3    # "releaseTimeNs":J
    .end local p5    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local p6    # "mediaFormat":Landroid/media/MediaFormat;
    .restart local v2    # "presentationTimeUs":J
    .restart local v4    # "releaseTimeNs":J
    .restart local v6    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .restart local v7    # "mediaFormat":Landroid/media/MediaFormat;
    :goto_0
    return-void
.end method

.method private onProcessedTunneledEndOfStream()V
    .locals 0

    .line 1010
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->setPendingOutputEndOfStream()V

    .line 1011
    return-void
.end method

.method private processOutputFormat(Landroid/media/MediaCodec;II)V
    .locals 3
    .param p1, "codec"    # Landroid/media/MediaCodec;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .line 958
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentWidth:I

    .line 959
    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentHeight:I

    .line 960
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingPixelWidthHeightRatio:F

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentPixelWidthHeightRatio:F

    .line 961
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    .line 973
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingRotationDegrees:I

    .line 961
    const/16 v2, 0x15

    if-lt v0, v2, :cond_1

    .line 965
    const/16 v0, 0x5a

    if-eq v1, v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingRotationDegrees:I

    const/16 v1, 0x10e

    if-ne v0, v1, :cond_2

    .line 966
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentWidth:I

    .line 967
    .local v0, "rotatedHeight":I
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentHeight:I

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentWidth:I

    .line 968
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentHeight:I

    .line 969
    const/high16 v1, 0x3f800000    # 1.0f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentPixelWidthHeightRatio:F

    div-float/2addr v1, v2

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentPixelWidthHeightRatio:F

    .line 970
    .end local v0    # "rotatedHeight":I
    goto :goto_0

    .line 973
    :cond_1
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentUnappliedRotationDegrees:I

    .line 976
    :cond_2
    :goto_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->scalingMode:I

    invoke-virtual {p1, v0}, Landroid/media/MediaCodec;->setVideoScalingMode(I)V

    .line 977
    return-void
.end method

.method private static setHdr10PlusInfoV29(Landroid/media/MediaCodec;[B)V
    .locals 2
    .param p0, "codec"    # Landroid/media/MediaCodec;
    .param p1, "hdr10PlusInfo"    # [B

    .line 1301
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1302
    .local v0, "codecParameters":Landroid/os/Bundle;
    const-string v1, "hdr10-plus-info"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 1303
    invoke-virtual {p0, v0}, Landroid/media/MediaCodec;->setParameters(Landroid/os/Bundle;)V

    .line 1304
    return-void
.end method

.method private setJoiningDeadlineMs()V
    .locals 4

    .line 1219
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->allowedJoiningTimeMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 1220
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->allowedJoiningTimeMs:J

    add-long/2addr v0, v2

    goto :goto_0

    :cond_0
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    :goto_0
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->joiningDeadlineMs:J

    .line 1221
    return-void
.end method

.method private static setOutputSurfaceV23(Landroid/media/MediaCodec;Landroid/view/Surface;)V
    .locals 0
    .param p0, "codec"    # Landroid/media/MediaCodec;
    .param p1, "surface"    # Landroid/view/Surface;

    .line 1308
    invoke-virtual {p0, p1}, Landroid/media/MediaCodec;->setOutputSurface(Landroid/view/Surface;)V

    .line 1309
    return-void
.end method

.method private setSurface(Landroid/view/Surface;)V
    .locals 4
    .param p1, "surface"    # Landroid/view/Surface;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 608
    if-nez p1, :cond_1

    .line 610
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    if-eqz v0, :cond_0

    .line 611
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    goto :goto_0

    .line 613
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getCodecInfo()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    move-result-object v0

    .line 614
    .local v0, "codecInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    if-eqz v0, :cond_1

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->shouldUseDummySurface(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 615
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->context:Landroid/content/Context;

    iget-boolean v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->secure:Z

    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/DummySurface;->newInstanceV17(Landroid/content/Context;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/DummySurface;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    .line 616
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    .line 621
    .end local v0    # "codecInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->surface:Landroid/view/Surface;

    if-eq v0, p1, :cond_5

    .line 622
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->surface:Landroid/view/Surface;

    .line 623
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getState()I

    move-result v0

    .line 624
    .local v0, "state":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getCodec()Landroid/media/MediaCodec;

    move-result-object v1

    .line 625
    .local v1, "codec":Landroid/media/MediaCodec;
    if-eqz v1, :cond_3

    .line 626
    sget v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v3, 0x17

    if-lt v2, v3, :cond_2

    if-eqz p1, :cond_2

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->codecNeedsSetOutputSurfaceWorkaround:Z

    if-nez v2, :cond_2

    .line 627
    invoke-static {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->setOutputSurfaceV23(Landroid/media/MediaCodec;Landroid/view/Surface;)V

    goto :goto_1

    .line 629
    :cond_2
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->releaseCodec()V

    .line 630
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->maybeInitCodec()V

    .line 633
    :cond_3
    :goto_1
    if-eqz p1, :cond_4

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    if-eq p1, v2, :cond_4

    .line 635
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->maybeRenotifyVideoSizeChanged()V

    .line 637
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->clearRenderedFirstFrame()V

    .line 638
    const/4 v2, 0x2

    if-ne v0, v2, :cond_6

    .line 639
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->setJoiningDeadlineMs()V

    goto :goto_2

    .line 643
    :cond_4
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->clearReportedVideoSize()V

    .line 644
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->clearRenderedFirstFrame()V

    goto :goto_2

    .line 646
    .end local v0    # "state":I
    .end local v1    # "codec":Landroid/media/MediaCodec;
    :cond_5
    if-eqz p1, :cond_6

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    if-eq p1, v0, :cond_6

    .line 649
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->maybeRenotifyVideoSizeChanged()V

    .line 650
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->maybeRenotifyRenderedFirstFrame()V

    goto :goto_3

    .line 646
    :cond_6
    :goto_2
    nop

    .line 652
    :goto_3
    return-void
.end method

.method private shouldUseDummySurface(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;)Z
    .locals 2
    .param p1, "codecInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    .line 1212
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunneling:Z

    if-nez v0, :cond_1

    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->name:Ljava/lang/String;

    .line 1214
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->codecNeedsSetOutputSurfaceWorkaround(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->secure:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->context:Landroid/content/Context;

    .line 1215
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/DummySurface;->isSecureSupported(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1212
    :goto_0
    return v0
.end method


# virtual methods
.method protected canKeepCodec(Landroid/media/MediaCodec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 2
    .param p1, "codec"    # Landroid/media/MediaCodec;
    .param p2, "codecInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    .param p3, "oldFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p4, "newFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 698
    const/4 v0, 0x1

    invoke-virtual {p2, p3, p4, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->isSeamlessAdaptationSupported(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->codecMaxValues:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;->width:I

    if-gt v0, v1, :cond_1

    iget v0, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->codecMaxValues:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;->height:I

    if-gt v0, v1, :cond_1

    .line 702
    invoke-static {p2, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getMaxInputSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->codecMaxValues:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;->inputSize:I

    if-gt v0, v1, :cond_1

    .line 703
    invoke-virtual {p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationDataEquals(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 704
    const/4 v0, 0x3

    goto :goto_0

    .line 705
    :cond_0
    const/4 v0, 0x2

    .line 703
    :goto_0
    return v0

    .line 707
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method protected codecNeedsSetOutputSurfaceWorkaround(Ljava/lang/String;)Z
    .locals 8
    .param p1, "name"    # Ljava/lang/String;

    .line 1613
    const-string v0, "OMX.google"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1615
    return v1

    .line 1617
    :cond_0
    const-class v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;

    monitor-enter v0

    .line 1618
    :try_start_0
    sget-boolean v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->evaluatedDeviceNeedsSetOutputSurfaceWorkaround:Z

    if-nez v2, :cond_6

    .line 1619
    const-string v2, "dangal"

    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 1623
    sput-boolean v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->deviceNeedsSetOutputSurfaceWorkaround:Z

    goto/16 :goto_5

    .line 1624
    :cond_1
    sget v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v4, 0x1b

    if-gt v2, v4, :cond_2

    const-string v2, "HWEML"

    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1627
    sput-boolean v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->deviceNeedsSetOutputSurfaceWorkaround:Z

    goto/16 :goto_5

    .line 1628
    :cond_2
    sget v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    if-lt v2, v4, :cond_3

    goto/16 :goto_5

    .line 1647
    :cond_3
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v6, 0x2

    const/4 v7, -0x1

    sparse-switch v5, :sswitch_data_0

    :cond_4
    goto/16 :goto_0

    :sswitch_0
    const-string v4, "HWWAS-H"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x37

    goto/16 :goto_1

    :sswitch_1
    const-string v4, "HWVNS-H"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x36

    goto/16 :goto_1

    :sswitch_2
    const-string v4, "ELUGA_Prim"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x1c

    goto/16 :goto_1

    :sswitch_3
    const-string v5, "ELUGA_Note"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto/16 :goto_1

    :sswitch_4
    const-string v4, "ASUS_X00AD_2"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0xc

    goto/16 :goto_1

    :sswitch_5
    const-string v4, "HWCAM-H"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x35

    goto/16 :goto_1

    :sswitch_6
    const-string v4, "HWBLN-H"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x34

    goto/16 :goto_1

    :sswitch_7
    const-string v4, "BRAVIA_ATV3_4K"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x10

    goto/16 :goto_1

    :sswitch_8
    const-string v4, "Infinix-X572"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x3a

    goto/16 :goto_1

    :sswitch_9
    const-string v4, "PB2-670M"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x57

    goto/16 :goto_1

    :sswitch_a
    const-string v4, "santoni"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x67

    goto/16 :goto_1

    :sswitch_b
    const-string v4, "iball8735_9806"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x39

    goto/16 :goto_1

    :sswitch_c
    const-string v4, "CPH1609"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x14

    goto/16 :goto_1

    :sswitch_d
    const-string/jumbo v4, "woods_f"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x77

    goto/16 :goto_1

    :sswitch_e
    const-string v4, "htc_e56ml_dtul"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x32

    goto/16 :goto_1

    :sswitch_f
    const-string v4, "EverStar_S"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x1e

    goto/16 :goto_1

    :sswitch_10
    const-string v4, "hwALE-H"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x33

    goto/16 :goto_1

    :sswitch_11
    const-string v4, "itel_S41"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x3c

    goto/16 :goto_1

    :sswitch_12
    const-string v4, "LS-5017"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x43

    goto/16 :goto_1

    :sswitch_13
    const-string v4, "panell_d"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x53

    goto/16 :goto_1

    :sswitch_14
    const-string v4, "j2xlteins"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x3d

    goto/16 :goto_1

    :sswitch_15
    const-string v4, "A7000plus"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x8

    goto/16 :goto_1

    :sswitch_16
    const-string v4, "manning"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x45

    goto/16 :goto_1

    :sswitch_17
    const-string v4, "GIONEE_WBL7519"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x30

    goto/16 :goto_1

    :sswitch_18
    const-string v4, "GIONEE_WBL7365"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x2f

    goto/16 :goto_1

    :sswitch_19
    const-string v4, "GIONEE_WBL5708"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x2e

    goto/16 :goto_1

    :sswitch_1a
    const-string v4, "QM16XE_U"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x65

    goto/16 :goto_1

    :sswitch_1b
    const-string v4, "Pixi5-10_4G"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x5d

    goto/16 :goto_1

    :sswitch_1c
    const-string v4, "TB3-850M"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x6f

    goto/16 :goto_1

    :sswitch_1d
    const-string v4, "TB3-850F"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x6e

    goto/16 :goto_1

    :sswitch_1e
    const-string v4, "TB3-730X"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x6d

    goto/16 :goto_1

    :sswitch_1f
    const-string v4, "TB3-730F"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x6c

    goto/16 :goto_1

    :sswitch_20
    const-string v4, "A7020a48"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0xa

    goto/16 :goto_1

    :sswitch_21
    const-string v4, "A7010a48"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x9

    goto/16 :goto_1

    :sswitch_22
    const-string v4, "griffin"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x31

    goto/16 :goto_1

    :sswitch_23
    const-string v4, "marino_f"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x46

    goto/16 :goto_1

    :sswitch_24
    const-string v4, "CPY83_I00"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x15

    goto/16 :goto_1

    :sswitch_25
    const-string v4, "A2016a40"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v4, 0x6

    goto/16 :goto_1

    :sswitch_26
    const-string v4, "le_x6"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x42

    goto/16 :goto_1

    :sswitch_27
    const-string v4, "l5460"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x41

    goto/16 :goto_1

    :sswitch_28
    const-string v4, "i9031"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x38

    goto/16 :goto_1

    :sswitch_29
    const-string v4, "X3_HK"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x79

    goto/16 :goto_1

    :sswitch_2a
    const-string v4, "V23GB"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x72

    goto/16 :goto_1

    :sswitch_2b
    const-string v4, "Q4310"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x63

    goto/16 :goto_1

    :sswitch_2c
    const-string v4, "Q4260"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x61

    goto/16 :goto_1

    :sswitch_2d
    const-string v4, "PRO7S"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x5f

    goto/16 :goto_1

    :sswitch_2e
    const-string v4, "F3311"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x25

    goto/16 :goto_1

    :sswitch_2f
    const-string v4, "F3215"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x24

    goto/16 :goto_1

    :sswitch_30
    const-string v4, "F3213"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x23

    goto/16 :goto_1

    :sswitch_31
    const-string v4, "F3211"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x22

    goto/16 :goto_1

    :sswitch_32
    const-string v4, "F3116"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x21

    goto/16 :goto_1

    :sswitch_33
    const-string v4, "F3113"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x20

    goto/16 :goto_1

    :sswitch_34
    const-string v4, "F3111"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x1f

    goto/16 :goto_1

    :sswitch_35
    const-string v4, "E5643"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x19

    goto/16 :goto_1

    :sswitch_36
    const-string v4, "A1601"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v4, 0x5

    goto/16 :goto_1

    :sswitch_37
    const-string v4, "Aura_Note_2"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0xd

    goto/16 :goto_1

    :sswitch_38
    const-string v4, "MEIZU_M5"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x47

    goto/16 :goto_1

    :sswitch_39
    const-string v4, "p212"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x50

    goto/16 :goto_1

    :sswitch_3a
    const-string v4, "mido"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x49

    goto/16 :goto_1

    :sswitch_3b
    const-string v4, "kate"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x40

    goto/16 :goto_1

    :sswitch_3c
    const-string v4, "fugu"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x27

    goto/16 :goto_1

    :sswitch_3d
    const-string v4, "XE2X"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x7a

    goto/16 :goto_1

    :sswitch_3e
    const-string v4, "Q427"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x62

    goto/16 :goto_1

    :sswitch_3f
    const-string v4, "Q350"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x60

    goto/16 :goto_1

    :sswitch_40
    const-string v4, "P681"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x51

    goto/16 :goto_1

    :sswitch_41
    const-string v4, "1714"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    move v4, v6

    goto/16 :goto_1

    :sswitch_42
    const-string v4, "1713"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    move v4, v3

    goto/16 :goto_1

    :sswitch_43
    const-string v4, "1601"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    move v4, v1

    goto/16 :goto_1

    :sswitch_44
    const-string v4, "flo"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x26

    goto/16 :goto_1

    :sswitch_45
    const-string v4, "deb"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x18

    goto/16 :goto_1

    :sswitch_46
    const-string v4, "cv3"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x17

    goto/16 :goto_1

    :sswitch_47
    const-string v4, "cv1"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x16

    goto/16 :goto_1

    :sswitch_48
    const-string v4, "Z80"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x7d

    goto/16 :goto_1

    :sswitch_49
    const-string v4, "QX1"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x66

    goto/16 :goto_1

    :sswitch_4a
    const-string v4, "PLE"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x5e

    goto/16 :goto_1

    :sswitch_4b
    const-string v4, "P85"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x52

    goto/16 :goto_1

    :sswitch_4c
    const-string v4, "MX6"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x4a

    goto/16 :goto_1

    :sswitch_4d
    const-string v4, "M5c"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x44

    goto/16 :goto_1

    :sswitch_4e
    const-string v4, "JGZ"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x3e

    goto/16 :goto_1

    :sswitch_4f
    const-string v4, "mh"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x48

    goto/16 :goto_1

    :sswitch_50
    const-string v4, "V5"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x73

    goto/16 :goto_1

    :sswitch_51
    const-string v4, "V1"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x71

    goto/16 :goto_1

    :sswitch_52
    const-string v4, "Q5"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x64

    goto/16 :goto_1

    :sswitch_53
    const-string v4, "C1"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x11

    goto/16 :goto_1

    :sswitch_54
    const-string/jumbo v4, "woods_fn"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x78

    goto/16 :goto_1

    :sswitch_55
    const-string v4, "ELUGA_A3_Pro"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x1a

    goto/16 :goto_1

    :sswitch_56
    const-string v4, "Z12_PRO"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x7c

    goto/16 :goto_1

    :sswitch_57
    const-string v4, "BLACK-1X"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0xe

    goto/16 :goto_1

    :sswitch_58
    const-string/jumbo v4, "taido_row"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x6b

    goto/16 :goto_1

    :sswitch_59
    const-string v4, "Pixi4-7_3G"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x5c

    goto/16 :goto_1

    :sswitch_5a
    const-string v4, "GIONEE_GBL7360"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x2a

    goto/16 :goto_1

    :sswitch_5b
    const-string v4, "GiONEE_CBL7513"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x28

    goto/16 :goto_1

    :sswitch_5c
    const-string v4, "OnePlus5T"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x4f

    goto/16 :goto_1

    :sswitch_5d
    const-string/jumbo v4, "whyred"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x76

    goto/16 :goto_1

    :sswitch_5e
    const-string/jumbo v4, "watson"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x75

    goto/16 :goto_1

    :sswitch_5f
    const-string v4, "SVP-DTV15"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x69

    goto/16 :goto_1

    :sswitch_60
    const-string v4, "A7000-a"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v4, 0x7

    goto/16 :goto_1

    :sswitch_61
    const-string v4, "nicklaus_f"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x4c

    goto/16 :goto_1

    :sswitch_62
    const-string/jumbo v4, "tcl_eu"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x70

    goto/16 :goto_1

    :sswitch_63
    const-string v4, "ELUGA_Ray_X"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x1d

    goto/16 :goto_1

    :sswitch_64
    const-string v4, "s905x018"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x6a

    goto/16 :goto_1

    :sswitch_65
    const-string v4, "A10-70L"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v4, 0x4

    goto/16 :goto_1

    :sswitch_66
    const-string v4, "A10-70F"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v4, 0x3

    goto/16 :goto_1

    :sswitch_67
    const-string v4, "namath"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x4b

    goto/16 :goto_1

    :sswitch_68
    const-string v4, "Slate_Pro"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x68

    goto/16 :goto_1

    :sswitch_69
    const-string v4, "iris60"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x3b

    goto/16 :goto_1

    :sswitch_6a
    const-string v4, "BRAVIA_ATV2"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0xf

    goto/16 :goto_1

    :sswitch_6b
    const-string v4, "GiONEE_GBL7319"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x29

    goto/16 :goto_1

    :sswitch_6c
    const-string v4, "panell_dt"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x56

    goto/16 :goto_1

    :sswitch_6d
    const-string v4, "panell_ds"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x55

    goto/16 :goto_1

    :sswitch_6e
    const-string v4, "panell_dl"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x54

    goto/16 :goto_1

    :sswitch_6f
    const-string/jumbo v4, "vernee_M5"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x74

    goto/16 :goto_1

    :sswitch_70
    const-string v4, "Phantom6"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x5b

    goto/16 :goto_1

    :sswitch_71
    const-string v4, "ComioS1"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x12

    goto/16 :goto_1

    :sswitch_72
    const-string v4, "XT1663"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x7b

    goto/16 :goto_1

    :sswitch_73
    const-string v4, "AquaPowerM"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0xb

    goto/16 :goto_1

    :sswitch_74
    const-string v4, "PGN611"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x5a

    goto/16 :goto_1

    :sswitch_75
    const-string v4, "PGN610"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x59

    goto :goto_1

    :sswitch_76
    const-string v4, "PGN528"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x58

    goto :goto_1

    :sswitch_77
    const-string v4, "NX573J"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x4e

    goto :goto_1

    :sswitch_78
    const-string v4, "NX541J"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x4d

    goto :goto_1

    :sswitch_79
    const-string v4, "CP8676_I02"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x13

    goto :goto_1

    :sswitch_7a
    const-string v4, "K50a40"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x3f

    goto :goto_1

    :sswitch_7b
    const-string v4, "GIONEE_SWW1631"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x2d

    goto :goto_1

    :sswitch_7c
    const-string v4, "GIONEE_SWW1627"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x2c

    goto :goto_1

    :sswitch_7d
    const-string v4, "GIONEE_SWW1609"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v4, 0x2b

    goto :goto_1

    :goto_0
    move v4, v7

    :goto_1
    packed-switch v4, :pswitch_data_0

    goto :goto_2

    .line 1774
    :pswitch_0
    sput-boolean v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->deviceNeedsSetOutputSurfaceWorkaround:Z

    .line 1775
    nop

    .line 1780
    :goto_2
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MODEL:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_1

    :cond_5
    goto :goto_3

    :sswitch_7e
    const-string v1, "AFTN"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    move v1, v3

    goto :goto_4

    :sswitch_7f
    const-string v4, "AFTA"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_4

    :sswitch_80
    const-string v1, "JSN-L21"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    move v1, v6

    goto :goto_4

    :goto_3
    move v1, v7

    :goto_4
    packed-switch v1, :pswitch_data_1

    goto :goto_5

    .line 1784
    :pswitch_1
    sput-boolean v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->deviceNeedsSetOutputSurfaceWorkaround:Z

    .line 1785
    nop

    .line 1791
    :goto_5
    sput-boolean v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->evaluatedDeviceNeedsSetOutputSurfaceWorkaround:Z

    .line 1793
    :cond_6
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1794
    sget-boolean v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->deviceNeedsSetOutputSurfaceWorkaround:Z

    return v0

    .line 1793
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7fd6c3bd -> :sswitch_7d
        -0x7fd6c381 -> :sswitch_7c
        -0x7fd6c368 -> :sswitch_7b
        -0x7d026749 -> :sswitch_7a
        -0x78929d6a -> :sswitch_79
        -0x75f50a1e -> :sswitch_78
        -0x75f4fe9d -> :sswitch_77
        -0x736f875c -> :sswitch_76
        -0x736f83c2 -> :sswitch_75
        -0x736f83c1 -> :sswitch_74
        -0x7327ce1c -> :sswitch_73
        -0x651ebb62 -> :sswitch_72
        -0x6423293b -> :sswitch_71
        -0x604f5117 -> :sswitch_70
        -0x5ca40cc4 -> :sswitch_6f
        -0x58520ec1 -> :sswitch_6e
        -0x58520eba -> :sswitch_6d
        -0x58520eb9 -> :sswitch_6c
        -0x4eaed329 -> :sswitch_6b
        -0x4892fb4f -> :sswitch_6a
        -0x465b3df3 -> :sswitch_69
        -0x43e6c939 -> :sswitch_68
        -0x3ec0fcc5 -> :sswitch_67
        -0x3b33cca0 -> :sswitch_66
        -0x3b33cc9a -> :sswitch_65
        -0x398ae3f6 -> :sswitch_64
        -0x391f0fb4 -> :sswitch_63
        -0x346837ae -> :sswitch_62
        -0x323788e3 -> :sswitch_61
        -0x30f57652 -> :sswitch_60
        -0x2f88a116 -> :sswitch_5f
        -0x2f61ed98 -> :sswitch_5e
        -0x2efd0837 -> :sswitch_5d
        -0x2e9e9441 -> :sswitch_5c
        -0x2247b8b1 -> :sswitch_5b
        -0x1f0fa2b7 -> :sswitch_5a
        -0x19af3b41 -> :sswitch_59
        -0x114fad3e -> :sswitch_58
        -0x10dae90b -> :sswitch_57
        -0x1084b7b7 -> :sswitch_56
        -0xa5988e9 -> :sswitch_55
        -0x35f9fbf -> :sswitch_54
        0x84e -> :sswitch_53
        0xa04 -> :sswitch_52
        0xa9b -> :sswitch_51
        0xa9f -> :sswitch_50
        0xd9b -> :sswitch_4f
        0x11ebd -> :sswitch_4e
        0x127db -> :sswitch_4d
        0x12beb -> :sswitch_4c
        0x1334d -> :sswitch_4b
        0x135c9 -> :sswitch_4a
        0x13aea -> :sswitch_49
        0x158d2 -> :sswitch_48
        0x1821e -> :sswitch_47
        0x18220 -> :sswitch_46
        0x18401 -> :sswitch_45
        0x18c69 -> :sswitch_44
        0x1716e6 -> :sswitch_43
        0x171ac8 -> :sswitch_42
        0x171ac9 -> :sswitch_41
        0x252f5f -> :sswitch_40
        0x25981d -> :sswitch_3f
        0x259b88 -> :sswitch_3e
        0x290a13 -> :sswitch_3d
        0x3021fd -> :sswitch_3c
        0x321e47 -> :sswitch_3b
        0x332327 -> :sswitch_3a
        0x33ab63 -> :sswitch_39
        0x27691fb -> :sswitch_38
        0x349f581 -> :sswitch_37
        0x3ab0ea7 -> :sswitch_36
        0x3e53ea5 -> :sswitch_35
        0x3f25a44 -> :sswitch_34
        0x3f25a46 -> :sswitch_33
        0x3f25a49 -> :sswitch_32
        0x3f25e05 -> :sswitch_31
        0x3f25e07 -> :sswitch_30
        0x3f25e09 -> :sswitch_2f
        0x3f261c6 -> :sswitch_2e
        0x48dce49 -> :sswitch_2d
        0x48dd589 -> :sswitch_2c
        0x48dd8af -> :sswitch_2b
        0x4d36832 -> :sswitch_2a
        0x4f0b0e7 -> :sswitch_29
        0x5e2479e -> :sswitch_28
        0x60acc05 -> :sswitch_27
        0x6214744 -> :sswitch_26
        0x9d91379 -> :sswitch_25
        0xadc0551 -> :sswitch_24
        0xea056b3 -> :sswitch_23
        0x1121dbc3 -> :sswitch_22
        0x1255818c -> :sswitch_21
        0x1263990d -> :sswitch_20
        0x12d90f3a -> :sswitch_1f
        0x12d90f4c -> :sswitch_1e
        0x12d98b1b -> :sswitch_1d
        0x12d98b22 -> :sswitch_1c
        0x1844c711 -> :sswitch_1b
        0x1e3e8044 -> :sswitch_1a
        0x2f5336ed -> :sswitch_19
        0x2f54115e -> :sswitch_18
        0x2f541849 -> :sswitch_17
        0x31cf010e -> :sswitch_16
        0x36ad82f4 -> :sswitch_15
        0x391a0b61 -> :sswitch_14
        0x3f3728cd -> :sswitch_13
        0x448ec687 -> :sswitch_12
        0x46260f63 -> :sswitch_11
        0x4c505106 -> :sswitch_10
        0x4de67084 -> :sswitch_f
        0x506ac5a9 -> :sswitch_e
        0x5abad9cd -> :sswitch_d
        0x64d2e6e9 -> :sswitch_c
        0x65e4085b -> :sswitch_b
        0x6f373556 -> :sswitch_a
        0x719f1dcb -> :sswitch_9
        0x75d9a0f0 -> :sswitch_8
        0x7796d144 -> :sswitch_7
        0x78fc0e50 -> :sswitch_6
        0x790521fb -> :sswitch_5
        0x7933207f -> :sswitch_4
        0x7a05a409 -> :sswitch_3
        0x7a0696bd -> :sswitch_2
        0x7a16dfe7 -> :sswitch_1
        0x7a1f0e95 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :sswitch_data_1
    .sparse-switch
        -0x236fe21d -> :sswitch_80
        0x1e9d52 -> :sswitch_7f
        0x1e9d5f -> :sswitch_7e
    .end sparse-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method protected configureCodec(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Landroid/media/MediaCodec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Landroid/media/MediaCrypto;F)V
    .locals 7
    .param p1, "codecInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    .param p2, "codec"    # Landroid/media/MediaCodec;
    .param p3, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p4, "crypto"    # Landroid/media/MediaCrypto;
    .param p5, "codecOperatingRate"    # F

    .line 672
    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->codecMimeType:Ljava/lang/String;

    .line 673
    .local v2, "codecMimeType":Ljava/lang/String;
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getStreamFormats()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    invoke-virtual {p0, p1, p3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getCodecMaxValues(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->codecMaxValues:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;

    .line 674
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->codecMaxValues:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;

    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->deviceNeedsNoPostProcessWorkaround:Z

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunnelingAudioSessionId:I

    .line 675
    move-object v0, p0

    move-object v1, p3

    move v4, p5

    .end local p3    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local p5    # "codecOperatingRate":F
    .local v1, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .local v4, "codecOperatingRate":F
    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getMediaFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;FZI)Landroid/media/MediaFormat;

    move-result-object p3

    .line 682
    .local p3, "mediaFormat":Landroid/media/MediaFormat;
    iget-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->surface:Landroid/view/Surface;

    if-nez p5, :cond_1

    .line 683
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->shouldUseDummySurface(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;)Z

    move-result p5

    invoke-static {p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 684
    iget-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    if-nez p5, :cond_0

    .line 685
    iget-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->context:Landroid/content/Context;

    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->secure:Z

    invoke-static {p5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/DummySurface;->newInstanceV17(Landroid/content/Context;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/DummySurface;

    move-result-object p5

    iput-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    .line 687
    :cond_0
    iget-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    iput-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->surface:Landroid/view/Surface;

    .line 689
    :cond_1
    iget-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->surface:Landroid/view/Surface;

    const/4 v0, 0x0

    invoke-virtual {p2, p3, p5, p4, v0}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 690
    sget p5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v0, 0x17

    if-lt p5, v0, :cond_2

    iget-boolean p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunneling:Z

    if-eqz p5, :cond_2

    .line 691
    new-instance p5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;

    invoke-direct {p5, p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;Landroid/media/MediaCodec;)V

    iput-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunnelingOnFrameRenderedListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;

    .line 693
    :cond_2
    return-void
.end method

.method protected createDecoderException(Ljava/lang/Throwable;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer$DecoderException;
    .locals 2
    .param p1, "cause"    # Ljava/lang/Throwable;
    .param p2, "codecInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    .line 1442
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$VideoDecoderException;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->surface:Landroid/view/Surface;

    invoke-direct {v0, p1, p2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$VideoDecoderException;-><init>(Ljava/lang/Throwable;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Landroid/view/Surface;)V

    return-object v0
.end method

.method protected dropOutputBuffer(Landroid/media/MediaCodec;IJ)V
    .locals 1
    .param p1, "codec"    # Landroid/media/MediaCodec;
    .param p2, "index"    # I
    .param p3, "presentationTimeUs"    # J

    .line 1109
    const-string v0, "dropVideoBuffer"

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->beginSection(Ljava/lang/String;)V

    .line 1110
    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 1111
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->endSection()V

    .line 1112
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->updateDroppedBufferCounters(I)V

    .line 1113
    return-void
.end method

.method protected flushOrReleaseCodec()Z
    .locals 2

    .line 724
    const/4 v0, 0x0

    :try_start_0
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->flushOrReleaseCodec()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 726
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->buffersInCodecCount:I

    .line 724
    return v1

    .line 726
    :catchall_0
    move-exception v1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->buffersInCodecCount:I

    .line 727
    throw v1
.end method

.method protected getCodecMaxValues(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;
    .locals 11
    .param p1, "codecInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    .param p2, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p3, "streamFormats"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1391
    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    .line 1392
    .local v0, "maxWidth":I
    iget v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    .line 1393
    .local v1, "maxHeight":I
    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getMaxInputSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v2

    .line 1394
    .local v2, "maxInputSize":I
    array-length v3, p3

    const/4 v4, -0x1

    const/4 v5, 0x1

    if-ne v3, v5, :cond_1

    .line 1397
    if-eq v2, v4, :cond_0

    .line 1398
    iget-object v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    iget v5, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget v6, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    .line 1399
    invoke-static {p1, v3, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getCodecMaxInputSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Ljava/lang/String;II)I

    move-result v3

    .line 1400
    .local v3, "codecMaxInputSize":I
    if-eq v3, v4, :cond_0

    .line 1404
    int-to-float v4, v2

    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 1407
    .local v4, "scaledMaxInputSize":I
    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1410
    .end local v3    # "codecMaxInputSize":I
    .end local v4    # "scaledMaxInputSize":I
    :cond_0
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;

    invoke-direct {v3, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;-><init>(III)V

    return-object v3

    .line 1412
    :cond_1
    const/4 v3, 0x0

    .line 1413
    .local v3, "haveUnknownDimensions":Z
    array-length v6, p3

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    if-ge v8, v6, :cond_5

    aget-object v9, p3, v8

    .line 1414
    .local v9, "streamFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    invoke-virtual {p1, p2, v9, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->isSeamlessAdaptationSupported(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Z)Z

    move-result v10

    if-eqz v10, :cond_4

    .line 1416
    iget v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    if-eq v10, v4, :cond_3

    iget v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    if-ne v10, v4, :cond_2

    goto :goto_1

    :cond_2
    move v10, v7

    goto :goto_2

    :cond_3
    :goto_1
    move v10, v5

    :goto_2
    or-int/2addr v3, v10

    .line 1418
    iget v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    invoke-static {v0, v10}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1419
    iget v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    invoke-static {v1, v10}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1420
    invoke-static {p1, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getMaxInputSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v10

    invoke-static {v2, v10}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 1413
    .end local v9    # "streamFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 1423
    :cond_5
    if-eqz v3, :cond_6

    .line 1424
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Resolutions unknown. Codec max resolution: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string/jumbo v5, "x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "MediaCodecVideoRenderer"

    invoke-static {v6, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1425
    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getCodecMaxSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Landroid/graphics/Point;

    move-result-object v4

    .line 1426
    .local v4, "codecMaxSize":Landroid/graphics/Point;
    if-eqz v4, :cond_6

    .line 1427
    iget v7, v4, Landroid/graphics/Point;->x:I

    invoke-static {v0, v7}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1428
    iget v7, v4, Landroid/graphics/Point;->y:I

    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1429
    iget-object v7, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 1432
    invoke-static {p1, v7, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getCodecMaxInputSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Ljava/lang/String;II)I

    move-result v7

    .line 1430
    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 1433
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Codec max resolution adjusted to: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1436
    .end local v4    # "codecMaxSize":Landroid/graphics/Point;
    :cond_6
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;

    invoke-direct {v4, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;-><init>(III)V

    return-object v4
.end method

.method protected getCodecNeedsEosPropagation()Z
    .locals 2

    .line 662
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunneling:Z

    if-eqz v0, :cond_0

    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected getCodecOperatingRateV23(FLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)F
    .locals 6
    .param p1, "operatingRate"    # F
    .param p2, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p3, "streamFormats"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 735
    const/high16 v0, -0x40800000    # -1.0f

    .line 736
    .local v0, "maxFrameRate":F
    array-length v1, p3

    const/4 v2, 0x0

    :goto_0
    const/high16 v3, -0x40800000    # -1.0f

    if-ge v2, v1, :cond_1

    aget-object v4, p3, v2

    .line 737
    .local v4, "streamFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    .line 738
    .local v5, "streamFrameRate":F
    cmpl-float v3, v5, v3

    if-eqz v3, :cond_0

    .line 739
    invoke-static {v0, v5}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 736
    .end local v4    # "streamFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v5    # "streamFrameRate":F
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 742
    :cond_1
    cmpl-float v1, v0, v3

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    mul-float v3, v0, p1

    :goto_1
    return v3
.end method

.method protected getDecoderInfos(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Z)Ljava/util/List;
    .locals 1
    .param p1, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .param p2, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p3, "requiresSecureDecoder"    # Z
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

    .line 437
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunneling:Z

    invoke-static {p1, p2, p3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getDecoderInfos(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ZZ)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method protected getMediaFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;FZI)Landroid/media/MediaFormat;
    .locals 4
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p2, "codecMimeType"    # Ljava/lang/String;
    .param p3, "codecMaxValues"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;
    .param p4, "codecOperatingRate"    # F
    .param p5, "deviceNeedsNoPostProcessWorkaround"    # Z
    .param p6, "tunnelingAudioSessionId"    # I

    .line 1339
    new-instance v0, Landroid/media/MediaFormat;

    invoke-direct {v0}, Landroid/media/MediaFormat;-><init>()V

    .line 1341
    .local v0, "mediaFormat":Landroid/media/MediaFormat;
    const-string v1, "mime"

    invoke-virtual {v0, v1, p2}, Landroid/media/MediaFormat;->setString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1342
    const-string/jumbo v1, "width"

    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 1343
    const-string v1, "height"

    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 1344
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaFormatUtil;->setCsdBuffers(Landroid/media/MediaFormat;Ljava/util/List;)V

    .line 1346
    const-string v1, "frame-rate"

    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaFormatUtil;->maybeSetFloat(Landroid/media/MediaFormat;Ljava/lang/String;F)V

    .line 1347
    const-string v1, "rotation-degrees"

    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaFormatUtil;->maybeSetInteger(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    .line 1348
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaFormatUtil;->maybeSetColorInfo(Landroid/media/MediaFormat;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;)V

    .line 1349
    const-string/jumbo v1, "video/dolby-vision"

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1352
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil;->getCodecProfileAndLevel(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Landroid/util/Pair;

    move-result-object v1

    .line 1353
    .local v1, "codecProfileAndLevel":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    if-eqz v1, :cond_0

    .line 1354
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    .line 1355
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 1354
    const-string v3, "profile"

    invoke-static {v0, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaFormatUtil;->maybeSetInteger(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    .line 1359
    .end local v1    # "codecProfileAndLevel":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    :cond_0
    const-string v1, "max-width"

    iget v2, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;->width:I

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 1360
    const-string v1, "max-height"

    iget v2, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;->height:I

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 1361
    const-string v1, "max-input-size"

    iget v2, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$CodecMaxValues;->inputSize:I

    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaFormatUtil;->maybeSetInteger(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    .line 1364
    sget v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v2, 0x17

    const/4 v3, 0x0

    if-lt v1, v2, :cond_1

    .line 1365
    const-string v1, "priority"

    invoke-virtual {v0, v1, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 1366
    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v1, p4, v1

    if-eqz v1, :cond_1

    .line 1367
    const-string v1, "operating-rate"

    invoke-virtual {v0, v1, p4}, Landroid/media/MediaFormat;->setFloat(Ljava/lang/String;F)V

    .line 1370
    :cond_1
    if-eqz p5, :cond_2

    .line 1371
    const-string v1, "no-post-process"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 1372
    const-string v1, "auto-frc"

    invoke-virtual {v0, v1, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 1374
    :cond_2
    if-eqz p6, :cond_3

    .line 1375
    invoke-static {v0, p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->configureTunnelingV21(Landroid/media/MediaFormat;I)V

    .line 1377
    :cond_3
    return-object v0
.end method

.method protected getOutputStreamOffsetUs()J
    .locals 2

    .line 993
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->outputStreamOffsetUs:J

    return-wide v0
.end method

.method protected getSurface()Landroid/view/Surface;
    .locals 1

    .line 1798
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->surface:Landroid/view/Surface;

    return-object v0
.end method

.method protected handleInputBufferSupplementalData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    .locals 8
    .param p1, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 810
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->codecHandlesHdr10PlusOutOfBandMetadata:Z

    if-nez v0, :cond_0

    .line 811
    return-void

    .line 813
    :cond_0
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->supplementalData:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 814
    .local v0, "data":Ljava/nio/ByteBuffer;
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    const/4 v2, 0x7

    if-lt v1, v2, :cond_1

    .line 816
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 817
    .local v1, "ituTT35CountryCode":B
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    .line 818
    .local v2, "ituTT35TerminalProviderCode":I
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v3

    .line 819
    .local v3, "ituTT35TerminalProviderOrientedCode":I
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    .line 820
    .local v4, "applicationIdentifier":B
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    .line 821
    .local v5, "applicationVersion":B
    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 822
    const/16 v7, -0x4b

    if-ne v1, v7, :cond_1

    const/16 v7, 0x3c

    if-ne v2, v7, :cond_1

    const/4 v7, 0x1

    if-ne v3, v7, :cond_1

    const/4 v7, 0x4

    if-ne v4, v7, :cond_1

    if-nez v5, :cond_1

    .line 829
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v7

    new-array v7, v7, [B

    .line 830
    .local v7, "hdr10PlusInfo":[B
    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 831
    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 833
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getCodec()Landroid/media/MediaCodec;

    move-result-object v6

    invoke-static {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->setHdr10PlusInfoV29(Landroid/media/MediaCodec;[B)V

    .line 836
    .end local v1    # "ituTT35CountryCode":B
    .end local v2    # "ituTT35TerminalProviderCode":I
    .end local v3    # "ituTT35TerminalProviderOrientedCode":I
    .end local v4    # "applicationIdentifier":B
    .end local v5    # "applicationVersion":B
    .end local v7    # "hdr10PlusInfo":[B
    :cond_1
    return-void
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

    .line 592
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 593
    move-object v0, p2

    check-cast v0, Landroid/view/Surface;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->setSurface(Landroid/view/Surface;)V

    goto :goto_0

    .line 594
    :cond_0
    const/4 v0, 0x4

    if-ne p1, v0, :cond_2

    .line 595
    move-object v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->scalingMode:I

    .line 596
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getCodec()Landroid/media/MediaCodec;

    move-result-object v0

    .line 597
    .local v0, "codec":Landroid/media/MediaCodec;
    if-eqz v0, :cond_1

    .line 598
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->scalingMode:I

    invoke-virtual {v0, v1}, Landroid/media/MediaCodec;->setVideoScalingMode(I)V

    .line 600
    .end local v0    # "codec":Landroid/media/MediaCodec;
    :cond_1
    goto :goto_0

    :cond_2
    const/4 v0, 0x6

    if-ne p1, v0, :cond_3

    .line 601
    move-object v0, p2

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameMetadataListener;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->frameMetadataListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameMetadataListener;

    goto :goto_0

    .line 603
    :cond_3
    invoke-super {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->handleMessage(ILjava/lang/Object;)V

    .line 605
    :goto_0
    return-void
.end method

.method public isReady()Z
    .locals 9

    .line 525
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->isReady()Z

    move-result v0

    const/4 v1, 0x1

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->renderedFirstFrame:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->surface:Landroid/view/Surface;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    if-eq v0, v4, :cond_1

    .line 526
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getCodec()Landroid/media/MediaCodec;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunneling:Z

    if-eqz v0, :cond_2

    .line 528
    :cond_1
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->joiningDeadlineMs:J

    .line 529
    return v1

    .line 530
    :cond_2
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->joiningDeadlineMs:J

    cmp-long v0, v4, v2

    const/4 v4, 0x0

    if-nez v0, :cond_3

    .line 532
    return v4

    .line 533
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-wide v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->joiningDeadlineMs:J

    cmp-long v0, v5, v7

    if-gez v0, :cond_4

    .line 535
    return v1

    .line 538
    :cond_4
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->joiningDeadlineMs:J

    .line 539
    return v4
.end method

.method protected maybeDropBuffersToKeyframe(Landroid/media/MediaCodec;IJJZ)Z
    .locals 5
    .param p1, "codec"    # Landroid/media/MediaCodec;
    .param p2, "index"    # I
    .param p3, "presentationTimeUs"    # J
    .param p5, "positionUs"    # J
    .param p7, "treatDroppedBuffersAsSkipped"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1136
    invoke-virtual {p0, p5, p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->skipSource(J)I

    move-result v0

    .line 1137
    .local v0, "droppedSourceBufferCount":I
    if-nez v0, :cond_0

    .line 1138
    const/4 v1, 0x0

    return v1

    .line 1140
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->droppedToKeyframeCount:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->droppedToKeyframeCount:I

    .line 1143
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->buffersInCodecCount:I

    add-int/2addr v1, v0

    .line 1144
    .local v1, "totalDroppedBufferCount":I
    if-eqz p7, :cond_1

    .line 1145
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->skippedOutputBufferCount:I

    add-int/2addr v4, v1

    iput v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->skippedOutputBufferCount:I

    goto :goto_0

    .line 1147
    :cond_1
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->updateDroppedBufferCounters(I)V

    .line 1149
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->flushOrReinitializeCodec()Z

    .line 1150
    return v3
.end method

.method maybeNotifyRenderedFirstFrame()V
    .locals 2

    .line 1239
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->renderedFirstFrame:Z

    if-nez v0, :cond_0

    .line 1240
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->renderedFirstFrame:Z

    .line 1241
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->surface:Landroid/view/Surface;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->renderedFirstFrame(Landroid/view/Surface;)V

    .line 1243
    :cond_0
    return-void
.end method

.method protected onCodecInitialized(Ljava/lang/String;JJ)V
    .locals 6
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "initializedTimestampMs"    # J
    .param p4, "initializationDurationMs"    # J

    .line 748
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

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

    .line 749
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->codecNeedsSetOutputSurfaceWorkaround(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->codecNeedsSetOutputSurfaceWorkaround:Z

    .line 750
    nop

    .line 751
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getCodecInfo()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->isHdr10PlusOutOfBandMetadataSupported()Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->codecHandlesHdr10PlusOutOfBandMetadata:Z

    .line 752
    return-void
.end method

.method protected onDisabled()V
    .locals 3

    .line 560
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->lastInputTimeUs:J

    .line 561
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->outputStreamOffsetUs:J

    .line 562
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetCount:I

    .line 563
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentMediaFormat:Landroid/media/MediaFormat;

    .line 564
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->clearReportedVideoSize()V

    .line 565
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->clearRenderedFirstFrame()V

    .line 566
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->frameReleaseTimeHelper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->disable()V

    .line 567
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunnelingOnFrameRenderedListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;

    .line 569
    :try_start_0
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onDisabled()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 571
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->disabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 572
    nop

    .line 573
    return-void

    .line 571
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->disabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 572
    throw v0
.end method

.method protected onEnabled(Z)V
    .locals 3
    .param p1, "joining"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 477
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onEnabled(Z)V

    .line 478
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunnelingAudioSessionId:I

    .line 479
    .local v0, "oldTunnelingAudioSessionId":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getConfiguration()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    move-result-object v1

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;->tunnelingAudioSessionId:I

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunnelingAudioSessionId:I

    .line 480
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunnelingAudioSessionId:I

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunneling:Z

    .line 481
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunnelingAudioSessionId:I

    if-eq v1, v0, :cond_1

    .line 482
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->releaseCodec()V

    .line 484
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->enabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 485
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->frameReleaseTimeHelper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->enable()V

    .line 486
    return-void
.end method

.method protected onInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;)V
    .locals 2
    .param p1, "formatHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 756
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;)V

    .line 757
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 758
    .local v0, "newFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener$EventDispatcher;->inputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 759
    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingPixelWidthHeightRatio:F

    .line 760
    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingRotationDegrees:I

    .line 761
    return-void
.end method

.method protected onOutputFormatChanged(Landroid/media/MediaCodec;Landroid/media/MediaFormat;)V
    .locals 6
    .param p1, "codec"    # Landroid/media/MediaCodec;
    .param p2, "outputMediaFormat"    # Landroid/media/MediaFormat;

    .line 786
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentMediaFormat:Landroid/media/MediaFormat;

    .line 787
    nop

    .line 788
    const-string v0, "crop-right"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "crop-top"

    const-string v3, "crop-bottom"

    const-string v4, "crop-left"

    const/4 v5, 0x1

    if-eqz v1, :cond_0

    .line 789
    invoke-virtual {p2, v4}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 790
    invoke-virtual {p2, v3}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 791
    invoke-virtual {p2, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v5

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 793
    .local v1, "hasCrop":Z
    :goto_0
    if-eqz v1, :cond_1

    .line 796
    nop

    .line 794
    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    .line 795
    invoke-virtual {p2, v4}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v4

    sub-int/2addr v0, v4

    add-int/2addr v0, v5

    goto :goto_1

    .line 797
    :cond_1
    const-string/jumbo v0, "width"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    :goto_1
    nop

    .line 799
    .local v0, "width":I
    if-eqz v1, :cond_2

    .line 802
    nop

    .line 800
    invoke-virtual {p2, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v3

    .line 801
    invoke-virtual {p2, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    sub-int/2addr v3, v2

    add-int/2addr v3, v5

    goto :goto_2

    .line 803
    :cond_2
    const-string v2, "height"

    invoke-virtual {p2, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v3

    :goto_2
    nop

    .line 804
    .local v3, "height":I
    invoke-direct {p0, p1, v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->processOutputFormat(Landroid/media/MediaCodec;II)V

    .line 805
    return-void
.end method

.method protected onPositionReset(JZ)V
    .locals 6
    .param p1, "positionUs"    # J
    .param p3, "joining"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 507
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onPositionReset(JZ)V

    .line 508
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->clearRenderedFirstFrame()V

    .line 509
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->initialPositionUs:J

    .line 510
    const/4 v2, 0x0

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->consecutiveDroppedFrameCount:I

    .line 511
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->lastInputTimeUs:J

    .line 512
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetCount:I

    if-eqz v3, :cond_0

    .line 513
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetsUs:[J

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetCount:I

    add-int/lit8 v4, v4, -0x1

    aget-wide v4, v3, v4

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->outputStreamOffsetUs:J

    .line 514
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetCount:I

    .line 516
    :cond_0
    if-eqz p3, :cond_1

    .line 517
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->setJoiningDeadlineMs()V

    goto :goto_0

    .line 519
    :cond_1
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->joiningDeadlineMs:J

    .line 521
    :goto_0
    return-void
.end method

.method protected onProcessedOutputBuffer(J)V
    .locals 5
    .param p1, "presentationTimeUs"    # J

    .line 1021
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunneling:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 1022
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->buffersInCodecCount:I

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->buffersInCodecCount:I

    .line 1024
    :cond_0
    :goto_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetCount:I

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamSwitchTimesUs:[J

    const/4 v2, 0x0

    aget-wide v3, v0, v2

    cmp-long v0, p1, v3

    if-ltz v0, :cond_1

    .line 1026
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetsUs:[J

    aget-wide v3, v0, v2

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->outputStreamOffsetUs:J

    .line 1027
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetCount:I

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetCount:I

    .line 1028
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetsUs:[J

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetsUs:[J

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetCount:I

    invoke-static {v0, v1, v3, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1034
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamSwitchTimesUs:[J

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamSwitchTimesUs:[J

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetCount:I

    invoke-static {v0, v1, v3, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1040
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->clearRenderedFirstFrame()V

    goto :goto_0

    .line 1042
    :cond_1
    return-void
.end method

.method protected onProcessedTunneledBuffer(J)V
    .locals 4
    .param p1, "presentationTimeUs"    # J

    .line 998
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->updateOutputFormatForTime(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    .line 999
    .local v0, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    if-eqz v0, :cond_0

    .line 1000
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getCodec()Landroid/media/MediaCodec;

    move-result-object v1

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    invoke-direct {p0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->processOutputFormat(Landroid/media/MediaCodec;II)V

    .line 1002
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->maybeNotifyVideoSizeChanged()V

    .line 1003
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->renderedOutputBufferCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->renderedOutputBufferCount:I

    .line 1004
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->maybeNotifyRenderedFirstFrame()V

    .line 1005
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->onProcessedOutputBuffer(J)V

    .line 1006
    return-void
.end method

.method protected onQueueInputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    .locals 4
    .param p1, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 773
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunneling:Z

    if-nez v0, :cond_0

    .line 774
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->buffersInCodecCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->buffersInCodecCount:I

    .line 776
    :cond_0
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->timeUs:J

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->lastInputTimeUs:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->lastInputTimeUs:J

    .line 777
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunneling:Z

    if-eqz v0, :cond_1

    .line 780
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->timeUs:J

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->onProcessedTunneledBuffer(J)V

    .line 782
    :cond_1
    return-void
.end method

.method protected onReset()V
    .locals 4

    .line 578
    const/4 v0, 0x0

    :try_start_0
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onReset()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 580
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    if-eqz v1, :cond_1

    .line 581
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->surface:Landroid/view/Surface;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    if-ne v1, v2, :cond_0

    .line 582
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->surface:Landroid/view/Surface;

    .line 584
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    invoke-virtual {v1}, Landroid/view/Surface;->release()V

    .line 585
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    .line 588
    :cond_1
    return-void

    .line 580
    :catchall_0
    move-exception v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    if-eqz v2, :cond_3

    .line 581
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->surface:Landroid/view/Surface;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    if-ne v2, v3, :cond_2

    .line 582
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->surface:Landroid/view/Surface;

    .line 584
    :cond_2
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    invoke-virtual {v2}, Landroid/view/Surface;->release()V

    .line 585
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    .line 587
    :cond_3
    throw v1
.end method

.method protected onStarted()V
    .locals 4

    .line 545
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onStarted()V

    .line 546
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->droppedFrames:I

    .line 547
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->droppedFrameAccumulationStartTimeMs:J

    .line 548
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->lastRenderTimeUs:J

    .line 549
    return-void
.end method

.method protected onStopped()V
    .locals 2

    .line 553
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->joiningDeadlineMs:J

    .line 554
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->maybeNotifyDroppedFrames()V

    .line 555
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onStopped()V

    .line 556
    return-void
.end method

.method protected onStreamChanged([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;J)V
    .locals 4
    .param p1, "formats"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p2, "offsetUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 490
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->outputStreamOffsetUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 491
    iput-wide p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->outputStreamOffsetUs:J

    goto :goto_1

    .line 493
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetCount:I

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetsUs:[J

    array-length v1, v1

    if-ne v0, v1, :cond_1

    .line 494
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Too many stream changes, so dropping offset: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetsUs:[J

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetCount:I

    add-int/lit8 v2, v2, -0x1

    aget-wide v2, v1, v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaCodecVideoRenderer"

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 497
    :cond_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetCount:I

    .line 499
    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetsUs:[J

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetCount:I

    add-int/lit8 v1, v1, -0x1

    aput-wide p2, v0, v1

    .line 500
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamSwitchTimesUs:[J

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->pendingOutputStreamOffsetCount:I

    add-int/lit8 v1, v1, -0x1

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->lastInputTimeUs:J

    aput-wide v2, v0, v1

    .line 502
    :goto_1
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onStreamChanged([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;J)V

    .line 503
    return-void
.end method

.method protected processOutputBuffer(JJLandroid/media/MediaCodec;Ljava/nio/ByteBuffer;IIJZZLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z
    .locals 38
    .param p1, "positionUs"    # J
    .param p3, "elapsedRealtimeUs"    # J
    .param p5, "codec"    # Landroid/media/MediaCodec;
    .param p6, "buffer"    # Ljava/nio/ByteBuffer;
    .param p7, "bufferIndex"    # I
    .param p8, "bufferFlags"    # I
    .param p9, "bufferPresentationTimeUs"    # J
    .param p11, "isDecodeOnlyBuffer"    # Z
    .param p12, "isLastBuffer"    # Z
    .param p13, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 851
    move-object/from16 v1, p0

    move-wide/from16 v8, p1

    move-object/from16 v10, p5

    move/from16 v11, p7

    move-wide/from16 v12, p9

    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->initialPositionUs:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    .line 852
    iput-wide v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->initialPositionUs:J

    .line 855
    :cond_0
    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->outputStreamOffsetUs:J

    sub-long v2, v12, v2

    .line 857
    .local v2, "presentationTimeUs":J
    const/4 v0, 0x1

    if-eqz p11, :cond_1

    if-nez p12, :cond_1

    .line 858
    invoke-virtual {v1, v10, v11, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->skipOutputBuffer(Landroid/media/MediaCodec;IJ)V

    .line 859
    return v0

    .line 862
    :cond_1
    sub-long v14, v12, v8

    .line 863
    .local v14, "earlyUs":J
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->surface:Landroid/view/Surface;

    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dummySurface:Landroid/view/Surface;

    const/16 v16, 0x0

    if-ne v6, v7, :cond_3

    .line 865
    invoke-static {v14, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->isBufferLate(J)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 866
    invoke-virtual {v1, v10, v11, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->skipOutputBuffer(Landroid/media/MediaCodec;IJ)V

    .line 867
    return v0

    .line 869
    :cond_2
    return v16

    .line 872
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    const-wide/16 v17, 0x3e8

    mul-long v19, v6, v17

    .line 873
    .local v19, "elapsedRealtimeNowUs":J
    iget-wide v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->lastRenderTimeUs:J

    sub-long v6, v19, v6

    .line 874
    .local v6, "elapsedSinceLastRenderUs":J
    move/from16 v21, v0

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getState()I

    move-result v0

    move-wide/from16 v22, v4

    const/4 v4, 0x2

    if-ne v0, v4, :cond_4

    move/from16 v0, v21

    goto :goto_0

    :cond_4
    move/from16 v0, v16

    :goto_0
    move/from16 v24, v0

    .line 876
    .local v24, "isStarted":Z
    iget-wide v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->joiningDeadlineMs:J

    cmp-long v0, v4, v22

    if-nez v0, :cond_6

    iget-wide v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->outputStreamOffsetUs:J

    cmp-long v0, v8, v4

    if-ltz v0, :cond_6

    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->renderedFirstFrame:Z

    if-eqz v0, :cond_5

    if-eqz v24, :cond_6

    .line 880
    invoke-virtual {v1, v14, v15, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->shouldForceRenderOutputBuffer(JJ)Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_5
    move/from16 v0, v21

    goto :goto_1

    :cond_6
    move/from16 v0, v16

    :goto_1
    move/from16 v25, v0

    .line 881
    .local v25, "forceRenderOutputBuffer":Z
    const/16 v0, 0x15

    if-eqz v25, :cond_8

    .line 882
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    .line 883
    .local v4, "releaseTimeNs":J
    move-wide/from16 v16, v6

    .end local v6    # "elapsedSinceLastRenderUs":J
    .local v16, "elapsedSinceLastRenderUs":J
    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentMediaFormat:Landroid/media/MediaFormat;

    move-object/from16 v6, p13

    move-wide/from16 v26, v16

    .end local v16    # "elapsedSinceLastRenderUs":J
    .local v26, "elapsedSinceLastRenderUs":J
    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->notifyFrameMetadataListener(JJLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Landroid/media/MediaFormat;)V

    .line 884
    sget v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    if-lt v1, v0, :cond_7

    .line 885
    move-object/from16 v1, p0

    move-wide v6, v4

    move-wide v4, v2

    move-object v2, v10

    move v3, v11

    .end local v2    # "presentationTimeUs":J
    .local v4, "presentationTimeUs":J
    .local v6, "releaseTimeNs":J
    invoke-virtual/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->renderOutputBufferV21(Landroid/media/MediaCodec;IJJ)V

    move-wide v2, v4

    move-wide v4, v6

    .end local v6    # "releaseTimeNs":J
    .restart local v2    # "presentationTimeUs":J
    .local v4, "releaseTimeNs":J
    goto :goto_2

    .line 887
    :cond_7
    move-object/from16 v1, p0

    invoke-virtual {v1, v10, v11, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->renderOutputBuffer(Landroid/media/MediaCodec;IJ)V

    .line 889
    :goto_2
    return v21

    .line 892
    .end local v4    # "releaseTimeNs":J
    .end local v26    # "elapsedSinceLastRenderUs":J
    .local v6, "elapsedSinceLastRenderUs":J
    :cond_8
    move-wide/from16 v26, v6

    .end local v6    # "elapsedSinceLastRenderUs":J
    .restart local v26    # "elapsedSinceLastRenderUs":J
    if-eqz v24, :cond_13

    iget-wide v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->initialPositionUs:J

    cmp-long v4, v8, v4

    if-nez v4, :cond_9

    goto/16 :goto_7

    .line 898
    :cond_9
    sub-long v28, v19, p3

    .line 899
    .local v28, "elapsedSinceStartOfLoopUs":J
    sub-long v14, v14, v28

    .line 902
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v30

    .line 903
    .local v30, "systemTimeNs":J
    mul-long v4, v14, v17

    add-long v4, v30, v4

    .line 906
    .local v4, "unadjustedFrameReleaseTimeNs":J
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->frameReleaseTimeHelper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;

    invoke-virtual {v6, v12, v13, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->adjustReleaseTime(JJ)J

    move-result-wide v32

    .line 908
    .local v32, "adjustedReleaseTimeNs":J
    sub-long v6, v32, v30

    div-long v6, v6, v17

    .line 910
    .end local v14    # "earlyUs":J
    .local v6, "earlyUs":J
    iget-wide v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->joiningDeadlineMs:J

    cmp-long v14, v14, v22

    if-eqz v14, :cond_a

    move/from16 v14, v21

    goto :goto_3

    :cond_a
    move/from16 v14, v16

    .line 911
    .local v14, "treatDroppedBuffersAsSkipped":Z
    :goto_3
    move-wide/from16 v22, v2

    move-wide/from16 v34, v4

    move-wide v2, v6

    move-wide/from16 v4, p3

    move/from16 v6, p12

    .end local v4    # "unadjustedFrameReleaseTimeNs":J
    .end local v6    # "earlyUs":J
    .local v2, "earlyUs":J
    .local v22, "presentationTimeUs":J
    .local v34, "unadjustedFrameReleaseTimeNs":J
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->shouldDropBuffersToKeyframe(JJZ)Z

    move-result v7

    move-wide/from16 v36, v2

    .end local v2    # "earlyUs":J
    .local v36, "earlyUs":J
    if-eqz v7, :cond_b

    .line 912
    move-object/from16 v1, p0

    move-wide v6, v8

    move-object v2, v10

    move v3, v11

    move v8, v14

    move-wide/from16 v4, v22

    .end local v14    # "treatDroppedBuffersAsSkipped":Z
    .end local v22    # "presentationTimeUs":J
    .local v4, "presentationTimeUs":J
    .local v8, "treatDroppedBuffersAsSkipped":Z
    invoke-virtual/range {v1 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->maybeDropBuffersToKeyframe(Landroid/media/MediaCodec;IJJZ)Z

    move-result v9

    move-wide v7, v4

    .end local v4    # "presentationTimeUs":J
    .end local v8    # "treatDroppedBuffersAsSkipped":Z
    .local v7, "presentationTimeUs":J
    .restart local v14    # "treatDroppedBuffersAsSkipped":Z
    if-eqz v9, :cond_c

    .line 914
    return v16

    .line 911
    .end local v7    # "presentationTimeUs":J
    .restart local v22    # "presentationTimeUs":J
    :cond_b
    move-wide/from16 v7, v22

    .line 915
    .end local v22    # "presentationTimeUs":J
    .restart local v7    # "presentationTimeUs":J
    :cond_c
    move-object/from16 v1, p0

    move-wide/from16 v4, p3

    move/from16 v6, p12

    move-wide/from16 v2, v36

    .end local v36    # "earlyUs":J
    .restart local v2    # "earlyUs":J
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->shouldDropOutputBuffer(JJZ)Z

    move-result v9

    .end local v2    # "earlyUs":J
    .restart local v36    # "earlyUs":J
    if-eqz v9, :cond_e

    .line 916
    if-eqz v14, :cond_d

    .line 917
    invoke-virtual {v1, v10, v11, v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->skipOutputBuffer(Landroid/media/MediaCodec;IJ)V

    goto :goto_4

    .line 919
    :cond_d
    invoke-virtual {v1, v10, v11, v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->dropOutputBuffer(Landroid/media/MediaCodec;IJ)V

    .line 921
    :goto_4
    return v21

    .line 924
    :cond_e
    sget v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    if-lt v2, v0, :cond_10

    .line 926
    const-wide/32 v2, 0xc350

    cmp-long v0, v36, v2

    if-gez v0, :cond_f

    .line 927
    move-wide v2, v7

    .end local v7    # "presentationTimeUs":J
    .local v2, "presentationTimeUs":J
    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentMediaFormat:Landroid/media/MediaFormat;

    move-object/from16 v6, p13

    move-wide/from16 v4, v32

    .end local v32    # "adjustedReleaseTimeNs":J
    .local v4, "adjustedReleaseTimeNs":J
    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->notifyFrameMetadataListener(JJLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Landroid/media/MediaFormat;)V

    .line 929
    move-object/from16 v1, p0

    move-wide v6, v4

    move-wide v4, v2

    move-object v2, v10

    move v3, v11

    .end local v2    # "presentationTimeUs":J
    .local v4, "presentationTimeUs":J
    .local v6, "adjustedReleaseTimeNs":J
    invoke-virtual/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->renderOutputBufferV21(Landroid/media/MediaCodec;IJJ)V

    .line 930
    move-wide v2, v4

    move-wide v4, v6

    .end local v6    # "adjustedReleaseTimeNs":J
    .restart local v2    # "presentationTimeUs":J
    .local v4, "adjustedReleaseTimeNs":J
    return v21

    .line 926
    .end local v2    # "presentationTimeUs":J
    .end local v4    # "adjustedReleaseTimeNs":J
    .restart local v7    # "presentationTimeUs":J
    .restart local v32    # "adjustedReleaseTimeNs":J
    :cond_f
    move-wide v2, v7

    move-wide/from16 v4, v32

    .end local v7    # "presentationTimeUs":J
    .end local v32    # "adjustedReleaseTimeNs":J
    .restart local v2    # "presentationTimeUs":J
    .restart local v4    # "adjustedReleaseTimeNs":J
    goto :goto_6

    .line 934
    .end local v2    # "presentationTimeUs":J
    .end local v4    # "adjustedReleaseTimeNs":J
    .restart local v7    # "presentationTimeUs":J
    .restart local v32    # "adjustedReleaseTimeNs":J
    :cond_10
    move-wide v2, v7

    move-wide/from16 v4, v32

    .end local v7    # "presentationTimeUs":J
    .end local v32    # "adjustedReleaseTimeNs":J
    .restart local v2    # "presentationTimeUs":J
    .restart local v4    # "adjustedReleaseTimeNs":J
    const-wide/16 v6, 0x7530

    cmp-long v0, v36, v6

    if-gez v0, :cond_12

    .line 935
    const-wide/16 v6, 0x2af8

    cmp-long v0, v36, v6

    if-lez v0, :cond_11

    .line 940
    const-wide/16 v6, 0x2710

    sub-long v6, v36, v6

    :try_start_0
    div-long v6, v6, v17

    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 944
    goto :goto_5

    .line 941
    :catch_0
    move-exception v0

    .line 942
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Thread;->interrupt()V

    .line 943
    return v16

    .line 946
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :cond_11
    :goto_5
    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->currentMediaFormat:Landroid/media/MediaFormat;

    move-object/from16 v6, p13

    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->notifyFrameMetadataListener(JJLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Landroid/media/MediaFormat;)V

    .line 948
    invoke-virtual {v1, v10, v11, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->renderOutputBuffer(Landroid/media/MediaCodec;IJ)V

    .line 949
    return v21

    .line 954
    :cond_12
    :goto_6
    return v16

    .line 893
    .end local v4    # "adjustedReleaseTimeNs":J
    .end local v28    # "elapsedSinceStartOfLoopUs":J
    .end local v30    # "systemTimeNs":J
    .end local v34    # "unadjustedFrameReleaseTimeNs":J
    .end local v36    # "earlyUs":J
    .local v14, "earlyUs":J
    :cond_13
    :goto_7
    return v16
.end method

.method protected releaseCodec()V
    .locals 2

    .line 714
    const/4 v0, 0x0

    :try_start_0
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->releaseCodec()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 716
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->buffersInCodecCount:I

    .line 717
    nop

    .line 718
    return-void

    .line 716
    :catchall_0
    move-exception v1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->buffersInCodecCount:I

    .line 717
    throw v1
.end method

.method protected renderOutputBuffer(Landroid/media/MediaCodec;IJ)V
    .locals 5
    .param p1, "codec"    # Landroid/media/MediaCodec;
    .param p2, "index"    # I
    .param p3, "presentationTimeUs"    # J

    .line 1179
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->maybeNotifyVideoSizeChanged()V

    .line 1180
    const-string v0, "releaseOutputBuffer"

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->beginSection(Ljava/lang/String;)V

    .line 1181
    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 1182
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->endSection()V

    .line 1183
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->lastRenderTimeUs:J

    .line 1184
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->renderedOutputBufferCount:I

    add-int/2addr v2, v0

    iput v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->renderedOutputBufferCount:I

    .line 1185
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->consecutiveDroppedFrameCount:I

    .line 1186
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->maybeNotifyRenderedFirstFrame()V

    .line 1187
    return-void
.end method

.method protected renderOutputBufferV21(Landroid/media/MediaCodec;IJJ)V
    .locals 4
    .param p1, "codec"    # Landroid/media/MediaCodec;
    .param p2, "index"    # I
    .param p3, "presentationTimeUs"    # J
    .param p5, "releaseTimeNs"    # J

    .line 1201
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->maybeNotifyVideoSizeChanged()V

    .line 1202
    const-string v0, "releaseOutputBuffer"

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->beginSection(Ljava/lang/String;)V

    .line 1203
    invoke-virtual {p1, p2, p5, p6}, Landroid/media/MediaCodec;->releaseOutputBuffer(IJ)V

    .line 1204
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->endSection()V

    .line 1205
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->lastRenderTimeUs:J

    .line 1206
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->renderedOutputBufferCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->renderedOutputBufferCount:I

    .line 1207
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->consecutiveDroppedFrameCount:I

    .line 1208
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->maybeNotifyRenderedFirstFrame()V

    .line 1209
    return-void
.end method

.method protected shouldDropBuffersToKeyframe(JJZ)Z
    .locals 1
    .param p1, "earlyUs"    # J
    .param p3, "elapsedRealtimeUs"    # J
    .param p5, "isLastBuffer"    # Z

    .line 1070
    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->isBufferVeryLate(J)Z

    move-result v0

    if-eqz v0, :cond_0

    if-nez p5, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected shouldDropOutputBuffer(JJZ)Z
    .locals 1
    .param p1, "earlyUs"    # J
    .param p3, "elapsedRealtimeUs"    # J
    .param p5, "isLastBuffer"    # Z

    .line 1055
    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->isBufferLate(J)Z

    move-result v0

    if-eqz v0, :cond_0

    if-nez p5, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected shouldForceRenderOutputBuffer(JJ)Z
    .locals 2
    .param p1, "earlyUs"    # J
    .param p3, "elapsedSinceLastRenderUs"    # J

    .line 1084
    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->isBufferLate(J)Z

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

.method protected shouldInitCodec(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;)Z
    .locals 1
    .param p1, "codecInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    .line 656
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->surface:Landroid/view/Surface;

    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->shouldUseDummySurface(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method protected skipOutputBuffer(Landroid/media/MediaCodec;IJ)V
    .locals 2
    .param p1, "codec"    # Landroid/media/MediaCodec;
    .param p2, "index"    # I
    .param p3, "presentationTimeUs"    # J

    .line 1095
    const-string/jumbo v0, "skipVideoBuffer"

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->beginSection(Ljava/lang/String;)V

    .line 1096
    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 1097
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->endSection()V

    .line 1098
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->skippedOutputBufferCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->skippedOutputBufferCount:I

    .line 1099
    return-void
.end method

.method protected supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 12
    .param p1, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .param p3, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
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

    .line 371
    .local p2, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    iget-object v0, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 372
    .local v0, "mimeType":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->isVideo(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 373
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result v1

    return v1

    .line 375
    :cond_0
    iget-object v1, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 377
    .local v1, "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    const/4 v3, 0x1

    if-eqz v1, :cond_1

    move v4, v3

    goto :goto_0

    :cond_1
    move v4, v2

    .line 378
    .local v4, "requiresSecureDecryption":Z
    :goto_0
    nop

    .line 379
    invoke-static {p1, p3, v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getDecoderInfos(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ZZ)Ljava/util/List;

    move-result-object v5

    .line 384
    .local v5, "decoderInfos":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;>;"
    if-eqz v4, :cond_2

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 386
    nop

    .line 387
    invoke-static {p1, p3, v2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getDecoderInfos(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ZZ)Ljava/util/List;

    move-result-object v5

    .line 393
    :cond_2
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 394
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result v2

    return v2

    .line 396
    :cond_3
    if-eqz v1, :cond_5

    const-class v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;

    iget-object v7, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    .line 398
    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    iget-object v6, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    if-nez v6, :cond_4

    .line 400
    invoke-static {p2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->supportsFormatDrm(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_1

    :cond_4
    move v6, v2

    goto :goto_2

    :cond_5
    :goto_1
    move v6, v3

    .line 401
    .local v6, "supportsFormatDrm":Z
    :goto_2
    if-nez v6, :cond_6

    .line 402
    const/4 v2, 0x2

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result v2

    return v2

    .line 405
    :cond_6
    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    .line 406
    .local v7, "decoderInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    invoke-virtual {v7, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->isFormatSupported(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v8

    .line 409
    .local v8, "isFormatSupported":Z
    invoke-virtual {v7, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->isSeamlessAdaptationSupported(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 410
    const/16 v9, 0x10

    goto :goto_3

    .line 411
    :cond_7
    const/16 v9, 0x8

    :goto_3
    nop

    .line 412
    .local v9, "adaptiveSupport":I
    const/4 v10, 0x0

    .line 413
    .local v10, "tunnelingSupport":I
    if-eqz v8, :cond_8

    .line 414
    nop

    .line 415
    invoke-static {p1, p3, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->getDecoderInfos(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ZZ)Ljava/util/List;

    move-result-object v3

    .line 420
    .local v3, "tunnelingDecoderInfos":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;>;"
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_8

    .line 421
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    .line 422
    .local v2, "tunnelingDecoderInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    invoke-virtual {v2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->isFormatSupported(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v11

    if-eqz v11, :cond_8

    .line 423
    invoke-virtual {v2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->isSeamlessAdaptationSupported(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v11

    if-eqz v11, :cond_8

    .line 424
    const/16 v10, 0x20

    .line 429
    .end local v2    # "tunnelingDecoderInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    .end local v3    # "tunnelingDecoderInfos":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;>;"
    :cond_8
    if-eqz v8, :cond_9

    const/4 v2, 0x4

    goto :goto_4

    :cond_9
    const/4 v2, 0x3

    .line 430
    .local v2, "formatSupport":I
    :goto_4
    invoke-static {v2, v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(III)I

    move-result v3

    return v3
.end method

.method protected updateDroppedBufferCounters(I)V
    .locals 3
    .param p1, "droppedBufferCount"    # I

    .line 1160
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->droppedBufferCount:I

    add-int/2addr v1, p1

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->droppedBufferCount:I

    .line 1161
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->droppedFrames:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->droppedFrames:I

    .line 1162
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->consecutiveDroppedFrameCount:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->consecutiveDroppedFrameCount:I

    .line 1163
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->consecutiveDroppedFrameCount:I

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->maxConsecutiveDroppedBufferCount:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->maxConsecutiveDroppedBufferCount:I

    .line 1165
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->maxDroppedFramesToNotify:I

    if-lez v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->droppedFrames:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->maxDroppedFramesToNotify:I

    if-lt v0, v1, :cond_0

    .line 1166
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->maybeNotifyDroppedFrames()V

    .line 1168
    :cond_0
    return-void
.end method
