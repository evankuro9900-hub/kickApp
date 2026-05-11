.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;
.super Ljava/lang/Object;
.source "DefaultRenderersFactory.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory$ExtensionRendererMode;
    }
.end annotation


# static fields
.field public static final DEFAULT_ALLOWED_VIDEO_JOINING_TIME_MS:J = 0x1388L

.field public static final EXTENSION_RENDERER_MODE_OFF:I = 0x0

.field public static final EXTENSION_RENDERER_MODE_ON:I = 0x1

.field public static final EXTENSION_RENDERER_MODE_PREFER:I = 0x2

.field protected static final MAX_DROPPED_VIDEO_FRAME_COUNT_TO_NOTIFY:I = 0x32

.field private static final TAG:Ljava/lang/String; = "DefaultRenderersFactory"


# instance fields
.field private allowedVideoJoiningTimeMs:J

.field private final context:Landroid/content/Context;

.field private drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;"
        }
    .end annotation
.end field

.field private enableDecoderFallback:Z

.field private extensionRendererMode:I

.field private mediaCodecSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

.field private playClearSamplesWithoutKeys:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->context:Landroid/content/Context;

    .line 100
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->extensionRendererMode:I

    .line 101
    const-wide/16 v0, 0x1388

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->allowedVideoJoiningTimeMs:J

    .line 102
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->mediaCodecSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    .line 103
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "extensionRendererMode"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 124
    const-wide/16 v0, 0x1388

    invoke-direct {p0, p1, p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;-><init>(Landroid/content/Context;IJ)V

    .line 125
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IJ)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "extensionRendererMode"    # I
    .param p3, "allowedVideoJoiningTimeMs"    # J
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 151
    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move-wide v4, p3

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "extensionRendererMode":I
    .end local p3    # "allowedVideoJoiningTimeMs":J
    .local v1, "context":Landroid/content/Context;
    .local v3, "extensionRendererMode":I
    .local v4, "allowedVideoJoiningTimeMs":J
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;IJ)V

    .line 152
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 113
    .local p2, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;I)V

    .line 114
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;I)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p3, "extensionRendererMode"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;I)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 138
    .local p2, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    const-wide/16 v4, 0x1388

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .end local p3    # "extensionRendererMode":I
    .local v1, "context":Landroid/content/Context;
    .local v2, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .local v3, "extensionRendererMode":I
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;IJ)V

    .line 139
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;IJ)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p3, "extensionRendererMode"    # I
    .param p4, "allowedVideoJoiningTimeMs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;IJ)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 164
    .local p2, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 165
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->context:Landroid/content/Context;

    .line 166
    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->extensionRendererMode:I

    .line 167
    iput-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->allowedVideoJoiningTimeMs:J

    .line 168
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    .line 169
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->mediaCodecSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    .line 170
    return-void
.end method


# virtual methods
.method protected buildAudioProcessors()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    .locals 1

    .line 577
    const/4 v0, 0x0

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    return-object v0
.end method

