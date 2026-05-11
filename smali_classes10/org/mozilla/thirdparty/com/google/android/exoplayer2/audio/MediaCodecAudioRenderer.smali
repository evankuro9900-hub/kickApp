.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;
.source "MediaCodecAudioRenderer.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer$AudioSinkListener;
    }
.end annotation


# static fields
.field private static final MAX_PENDING_STREAM_CHANGE_COUNT:I = 0xa

.field private static final TAG:Ljava/lang/String; = "MediaCodecAudioRenderer"

.field private static final VIVO_BITS_PER_SAMPLE_KEY:Ljava/lang/String; = "v-bits-per-sample"


# instance fields
.field private allowFirstBufferPositionDiscontinuity:Z

.field private allowPositionDiscontinuity:Z

.field private final audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

.field private codecMaxInputSize:I

.field private codecNeedsDiscardChannelsWorkaround:Z

.field private codecNeedsEosBufferTimestampWorkaround:Z

.field private final context:Landroid/content/Context;

.field private currentPositionUs:J

.field private final eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

.field private inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private lastInputTimeUs:J

.field private passthroughEnabled:Z

.field private passthroughMediaFormat:Landroid/media/MediaFormat;

.field private pendingStreamChangeCount:I

.field private final pendingStreamChangeTimesUs:[J


# direct methods
.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    .line 111
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Z)V

    .line 116
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .param p3, "eventHandler"    # Landroid/os/Handler;
    .param p4, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    .line 161
    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    move-object v6, p4

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "mediaCodecSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .end local p3    # "eventHandler":Landroid/os/Handler;
    .end local p4    # "eventListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .local v1, "context":Landroid/content/Context;
    .local v2, "mediaCodecSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .local v5, "eventHandler":Landroid/os/Handler;
    .local v6, "eventListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;)V

    .line 168
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Z)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .param p4, "playClearSamplesWithoutKeys"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;Z)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 139
    .local p3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "mediaCodecSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .end local p3    # "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .end local p4    # "playClearSamplesWithoutKeys":Z
    .local v1, "context":Landroid/content/Context;
    .local v2, "mediaCodecSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .local v3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .local v4, "playClearSamplesWithoutKeys":Z
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;)V

    .line 146
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;)V
    .locals 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .param p4, "playClearSamplesWithoutKeys"    # Z
    .param p5, "eventHandler"    # Landroid/os/Handler;
    .param p6, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;Z",
            "Landroid/os/Handler;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 196
    .local p3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    const/4 v7, 0x0

    move-object v0, v7

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;

    const/4 v0, 0x0

    new-array v8, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "mediaCodecSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .end local p3    # "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .end local p4    # "playClearSamplesWithoutKeys":Z
    .end local p5    # "eventHandler":Landroid/os/Handler;
    .end local p6    # "eventListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .local v1, "context":Landroid/content/Context;
    .local v2, "mediaCodecSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .local v3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .local v4, "playClearSamplesWithoutKeys":Z
    .local v5, "eventHandler":Landroid/os/Handler;
    .local v6, "eventListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;)V

    .line 204
    return-void
.end method

