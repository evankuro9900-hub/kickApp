.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerFactory;
.super Ljava/lang/Object;
.source "ExoPlayerFactory.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static newInstance(Landroid/content/Context;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "renderers"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .param p2, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 309
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;-><init>()V

    invoke-static {p0, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerFactory;->newInstance(Landroid/content/Context;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    move-result-object v0

    return-object v0
.end method

.method public static newInstance(Landroid/content/Context;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "renderers"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .param p2, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p3, "loadControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 317
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {p0, p1, p2, p3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerFactory;->newInstance(Landroid/content/Context;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Landroid/os/Looper;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    move-result-object v0

    return-object v0
.end method

.method public static newInstance(Landroid/content/Context;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Landroid/os/Looper;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "renderers"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .param p2, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p3, "loadControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .param p4, "looper"    # Landroid/os/Looper;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 329
    nop

    .line 334
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->getSingletonInstance(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;

    move-result-object v4

    .line 329
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "renderers":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .end local p2    # "trackSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .end local p3    # "loadControl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .end local p4    # "looper":Landroid/os/Looper;
    .local v0, "context":Landroid/content/Context;
    .local v1, "renderers":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .local v2, "trackSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .local v3, "loadControl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .local v5, "looper":Landroid/os/Looper;
    invoke-static/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerFactory;->newInstance(Landroid/content/Context;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;Landroid/os/Looper;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;

    move-result-object p0

    return-object p0
.end method

.method public static newInstance(Landroid/content/Context;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;Landroid/os/Looper;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayer;
    .locals 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "renderers"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .param p2, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p3, "loadControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .param p4, "bandwidthMeter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .param p5, "looper"    # Landroid/os/Looper;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 347
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;

    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v6, p5

    .end local p1    # "renderers":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .end local p2    # "trackSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .end local p3    # "loadControl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .end local p4    # "bandwidthMeter":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .end local p5    # "looper":Landroid/os/Looper;
    .local v1, "renderers":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .local v2, "trackSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .local v3, "loadControl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .local v4, "bandwidthMeter":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .local v6, "looper":Landroid/os/Looper;
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;Landroid/os/Looper;)V

    return-object v0
.end method

.method public static newSimpleInstance(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 83
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    invoke-direct {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerFactory;->newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    move-result-object v0

    return-object v0
.end method

.method public static newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .param p2, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 98
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;-><init>()V

    invoke-static {p0, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerFactory;->newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    move-result-object v0

    return-object v0
.end method

.method public static newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .param p2, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p3, "loadControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 151
    nop

    .line 157
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getLooper()Landroid/os/Looper;

    move-result-object v5

    .line 151
    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "renderersFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .end local p2    # "trackSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .end local p3    # "loadControl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .local v0, "context":Landroid/content/Context;
    .local v1, "renderersFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .local v2, "trackSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .local v3, "loadControl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    invoke-static/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerFactory;->newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Landroid/os/Looper;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    move-result-object p0

    return-object p0
.end method

.method public static newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .param p2, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p3, "loadControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 173
    .local p4, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    nop

    .line 174
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getLooper()Landroid/os/Looper;

    move-result-object v5

    .line 173
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "renderersFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .end local p2    # "trackSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .end local p3    # "loadControl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .end local p4    # "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .local v0, "context":Landroid/content/Context;
    .local v1, "renderersFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .local v2, "trackSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .local v3, "loadControl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .local v4, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    invoke-static/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerFactory;->newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Landroid/os/Looper;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    move-result-object p0

    return-object p0
.end method

.method public static newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Landroid/os/Looper;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .locals 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .param p2, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p3, "loadControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .param p5, "looper"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;",
            "Landroid/os/Looper;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 240
    .local p4, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    invoke-direct {v5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v6, p5

    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "renderersFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .end local p2    # "trackSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .end local p3    # "loadControl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .end local p4    # "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .end local p5    # "looper":Landroid/os/Looper;
    .local v0, "context":Landroid/content/Context;
    .local v1, "renderersFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .local v2, "trackSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .local v3, "loadControl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .local v4, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .local v6, "looper":Landroid/os/Looper;
    invoke-static/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerFactory;->newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;Landroid/os/Looper;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    move-result-object p0

    return-object p0
.end method

.method public static newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .locals 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .param p2, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p3, "loadControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .param p5, "analyticsCollector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 216
    .local p4, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    nop

    .line 223
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getLooper()Landroid/os/Looper;

    move-result-object v6

    .line 216
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "renderersFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .end local p2    # "trackSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .end local p3    # "loadControl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .end local p4    # "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .end local p5    # "analyticsCollector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;
    .local v0, "context":Landroid/content/Context;
    .local v1, "renderersFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .local v2, "trackSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .local v3, "loadControl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .local v4, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .local v5, "analyticsCollector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;
    invoke-static/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerFactory;->newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;Landroid/os/Looper;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    move-result-object p0

    return-object p0
.end method

.method public static newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;Landroid/os/Looper;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .locals 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .param p2, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p3, "loadControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .param p5, "analyticsCollector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;
    .param p6, "looper"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;",
            "Landroid/os/Looper;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 265
    .local p4, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    nop

    .line 271
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->getSingletonInstance(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;

    move-result-object v5

    .line 265
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v6, p5

    move-object v7, p6

    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "renderersFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .end local p2    # "trackSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .end local p3    # "loadControl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .end local p4    # "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .end local p5    # "analyticsCollector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;
    .end local p6    # "looper":Landroid/os/Looper;
    .local v0, "context":Landroid/content/Context;
    .local v1, "renderersFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .local v2, "trackSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .local v3, "loadControl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .local v4, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .local v6, "analyticsCollector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;
    .local v7, "looper":Landroid/os/Looper;
    invoke-static/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerFactory;->newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;Landroid/os/Looper;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    move-result-object p0

    return-object p0
.end method

.method public static newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .locals 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .param p2, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p3, "loadControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .param p5, "bandwidthMeter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 191
    .local p4, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    invoke-direct {v6, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V

    .line 199
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getLooper()Landroid/os/Looper;

    move-result-object v7

    .line 191
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "renderersFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .end local p2    # "trackSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .end local p3    # "loadControl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .end local p4    # "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .end local p5    # "bandwidthMeter":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .local v0, "context":Landroid/content/Context;
    .local v1, "renderersFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .local v2, "trackSelector":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .local v3, "loadControl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .local v4, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    .local v5, "bandwidthMeter":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    invoke-static/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerFactory;->newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;Landroid/os/Looper;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    move-result-object p0

    return-object p0
.end method

.method public static newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;Landroid/os/Looper;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .locals 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .param p2, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p3, "loadControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .param p5, "bandwidthMeter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .param p6, "analyticsCollector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;
    .param p7, "looper"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;",
            "Landroid/os/Looper;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 292
    .local p4, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    sget-object v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object/from16 v7, p6

    move-object/from16 v9, p7

    invoke-direct/range {v0 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsCollector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;Landroid/os/Looper;)V

    return-object v0
.end method

.method public static newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "renderersFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    .param p2, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 139
    .local p3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;-><init>()V

    invoke-static {p0, p1, p2, v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerFactory;->newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    move-result-object v0

    return-object v0
.end method

.method public static newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 90
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;

    invoke-direct {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerFactory;->newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    move-result-object v0

    return-object v0
.end method

.method public static newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p2, "loadControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 106
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;

    invoke-direct {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;-><init>(Landroid/content/Context;)V

    .line 107
    .local v0, "renderersFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    invoke-static {p0, v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerFactory;->newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    move-result-object v1

    return-object v1
.end method

.method public static newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p2, "loadControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 122
    .local p3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;

    invoke-direct {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;-><init>(Landroid/content/Context;)V

    .line 123
    .local v0, "renderersFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    invoke-static {p0, v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerFactory;->newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    move-result-object v1

    return-object v1
.end method

.method public static newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p2, "loadControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .param p4, "extensionRendererMode"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;I)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 51
    .local p3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;

    invoke-direct {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;-><init>(Landroid/content/Context;)V

    .line 52
    invoke-virtual {v0, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->setExtensionRendererMode(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;

    move-result-object v0

    .line 53
    .local v0, "renderersFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    invoke-static {p0, v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerFactory;->newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    move-result-object v1

    return-object v1
.end method

.method public static newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;IJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p2, "loadControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;
    .param p4, "extensionRendererMode"    # I
    .param p5, "allowedVideoJoiningTimeMs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;IJ)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 71
    .local p3, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;

    invoke-direct {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;-><init>(Landroid/content/Context;)V

    .line 73
    invoke-virtual {v0, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->setExtensionRendererMode(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;

    move-result-object v0

    .line 74
    invoke-virtual {v0, p5, p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->setAllowedVideoJoiningTimeMs(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;

    move-result-object v0

    .line 75
    .local v0, "renderersFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;
    invoke-static {p0, v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerFactory;->newSimpleInstance(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    move-result-object v1

    return-object v1
.end method