.method protected buildAudioRenderers(Landroid/content/Context;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZ[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Ljava/util/ArrayList;)V
    .locals 15
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "extensionRendererMode"    # I
    .param p3, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .param p5, "playClearSamplesWithoutKeys"    # Z
    .param p6, "enableDecoderFallback"    # Z
    .param p7, "audioProcessors"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    .param p8, "eventHandler"    # Landroid/os/Handler;
    .param p9, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;ZZ[",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;",
            "Landroid/os/Handler;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;",
            ">;)V"
        }
    .end annotation

    .line 428
    .local p4, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .local p10, "out":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    move/from16 v1, p2

    move-object/from16 v2, p7

    move-object/from16 v12, p10

    const-string v13, "DefaultRenderersFactory"

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;

    new-instance v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;

    .line 437
    invoke-static/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;->getCapabilities(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;

    move-result-object v0

    invoke-direct {v11, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;)V

    move-object/from16 v4, p1

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v3 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;)V

    .line 428
    invoke-virtual {v12, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 439
    if-nez v1, :cond_0

    .line 440
    return-void

    .line 442
    :cond_0
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 443
    .local v0, "extensionRendererIndex":I
    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    .line 444
    add-int/lit8 v0, v0, -0x1

    move v4, v0

    goto :goto_0

    .line 443
    :cond_1
    move v4, v0

    .line 450
    .end local v0    # "extensionRendererIndex":I
    .local v4, "extensionRendererIndex":I
    :goto_0
    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v7, 0x1

    :try_start_0
    const-string v0, "org.mozilla.thirdparty.com.google.android.exoplayer2.ext.opus.LibopusAudioRenderer"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 451
    .local v0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-array v8, v6, [Ljava/lang/Class;

    const-class v11, Landroid/os/Handler;

    aput-object v11, v8, v5

    const-class v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    aput-object v11, v8, v7

    const-class v11, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    aput-object v11, v8, v3

    .line 452
    invoke-virtual {v0, v8}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v8

    .line 457
    .local v8, "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    filled-new-array {v9, v10, v2}, [Ljava/lang/Object;

    move-result-object v11

    .line 458
    invoke-virtual {v8, v11}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 459
    .local v11, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    add-int/lit8 v14, v4, 0x1

    .end local v4    # "extensionRendererIndex":I
    .local v14, "extensionRendererIndex":I
    :try_start_1
    invoke-virtual {v12, v4, v11}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 460
    const-string v4, "Loaded LibopusAudioRenderer."

    invoke-static {v13, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 466
    .end local v0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v8    # "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v11    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    goto :goto_3

    .line 463
    :catch_0
    move-exception v0

    move v4, v14

    goto :goto_1

    .line 461
    :catch_1
    move-exception v0

    move v4, v14

    goto :goto_2

    .line 463
    .end local v14    # "extensionRendererIndex":I
    .restart local v4    # "extensionRendererIndex":I
    :catch_2
    move-exception v0

    .line 465
    .local v0, "e":Ljava/lang/Exception;
    :goto_1
    new-instance v3, Ljava/lang/RuntimeException;

    const-string v5, "Error instantiating Opus extension"

    invoke-direct {v3, v5, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    .line 461
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_3
    move-exception v0

    .line 466
    :goto_2
    move v14, v4

    .line 471
    .end local v4    # "extensionRendererIndex":I
    .restart local v14    # "extensionRendererIndex":I
    :goto_3
    :try_start_2
    const-string v0, "org.mozilla.thirdparty.com.google.android.exoplayer2.ext.flac.LibflacAudioRenderer"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 472
    .local v0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-array v4, v6, [Ljava/lang/Class;

    const-class v8, Landroid/os/Handler;

    aput-object v8, v4, v5

    const-class v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    aput-object v8, v4, v7

    const-class v8, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    aput-object v8, v4, v3

    .line 473
    invoke-virtual {v0, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    .line 478
    .local v4, "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    filled-new-array {v9, v10, v2}, [Ljava/lang/Object;

    move-result-object v8

    .line 479
    invoke-virtual {v4, v8}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :try_end_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_7
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_6

    .line 480
    .local v8, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    add-int/lit8 v11, v14, 0x1

    .end local v14    # "extensionRendererIndex":I
    .local v11, "extensionRendererIndex":I
    :try_start_3
    invoke-virtual {v12, v14, v8}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 481
    const-string v14, "Loaded LibflacAudioRenderer."

    invoke-static {v13, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/ClassNotFoundException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4

    .line 487
    .end local v0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v4    # "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v8    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    goto :goto_6

    .line 484
    :catch_4
    move-exception v0

    move v14, v11

    goto :goto_4

    .line 482
    :catch_5
    move-exception v0

    move v14, v11

    goto :goto_5

    .line 484
    .end local v11    # "extensionRendererIndex":I
    .restart local v14    # "extensionRendererIndex":I
    :catch_6
    move-exception v0

    .line 486
    .local v0, "e":Ljava/lang/Exception;
    :goto_4
    new-instance v3, Ljava/lang/RuntimeException;

    const-string v4, "Error instantiating FLAC extension"

    invoke-direct {v3, v4, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    .line 482
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_7
    move-exception v0

    .line 487
    :goto_5
    move v11, v14

    .line 492
    .end local v14    # "extensionRendererIndex":I
    .restart local v11    # "extensionRendererIndex":I
    :goto_6
    :try_start_4
    const-string v0, "org.mozilla.thirdparty.com.google.android.exoplayer2.ext.ffmpeg.FfmpegAudioRenderer"

    .line 493
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 494
    .local v0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-array v4, v6, [Ljava/lang/Class;

    const-class v6, Landroid/os/Handler;

    aput-object v6, v4, v5

    const-class v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    aput-object v5, v4, v7

    const-class v5, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    aput-object v5, v4, v3

    .line 495
    invoke-virtual {v0, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 500
    .local v3, "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    filled-new-array {v9, v10, v2}, [Ljava/lang/Object;

    move-result-object v4

    .line 501
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :try_end_4
    .catch Ljava/lang/ClassNotFoundException; {:try_start_4 .. :try_end_4} :catch_b
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_a

    .line 502
    .local v4, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    add-int/lit8 v5, v11, 0x1

    .end local v11    # "extensionRendererIndex":I
    .local v5, "extensionRendererIndex":I
    :try_start_5
    invoke-virtual {v12, v11, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 503
    const-string v6, "Loaded FfmpegAudioRenderer."

    invoke-static {v13, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/ClassNotFoundException; {:try_start_5 .. :try_end_5} :catch_9
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_8

    .line 509
    .end local v0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v3    # "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v4    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    goto :goto_9

    .line 506
    :catch_8
    move-exception v0

    move v11, v5

    goto :goto_7

    .line 504
    :catch_9
    move-exception v0

    move v11, v5

    goto :goto_8

    .line 506
    .end local v5    # "extensionRendererIndex":I
    .restart local v11    # "extensionRendererIndex":I
    :catch_a
    move-exception v0

    .line 508
    .local v0, "e":Ljava/lang/Exception;
    :goto_7
    new-instance v3, Ljava/lang/RuntimeException;

    const-string v4, "Error instantiating FFmpeg extension"

    invoke-direct {v3, v4, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    .line 504
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_b
    move-exception v0

    .line 509
    :goto_8
    move v5, v11

    .line 510
    .end local v11    # "extensionRendererIndex":I
    .restart local v5    # "extensionRendererIndex":I
    :goto_9
    return-void
.end method

.method protected buildCameraMotionRenderers(Landroid/content/Context;ILjava/util/ArrayList;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "extensionRendererMode"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;",
            ">;)V"
        }
    .end annotation

    .line 557
    .local p3, "out":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/spherical/CameraMotionRenderer;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/spherical/CameraMotionRenderer;-><init>()V

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 558
    return-void
.end method

.method protected buildMetadataRenderers(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;Landroid/os/Looper;ILjava/util/ArrayList;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;
    .param p3, "outputLooper"    # Landroid/os/Looper;
    .param p4, "extensionRendererMode"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;",
            "Landroid/os/Looper;",
            "I",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;",
            ">;)V"
        }
    .end annotation

    .line 545
    .local p5, "out":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;

    invoke-direct {v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;Landroid/os/Looper;)V

    invoke-virtual {p5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 546
    return-void
.end method

.method protected buildMiscellaneousRenderers(Landroid/content/Context;Landroid/os/Handler;ILjava/util/ArrayList;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "eventHandler"    # Landroid/os/Handler;
    .param p3, "extensionRendererMode"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/os/Handler;",
            "I",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;",
            ">;)V"
        }
    .end annotation

    .line 571
    .local p4, "out":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    return-void
.end method

.method protected buildTextRenderers(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;Landroid/os/Looper;ILjava/util/ArrayList;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;
    .param p3, "outputLooper"    # Landroid/os/Looper;
    .param p4, "extensionRendererMode"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;",
            "Landroid/os/Looper;",
            "I",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;",
            ">;)V"
        }
    .end annotation

    .line 527
    .local p5, "out":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;

    invoke-direct {v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;Landroid/os/Looper;)V

    invoke-virtual {p5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 528
    return-void
.end method

.method protected buildVideoRenderers(Landroid/content/Context;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;JLjava/util/ArrayList;)V
    .locals 16
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "extensionRendererMode"    # I
    .param p3, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;
    .param p5, "playClearSamplesWithoutKeys"    # Z
    .param p6, "enableDecoderFallback"    # Z
    .param p7, "eventHandler"    # Landroid/os/Handler;
    .param p8, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    .param p9, "allowedVideoJoiningTimeMs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;ZZ",
            "Landroid/os/Handler;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;",
            "J",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;",
            ">;)V"
        }
    .end annotation

    .line 322
    .local p4, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .local p11, "out":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    move/from16 v1, p2

    move-object/from16 v13, p11

    const-string v14, "DefaultRenderersFactory"

    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;

    const/16 v12, 0x32

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    move-object/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move-object/from16 v10, p7

    move-object/from16 v11, p8

    move-wide/from16 v5, p9

    invoke-direct/range {v2 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;I)V

    invoke-virtual {v13, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 334
    if-nez v1, :cond_0

    .line 335
    return-void

    .line 337
    :cond_0
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 338
    .local v0, "extensionRendererIndex":I
    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 339
    add-int/lit8 v0, v0, -0x1

    move v3, v0

    goto :goto_0

    .line 338
    :cond_1
    move v3, v0

    .line 345
    .end local v0    # "extensionRendererIndex":I
    .local v3, "extensionRendererIndex":I
    :goto_0
    const/16 v4, 0x32

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v7, 0x4

    const/4 v8, 0x1

    :try_start_0
    const-string v0, "org.mozilla.thirdparty.com.google.android.exoplayer2.ext.vp9.LibvpxVideoRenderer"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 346
    .local v0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-array v9, v7, [Ljava/lang/Class;

    sget-object v12, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v12, v9, v6

    const-class v12, Landroid/os/Handler;

    aput-object v12, v9, v8

    const-class v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    aput-object v12, v9, v2

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v9, v5

    .line 347
    invoke-virtual {v0, v9}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v9

    .line 353
    .local v9, "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    nop

    .line 356
    invoke-static/range {p9 .. p10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    .line 359
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v12, v10, v11, v15}, [Ljava/lang/Object;

    move-result-object v12

    .line 355
    invoke-virtual {v9, v12}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 360
    .local v12, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    add-int/lit8 v15, v3, 0x1

    .end local v3    # "extensionRendererIndex":I
    .local v15, "extensionRendererIndex":I
    :try_start_1
    invoke-virtual {v13, v3, v12}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 361
    const-string v3, "Loaded LibvpxVideoRenderer."

    invoke-static {v14, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 367
    .end local v0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v9    # "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v12    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    goto :goto_3

    .line 364
    :catch_0
    move-exception v0

    move v3, v15

    goto :goto_1

    .line 362
    :catch_1
    move-exception v0

    move v3, v15

    goto :goto_2

    .line 364
    .end local v15    # "extensionRendererIndex":I
    .restart local v3    # "extensionRendererIndex":I
    :catch_2
    move-exception v0

    .line 366
    .local v0, "e":Ljava/lang/Exception;
    :goto_1
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v4, "Error instantiating VP9 extension"

    invoke-direct {v2, v4, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 362
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_3
    move-exception v0

    .line 367
    :goto_2
    move v15, v3

    .line 372
    .end local v3    # "extensionRendererIndex":I
    .restart local v15    # "extensionRendererIndex":I
    :goto_3
    :try_start_2
    const-string v0, "org.mozilla.thirdparty.com.google.android.exoplayer2.ext.av1.Libgav1VideoRenderer"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 373
    .local v0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-array v3, v7, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v7, v3, v6

    const-class v6, Landroid/os/Handler;

    aput-object v6, v3, v8

    const-class v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    aput-object v6, v3, v2

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v3, v5

    .line 374
    invoke-virtual {v0, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    .line 380
    .local v2, "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    nop

    .line 383
    invoke-static/range {p9 .. p10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 386
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v10, v11, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 382
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :try_end_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_7
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_6

    .line 387
    .local v3, "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    add-int/lit8 v4, v15, 0x1

    .end local v15    # "extensionRendererIndex":I
    .local v4, "extensionRendererIndex":I
    :try_start_3
    invoke-virtual {v13, v15, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 388
    const-string v5, "Loaded Libgav1VideoRenderer."

    invoke-static {v14, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/ClassNotFoundException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4

    .line 394
    .end local v0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v3    # "renderer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    goto :goto_6

    .line 391
    :catch_4
    move-exception v0

    move v15, v4

    goto :goto_4

    .line 389
    :catch_5
    move-exception v0

    move v15, v4

    goto :goto_5

    .line 391
    .end local v4    # "extensionRendererIndex":I
    .restart local v15    # "extensionRendererIndex":I
    :catch_6
    move-exception v0

    .line 393
    .local v0, "e":Ljava/lang/Exception;
    :goto_4
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Error instantiating AV1 extension"

    invoke-direct {v2, v3, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 389
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_7
    move-exception v0

    .line 394
    :goto_5
    move v4, v15

    .line 395
    .end local v15    # "extensionRendererIndex":I
    .restart local v4    # "extensionRendererIndex":I
    :goto_6
    return-void
.end method

.method public createRenderers(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .locals 12
    .param p1, "eventHandler"    # Landroid/os/Handler;
    .param p2, "videoRendererEventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    .param p3, "audioRendererEventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    .param p4, "textRendererOutput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;
    .param p5, "metadataRendererOutput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Handler;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;)[",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;"
        }
    .end annotation

    .line 256
    .local p6, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    if-nez p6, :cond_0

    .line 257
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    move-object v4, v1

    .end local p6    # "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .local v1, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    goto :goto_0

    .line 256
    .end local v1    # "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .restart local p6    # "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    :cond_0
    move-object/from16 v4, p6

    .line 259
    .end local p6    # "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .local v4, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    :goto_0
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 260
    .local v5, "renderersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->context:Landroid/content/Context;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->extensionRendererMode:I

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->mediaCodecSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    move-object v10, v5

    .end local v5    # "renderersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    .local v10, "renderersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->playClearSamplesWithoutKeys:Z

    iget-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->enableDecoderFallback:Z

    move-object v11, v10

    .end local v10    # "renderersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    .local v11, "renderersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    iget-wide v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->allowedVideoJoiningTimeMs:J

    move-object v0, p0

    move-object v7, p1

    move-object v8, p2

    invoke-virtual/range {v0 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->buildVideoRenderers(Landroid/content/Context;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;JLjava/util/ArrayList;)V

    .line 271
    move-object v10, v11

    .end local v11    # "renderersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    .restart local v10    # "renderersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->context:Landroid/content/Context;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->extensionRendererMode:I

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->mediaCodecSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->playClearSamplesWithoutKeys:Z

    iget-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->enableDecoderFallback:Z

    .line 278
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->buildAudioProcessors()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    move-result-object v7

    .line 271
    move-object v8, p1

    move-object v9, p3

    invoke-virtual/range {v0 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->buildAudioRenderers(Landroid/content/Context;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZ[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Ljava/util/ArrayList;)V

    .line 282
    move-object v6, v4

    .end local v4    # "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .local v6, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v3

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->extensionRendererMode:I

    move-object/from16 v2, p4

    move-object v5, v10

    .end local v10    # "renderersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    .restart local v5    # "renderersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->buildTextRenderers(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;Landroid/os/Looper;ILjava/util/ArrayList;)V

    .line 284
    .end local v5    # "renderersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    .restart local v10    # "renderersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v3

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->extensionRendererMode:I

    move-object/from16 v2, p5

    .end local v10    # "renderersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    .restart local v5    # "renderersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->buildMetadataRenderers(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;Landroid/os/Looper;ILjava/util/ArrayList;)V

    .line 286
    .end local v5    # "renderersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    .restart local v10    # "renderersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;>;"
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->context:Landroid/content/Context;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->extensionRendererMode:I

    invoke-virtual {p0, v1, v2, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->buildCameraMotionRenderers(Landroid/content/Context;ILjava/util/ArrayList;)V

    .line 287
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->context:Landroid/content/Context;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->extensionRendererMode:I

    invoke-virtual {p0, v1, p1, v2, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->buildMiscellaneousRenderers(Landroid/content/Context;Landroid/os/Handler;ILjava/util/ArrayList;)V

    .line 288
    const/4 v1, 0x0

    new-array v1, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    return-object v1
.end method

.method public setAllowedVideoJoiningTimeMs(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;
    .locals 0
    .param p1, "allowedVideoJoiningTimeMs"    # J

    .line 244
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->allowedVideoJoiningTimeMs:J

    .line 245
    return-object p0
.end method

.method public setEnableDecoderFallback(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;
    .locals 0
    .param p1, "enableDecoderFallback"    # Z

    .line 216
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->enableDecoderFallback:Z

    .line 217
    return-object p0
.end method

.method public setExtensionRendererMode(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;
    .locals 0
    .param p1, "extensionRendererMode"    # I

    .line 184
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->extensionRendererMode:I

    .line 185
    return-object p0
.end method

.method public setMediaCodecSelector(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;
    .locals 0
    .param p1, "mediaCodecSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    .line 229
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->mediaCodecSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    .line 230
    return-object p0
.end method

.method public setPlayClearSamplesWithoutKeys(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;
    .locals 0
    .param p1, "playClearSamplesWithoutKeys"    # Z

    .line 203
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->playClearSamplesWithoutKeys:Z

    .line 204
    return-object p0
.end method