.method public varargs constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;)V
    .locals 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .param p4, "playClearSamplesWithoutKeys"    # Z
    .param p5, "eventHandler"    # Landroid/os/Handler;
    .param p6, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .param p7, "audioCapabilities"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;
    .param p8, "audioProcessors"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;Z",
            "Landroid/os/Handler;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;",
            "[",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 238
    .local p3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    new-instance v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    invoke-direct {v7, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;)V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    move-object/from16 v6, p6

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;)V

    .line 246
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;)V
    .locals 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .param p4, "playClearSamplesWithoutKeys"    # Z
    .param p5, "eventHandler"    # Landroid/os/Handler;
    .param p6, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .param p7, "audioSink"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;Z",
            "Landroid/os/Handler;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 276
    .local p3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v6, p5

    move-object v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;)V

    .line 285
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .param p4, "playClearSamplesWithoutKeys"    # Z
    .param p5, "enableDecoderFallback"    # Z
    .param p6, "eventHandler"    # Landroid/os/Handler;
    .param p7, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .param p8, "audioSink"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;ZZ",
            "Landroid/os/Handler;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 348
    .local p3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    const/4 v1, 0x1

    const v6, 0x472c4400    # 44100.0f

    move-object v0, p0

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    .end local p2    # "mediaCodecSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .end local p3    # "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .end local p4    # "playClearSamplesWithoutKeys":Z
    .end local p5    # "enableDecoderFallback":Z
    .local v2, "mediaCodecSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .local v3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .local v4, "playClearSamplesWithoutKeys":Z
    .local v5, "enableDecoderFallback":Z
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;-><init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZF)V

    .line 355
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->context:Landroid/content/Context;

    .line 356
    iput-object p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    .line 357
    const-wide p2, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->lastInputTimeUs:J

    .line 358
    const/16 p2, 0xa

    new-array p2, p2, [J

    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->pendingStreamChangeTimesUs:[J

    .line 359
    new-instance p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    invoke-direct {p2, p6, p7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;-><init>(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;)V

    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    .line 360
    new-instance p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer$AudioSinkListener;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer$AudioSinkListener;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer$1;)V

    invoke-interface {p8, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;)V

    .line 361
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;ZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;)V
    .locals 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .param p3, "enableDecoderFallback"    # Z
    .param p4, "eventHandler"    # Landroid/os/Handler;
    .param p5, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .param p6, "audioSink"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    .line 306
    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object v8, p6

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "mediaCodecSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .end local p3    # "enableDecoderFallback":Z
    .end local p4    # "eventHandler":Landroid/os/Handler;
    .end local p5    # "eventListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .end local p6    # "audioSink":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;
    .local v1, "context":Landroid/content/Context;
    .local v2, "mediaCodecSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .local v5, "enableDecoderFallback":Z
    .local v6, "eventHandler":Landroid/os/Handler;
    .local v7, "eventListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .local v8, "audioSink":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;
    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;)V

    .line 315
    return-void
.end method

.method static synthetic access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;

    .line 72
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    return-object v0
.end method

.method static synthetic access$202(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;Z)Z
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;
    .param p1, "x1"    # Z

    .line 72
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->allowPositionDiscontinuity:Z

    return p1
.end method

.method private static codecNeedsDiscardChannelsWorkaround(Ljava/lang/String;)Z
    .locals 2
    .param p0, "codecName"    # Ljava/lang/String;

    .line 980
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_1

    const-string v0, "OMX.SEC.aac.dec"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MANUFACTURER:Ljava/lang/String;

    .line 981
    const-string v1, "samsung"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    .line 982
    const-string/jumbo v1, "zeroflte"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    const-string v1, "herolte"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    .line 983
    const-string v1, "heroqlte"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 980
    :goto_0
    return v0
.end method

.method private static codecNeedsEosBufferTimestampWorkaround(Ljava/lang/String;)Z
    .locals 2
    .param p0, "codecName"    # Ljava/lang/String;

    .line 993
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_1

    .line 994
    const-string v0, "OMX.SEC.mp3.dec"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MANUFACTURER:Ljava/lang/String;

    .line 995
    const-string v1, "samsung"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    .line 996
    const-string v1, "baffin"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    .line 997
    const-string v1, "grand"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    .line 998
    const-string v1, "fortuna"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    .line 999
    const-string v1, "gprimelte"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    .line 1000
    const-string v1, "j2y18lte"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    .line 1001
    const-string v1, "ms01"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 993
    :goto_0
    return v0
.end method

.method private static deviceDoesntSupportOperatingRate()Z
    .locals 2

    .line 968
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x17

    if-ne v0, v1, :cond_1

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MODEL:Ljava/lang/String;

    .line 969
    const-string v1, "ZTE B2017G"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "AXON 7 mini"

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 968
    :goto_0
    return v0
.end method

.method private getCodecMaxInputSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 2
    .param p1, "codecInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    .param p2, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 901
    const-string v0, "OMX.google.raw.decoder"

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 906
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_1

    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x17

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->context:Landroid/content/Context;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->isTv(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 907
    :cond_0
    const/4 v0, -0x1

    return v0

    .line 910
    :cond_1
    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    return v0
.end method

.method private static getPcmEncoding(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 2
    .param p0, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1008
    const-string v0, "audio/raw"

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1009
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    goto :goto_0

    .line 1010
    :cond_0
    const/4 v0, 0x2

    .line 1008
    :goto_0
    return v0
.end method

.method private updateCurrentPosition()V
    .locals 4

    .line 951
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->isEnded()Z

    move-result v1

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->getCurrentPositionUs(Z)J

    move-result-wide v0

    .line 952
    .local v0, "newCurrentPositionUs":J
    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v2, v0, v2

    if-eqz v2, :cond_1

    .line 953
    nop

    .line 954
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->allowPositionDiscontinuity:Z

    if-eqz v2, :cond_0

    .line 955
    move-wide v2, v0

    goto :goto_0

    .line 956
    :cond_0
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->currentPositionUs:J

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    :goto_0
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->currentPositionUs:J

    .line 957
    const/4 v2, 0x0

    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->allowPositionDiscontinuity:Z

    .line 959
    :cond_1
    return-void
.end method


# virtual methods
.method protected allowPassthrough(ILjava/lang/String;)Z
    .locals 1
    .param p1, "channelCount"    # I
    .param p2, "mimeType"    # Ljava/lang/String;

    .line 454
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->getPassthroughEncoding(ILjava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected canKeepCodec(Landroid/media/MediaCodec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 3
    .param p1, "codec"    # Landroid/media/MediaCodec;
    .param p2, "codecInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    .param p3, "oldFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p4, "newFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 489
    invoke-direct {p0, p2, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->getCodecMaxInputSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->codecMaxInputSize:I

    const/4 v2, 0x0

    if-gt v0, v1, :cond_3

    iget v0, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    if-nez v0, :cond_3

    iget v0, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    if-nez v0, :cond_3

    iget v0, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    if-nez v0, :cond_3

    iget v0, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    if-eqz v0, :cond_0

    goto :goto_0

    .line 495
    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p2, p3, p4, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->isSeamlessAdaptationSupported(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 497
    const/4 v0, 0x3

    return v0

    .line 498
    :cond_1
    invoke-virtual {p0, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->canKeepCodecWithFlush(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 499
    return v0

    .line 501
    :cond_2
    return v2

    .line 494
    :cond_3
    :goto_0
    return v2
.end method

.method protected canKeepCodecWithFlush(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z
    .locals 2
    .param p1, "oldFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p2, "newFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 519
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    iget-object v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    iget v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    if-ne v0, v1, :cond_0

    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    iget v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    if-ne v0, v1, :cond_0

    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    iget v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    if-ne v0, v1, :cond_0

    .line 523
    invoke-virtual {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationDataEquals(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 524
    const-string v1, "audio/opus"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 519
    :goto_0
    return v0
.end method

.method protected configureCodec(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Landroid/media/MediaCodec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Landroid/media/MediaCrypto;F)V
    .locals 5
    .param p1, "codecInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    .param p2, "codec"    # Landroid/media/MediaCodec;
    .param p3, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p4, "crypto"    # Landroid/media/MediaCrypto;
    .param p5, "codecOperatingRate"    # F

    .line 464
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->getStreamFormats()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    invoke-virtual {p0, p1, p3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->getCodecMaxInputSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->codecMaxInputSize:I

    .line 465
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->name:Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->codecNeedsDiscardChannelsWorkaround(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->codecNeedsDiscardChannelsWorkaround:Z

    .line 466
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->name:Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->codecNeedsEosBufferTimestampWorkaround(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->codecNeedsEosBufferTimestampWorkaround:Z

    .line 467
    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->passthrough:Z

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->passthroughEnabled:Z

    .line 468
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->passthroughEnabled:Z

    if-eqz v0, :cond_0

    const-string v0, "audio/raw"

    goto :goto_0

    :cond_0
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->codecMimeType:Ljava/lang/String;

    .line 469
    .local v0, "codecMimeType":Ljava/lang/String;
    :goto_0
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->codecMaxInputSize:I

    .line 470
    invoke-virtual {p0, p3, v0, v1, p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->getMediaFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/lang/String;IF)Landroid/media/MediaFormat;

    move-result-object v1

    .line 471
    .local v1, "mediaFormat":Landroid/media/MediaFormat;
    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p2, v1, v3, p4, v2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 472
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->passthroughEnabled:Z

    if-eqz v2, :cond_1

    .line 474
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->passthroughMediaFormat:Landroid/media/MediaFormat;

    .line 475
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->passthroughMediaFormat:Landroid/media/MediaFormat;

    const-string v3, "mime"

    iget-object v4, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/media/MediaFormat;->setString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 477
    :cond_1
    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->passthroughMediaFormat:Landroid/media/MediaFormat;

    .line 479
    :goto_1
    return-void
.end method

.method protected getCodecMaxInputSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 6
    .param p1, "codecInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    .param p2, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p3, "streamFormats"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 877
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->getCodecMaxInputSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v0

    .line 878
    .local v0, "maxInputSize":I
    array-length v1, p3

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 881
    return v0

    .line 883
    :cond_0
    array-length v1, p3

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p3, v3

    .line 884
    .local v4, "streamFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    invoke-virtual {p1, p2, v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->isSeamlessAdaptationSupported(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Z)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 886
    invoke-direct {p0, p1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->getCodecMaxInputSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v5

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 883
    .end local v4    # "streamFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 889
    :cond_2
    return v0
.end method

.method protected getCodecOperatingRateV23(FLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)F
    .locals 6
    .param p1, "operatingRate"    # F
    .param p2, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p3, "streamFormats"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 538
    const/4 v0, -0x1

    .line 539
    .local v0, "maxSampleRate":I
    array-length v1, p3

    const/4 v2, 0x0

    :goto_0
    const/4 v3, -0x1

    if-ge v2, v1, :cond_1

    aget-object v4, p3, v2

    .line 540
    .local v4, "streamFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    .line 541
    .local v5, "streamSampleRate":I
    if-eq v5, v3, :cond_0

    .line 542
    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 539
    .end local v4    # "streamFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v5    # "streamSampleRate":I
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 545
    :cond_1
    if-ne v0, v3, :cond_2

    const/high16 v1, -0x40800000    # -1.0f

    goto :goto_1

    :cond_2
    int-to-float v1, v0

    mul-float/2addr v1, p1

    :goto_1
    return v1
.end method

.method protected getDecoderInfos(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Z)Ljava/util/List;
    .locals 5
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

    .line 417
    iget-object v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 418
    .local v0, "mimeType":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 419
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 421
    :cond_0
    iget v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->allowPassthrough(ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 423
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;->getPassthroughDecoderInfo()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    move-result-object v1

    .line 424
    .local v1, "passthroughDecoderInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    if-eqz v1, :cond_1

    .line 425
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 428
    .end local v1    # "passthroughDecoderInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    :cond_1
    nop

    .line 429
    const/4 v1, 0x0

    invoke-interface {p1, v0, p3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;->getDecoderInfos(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v2

    .line 431
    .local v2, "decoderInfos":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;>;"
    invoke-static {v2, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecUtil;->getDecoderInfosSortedByFormatSupport(Ljava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Ljava/util/List;

    move-result-object v2

    .line 432
    const-string v3, "audio/eac3-joc"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 434
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 435
    .local v3, "decoderInfosWithEac3":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;>;"
    nop

    .line 436
    const-string v4, "audio/eac3"

    invoke-interface {p1, v4, p3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;->getDecoderInfos(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v1

    .line 435
    invoke-interface {v3, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 438
    move-object v2, v3

    .line 440
    .end local v3    # "decoderInfosWithEac3":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;>;"
    :cond_2
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public getMediaClock()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MediaClock;
    .locals 0

    .line 530
    return-object p0
.end method

.method protected getMediaFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/lang/String;IF)Landroid/media/MediaFormat;
    .locals 3
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p2, "codecMimeType"    # Ljava/lang/String;
    .param p3, "codecMaxInputSize"    # I
    .param p4, "codecOperatingRate"    # F

    .line 927
    new-instance v0, Landroid/media/MediaFormat;

    invoke-direct {v0}, Landroid/media/MediaFormat;-><init>()V

    .line 929
    .local v0, "mediaFormat":Landroid/media/MediaFormat;
    const-string v1, "mime"

    invoke-virtual {v0, v1, p2}, Landroid/media/MediaFormat;->setString(Ljava/lang/String;Ljava/lang/String;)V

    .line 930
    const-string v1, "channel-count"

    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 931
    const-string v1, "sample-rate"

    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 932
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaFormatUtil;->setCsdBuffers(Landroid/media/MediaFormat;Ljava/util/List;)V

    .line 934
    const-string v1, "max-input-size"

    invoke-static {v0, v1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaFormatUtil;->maybeSetInteger(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    .line 936
    sget v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_0

    .line 937
    const-string v1, "priority"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 938
    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v1, p4, v1

    if-eqz v1, :cond_0

    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->deviceDoesntSupportOperatingRate()Z

    move-result v1

    if-nez v1, :cond_0

    .line 939
    const-string v1, "operating-rate"

    invoke-virtual {v0, v1, p4}, Landroid/media/MediaFormat;->setFloat(Ljava/lang/String;F)V

    .line 942
    :cond_0
    sget v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v2, 0x1c

    if-gt v1, v2, :cond_1

    const-string v1, "audio/ac4"

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 945
    const-string v1, "ac4-is-sync"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 947
    :cond_1
    return-object v0
.end method

.method protected getPassthroughEncoding(ILjava/lang/String;)I
    .locals 4
    .param p1, "channelCount"    # I
    .param p2, "mimeType"    # Ljava/lang/String;

    .line 613
    const-string v0, "audio/eac3-joc"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 615
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    const/4 v2, -0x1

    const/16 v3, 0x12

    invoke-interface {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->supportsOutput(II)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 616
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->getEncoding(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 619
    :cond_0
    const-string p2, "audio/eac3"

    .line 622
    :cond_1
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->getEncoding(Ljava/lang/String;)I

    move-result v0

    .line 623
    .local v0, "encoding":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v1, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->supportsOutput(II)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 624
    return v0

    .line 626
    :cond_2
    const/4 v1, 0x0

    return v1
.end method

.method public getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    .locals 1

    .line 758
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v0

    return-object v0
.end method

.method public getPositionUs()J
    .locals 2

    .line 745
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->getState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 746
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->updateCurrentPosition()V

    .line 748
    :cond_0
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->currentPositionUs:J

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

    .line 848
    packed-switch p1, :pswitch_data_0

    .line 861
    :pswitch_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->handleMessage(ILjava/lang/Object;)V

    goto :goto_0

    .line 857
    :pswitch_1
    move-object v0, p2

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;

    .line 858
    .local v0, "auxEffectInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setAuxEffectInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;)V

    .line 859
    goto :goto_0

    .line 853
    .end local v0    # "auxEffectInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;
    :pswitch_2
    move-object v0, p2

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    .line 854
    .local v0, "audioAttributes":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setAudioAttributes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)V

    .line 855
    goto :goto_0

    .line 850
    .end local v0    # "audioAttributes":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;
    :pswitch_3
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    move-object v1, p2

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setVolume(F)V

    .line 851
    nop

    .line 864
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

    .line 735
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->isEnded()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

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

    .line 740
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->hasPendingData()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->isReady()Z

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

.method protected onAudioSessionId(I)V
    .locals 0
    .param p1, "audioSessionId"    # I

    .line 640
    return-void
.end method

.method protected onAudioTrackPositionDiscontinuity()V
    .locals 0

    .line 647
    return-void
.end method

.method protected onAudioTrackUnderrun(IJJ)V
    .locals 0
    .param p1, "bufferSize"    # I
    .param p2, "bufferSizeMs"    # J
    .param p4, "elapsedSinceLastFeedMs"    # J

    .line 655
    return-void
.end method

.method protected onCodecInitialized(Ljava/lang/String;JJ)V
    .locals 6
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "initializedTimestampMs"    # J
    .param p4, "initializationDurationMs"    # J

    .line 551
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "initializedTimestampMs":J
    .end local p4    # "initializationDurationMs":J
    .local v1, "name":Ljava/lang/String;
    .local v2, "initializedTimestampMs":J
    .local v4, "initializationDurationMs":J
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->decoderInitialized(Ljava/lang/String;JJ)V

    .line 552
    return-void
.end method

.method protected onDisabled()V
    .locals 3

    .line 712
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    :try_start_0
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->lastInputTimeUs:J

    .line 713
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->pendingStreamChangeCount:I

    .line 714
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 717
    :try_start_1
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onDisabled()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 719
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->disabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 720
    nop

    .line 721
    nop

    .line 722
    return-void

    .line 719
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->disabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 720
    throw v0

    .line 716
    :catchall_1
    move-exception v0

    .line 717
    :try_start_2
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onDisabled()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 719
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->disabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 720
    nop

    .line 721
    throw v0

    .line 719
    :catchall_2
    move-exception v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->disabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 720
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

    .line 659
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onEnabled(Z)V

    .line 660
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->enabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 661
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->getConfiguration()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    move-result-object v0

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;->tunnelingAudioSessionId:I

    .line 662
    .local v0, "tunnelingAudioSessionId":I
    nop

    .line 665
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    .line 662
    if-eqz v0, :cond_0

    .line 663
    invoke-interface {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->enableTunnelingV21(I)V

    goto :goto_0

    .line 665
    :cond_0
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->disableTunneling()V

    .line 667
    :goto_0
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

    .line 556
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;)V

    .line 557
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 558
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->inputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 559
    return-void
.end method

.method protected onOutputFormatChanged(Landroid/media/MediaCodec;Landroid/media/MediaFormat;)V
    .locals 11
    .param p1, "codec"    # Landroid/media/MediaCodec;
    .param p2, "outputMediaFormat"    # Landroid/media/MediaFormat;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 566
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->passthroughMediaFormat:Landroid/media/MediaFormat;

    const-string v1, "channel-count"

    if-eqz v0, :cond_0

    .line 567
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->passthroughMediaFormat:Landroid/media/MediaFormat;

    .line 568
    .local v0, "mediaFormat":Landroid/media/MediaFormat;
    nop

    .line 570
    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    .line 571
    const-string v3, "mime"

    invoke-virtual {v0, v3}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 569
    invoke-virtual {p0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->getPassthroughEncoding(ILjava/lang/String;)I

    move-result v2

    move v4, v2

    move-object v2, v0

    .local v2, "encoding":I
    goto :goto_0

    .line 573
    .end local v0    # "mediaFormat":Landroid/media/MediaFormat;
    .end local v2    # "encoding":I
    :cond_0
    move-object v0, p2

    .line 574
    .restart local v0    # "mediaFormat":Landroid/media/MediaFormat;
    const-string/jumbo v2, "v-bits-per-sample"

    invoke-virtual {p2, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 575
    invoke-virtual {p2, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getPcmEncoding(I)I

    move-result v2

    move v4, v2

    move-object v2, v0

    .restart local v2    # "encoding":I
    goto :goto_0

    .line 577
    .end local v2    # "encoding":I
    :cond_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->getPcmEncoding(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v2

    move v4, v2

    move-object v2, v0

    .line 580
    .end local v0    # "mediaFormat":Landroid/media/MediaFormat;
    .local v2, "mediaFormat":Landroid/media/MediaFormat;
    .local v4, "encoding":I
    :goto_0
    invoke-virtual {v2, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v5

    .line 581
    .local v5, "channelCount":I
    const-string v0, "sample-rate"

    invoke-virtual {v2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v6

    .line 583
    .local v6, "sampleRate":I
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->codecNeedsDiscardChannelsWorkaround:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x6

    if-ne v5, v0, :cond_3

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    if-ge v1, v0, :cond_3

    .line 584
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    new-array v0, v0, [I

    .line 585
    .local v0, "channelMap":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    if-ge v1, v3, :cond_2

    .line 586
    aput v1, v0, v1

    .line 585
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    move-object v8, v0

    .end local v1    # "i":I
    goto :goto_2

    .line 589
    .end local v0    # "channelMap":[I
    :cond_3
    const/4 v0, 0x0

    move-object v8, v0

    .line 593
    .local v8, "channelMap":[I
    :goto_2
    :try_start_0
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    const/4 v7, 0x0

    invoke-interface/range {v3 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->configure(IIII[III)V
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$ConfigurationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 604
    nop

    .line 605
    return-void

    .line 601
    :catch_0
    move-exception v0

    .line 603
    .local v0, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$ConfigurationException;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v1

    throw v1
.end method

.method protected onPositionReset(JZ)V
    .locals 2
    .param p1, "positionUs"    # J
    .param p3, "joining"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 687
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onPositionReset(JZ)V

    .line 688
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->flush()V

    .line 689
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->currentPositionUs:J

    .line 690
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->allowFirstBufferPositionDiscontinuity:Z

    .line 691
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->allowPositionDiscontinuity:Z

    .line 692
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->lastInputTimeUs:J

    .line 693
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->pendingStreamChangeCount:I

    .line 694
    return-void
.end method

.method protected onProcessedOutputBuffer(J)V
    .locals 5
    .param p1, "presentationTimeUs"    # J

    .line 778
    nop

    :goto_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->pendingStreamChangeCount:I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->pendingStreamChangeTimesUs:[J

    const/4 v1, 0x0

    aget-wide v2, v0, v1

    cmp-long v0, p1, v2

    if-ltz v0, :cond_0

    .line 779
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->handleDiscontinuity()V

    .line 780
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->pendingStreamChangeCount:I

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->pendingStreamChangeCount:I

    .line 781
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->pendingStreamChangeTimesUs:[J

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->pendingStreamChangeTimesUs:[J

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->pendingStreamChangeCount:I

    invoke-static {v0, v2, v3, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0

    .line 788
    :cond_0
    return-void
.end method

.method protected onQueueInputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    .locals 4
    .param p1, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 763
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->allowFirstBufferPositionDiscontinuity:Z

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isDecodeOnly()Z

    move-result v0

    if-nez v0, :cond_1

    .line 767
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->timeUs:J

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->currentPositionUs:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/32 v2, 0x7a120

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 768
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->timeUs:J

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->currentPositionUs:J

    .line 770
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->allowFirstBufferPositionDiscontinuity:Z

    .line 772
    :cond_1
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->timeUs:J

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->lastInputTimeUs:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->lastInputTimeUs:J

    .line 773
    return-void
.end method

.method protected onReset()V
    .locals 2

    .line 727
    :try_start_0
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onReset()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 729
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->reset()V

    .line 730
    nop

    .line 731
    return-void

    .line 729
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->reset()V

    .line 730
    throw v0
.end method

.method protected onStarted()V
    .locals 1

    .line 698
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onStarted()V

    .line 699
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->play()V

    .line 700
    return-void
.end method

.method protected onStopped()V
    .locals 1

    .line 704
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->updateCurrentPosition()V

    .line 705
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->pause()V

    .line 706
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onStopped()V

    .line 707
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

    .line 671
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecRenderer;->onStreamChanged([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;J)V

    .line 672
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->lastInputTimeUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 673
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->pendingStreamChangeCount:I

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->pendingStreamChangeTimesUs:[J

    array-length v1, v1

    if-ne v0, v1, :cond_0

    .line 674
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Too many stream changes, so dropping change at "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->pendingStreamChangeTimesUs:[J

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->pendingStreamChangeCount:I

    add-int/lit8 v2, v2, -0x1

    aget-wide v2, v1, v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaCodecAudioRenderer"

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 679
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->pendingStreamChangeCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->pendingStreamChangeCount:I

    .line 681
    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->pendingStreamChangeTimesUs:[J

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->pendingStreamChangeCount:I

    add-int/lit8 v1, v1, -0x1

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->lastInputTimeUs:J

    aput-wide v2, v0, v1

    .line 683
    :cond_1
    return-void
.end method

.method protected processOutputBuffer(JJLandroid/media/MediaCodec;Ljava/nio/ByteBuffer;IIJZZLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z
    .locals 5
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

    .line 803
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->codecNeedsEosBufferTimestampWorkaround:Z

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x0

    cmp-long v0, p9, v0

    if-nez v0, :cond_0

    and-int/lit8 v0, p8, 0x4

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->lastInputTimeUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 807
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->lastInputTimeUs:J

    move-wide v1, v0

    .end local p9    # "bufferPresentationTimeUs":J
    .local v0, "bufferPresentationTimeUs":J
    goto :goto_0

    .line 810
    .end local v0    # "bufferPresentationTimeUs":J
    .restart local p9    # "bufferPresentationTimeUs":J
    :cond_0
    move-wide v1, p9

    .end local p9    # "bufferPresentationTimeUs":J
    .local v1, "bufferPresentationTimeUs":J
    :goto_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->passthroughEnabled:Z

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_1

    and-int/lit8 v0, p8, 0x2

    if-eqz v0, :cond_1

    .line 812
    invoke-virtual {p5, p7, v3}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 813
    return v4

    .line 816
    :cond_1
    if-eqz p11, :cond_2

    .line 817
    invoke-virtual {p5, p7, v3}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 818
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->skippedOutputBufferCount:I

    add-int/2addr v3, v4

    iput v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->skippedOutputBufferCount:I

    .line 819
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->handleDiscontinuity()V

    .line 820
    return v4

    .line 824
    :cond_2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p6, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->handleBuffer(Ljava/nio/ByteBuffer;J)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 825
    invoke-virtual {p5, p7, v3}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 826
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->decoderCounters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->renderedOutputBufferCount:I

    add-int/2addr v3, v4

    iput v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;->renderedOutputBufferCount:I
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$InitializationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 827
    return v4

    .line 832
    :cond_3
    nop

    .line 833
    return v3

    .line 829
    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    .line 831
    .local v0, "e":Ljava/lang/Exception;
    :goto_1
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v3

    throw v3
.end method

.method protected renderToEndOfStream()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 839
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->playToEndOfStream()V
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 843
    nop

    .line 844
    return-void

    .line 840
    :catch_0
    move-exception v0

    .line 842
    .local v0, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->inputFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->createRendererException(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    move-result-object v1

    throw v1
.end method

.method public setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V
    .locals 1
    .param p1, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 753
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V

    .line 754
    return-void
.end method

.method protected supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 10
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

    .line 370
    .local p2, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    iget-object v0, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 371
    .local v0, "mimeType":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->isAudio(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 372
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result v1

    return v1

    .line 375
    :cond_0
    sget v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v3, 0x15

    if-lt v1, v3, :cond_1

    const/16 v1, 0x20

    goto :goto_0

    :cond_1
    move v1, v2

    .line 376
    .local v1, "tunnelingSupport":I
    :goto_0
    iget-object v3, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    const/4 v4, 0x1

    if-eqz v3, :cond_3

    const-class v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;

    iget-object v5, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    .line 378
    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    iget-object v3, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    if-nez v3, :cond_2

    iget-object v3, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 380
    invoke-static {p2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->supportsFormatDrm(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    move v3, v2

    goto :goto_2

    :cond_3
    :goto_1
    move v3, v4

    .line 381
    .local v3, "supportsFormatDrm":Z
    :goto_2
    const/16 v5, 0x8

    const/4 v6, 0x4

    if-eqz v3, :cond_4

    iget v7, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    .line 382
    invoke-virtual {p0, v7, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->allowPassthrough(ILjava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 383
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;->getPassthroughDecoderInfo()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    move-result-object v7

    if-eqz v7, :cond_4

    .line 384
    invoke-static {v6, v5, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(III)I

    move-result v2

    return v2

    .line 386
    :cond_4
    const-string v7, "audio/raw"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    iget v8, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    iget v9, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    .line 387
    invoke-interface {v7, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->supportsOutput(II)Z

    move-result v7

    if-eqz v7, :cond_6

    :cond_5
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->audioSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;

    iget v8, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    .line 388
    const/4 v9, 0x2

    invoke-interface {v7, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;->supportsOutput(II)Z

    move-result v7

    if-nez v7, :cond_7

    .line 390
    :cond_6
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result v2

    return v2

    .line 392
    :cond_7
    nop

    .line 393
    invoke-virtual {p0, p1, p3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;->getDecoderInfos(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Z)Ljava/util/List;

    move-result-object v7

    .line 394
    .local v7, "decoderInfos":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;>;"
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_8

    .line 395
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result v2

    return v2

    .line 397
    :cond_8
    if-nez v3, :cond_9

    .line 398
    invoke-static {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result v2

    return v2

    .line 401
    :cond_9
    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;

    .line 402
    .local v2, "decoderInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;
    invoke-virtual {v2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->isFormatSupported(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v4

    .line 405
    .local v4, "isFormatSupported":Z
    if-eqz v4, :cond_a

    invoke-virtual {v2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecInfo;->isSeamlessAdaptationSupported(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v8

    if-eqz v8, :cond_a

    .line 406
    const/16 v5, 0x10

    goto :goto_3

    .line 407
    :cond_a
    nop

    :goto_3
    nop

    .line 409
    .local v5, "adaptiveSupport":I
    if-eqz v4, :cond_b

    goto :goto_4

    :cond_b
    const/4 v6, 0x3

    .line 410
    .local v6, "formatSupport":I
    :goto_4
    invoke-static {v6, v5, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(III)I

    move-result v8

    return v8
.end method
