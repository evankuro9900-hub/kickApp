.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderGLSurfaceView;
.super Landroid/opengl/GLSurfaceView;
.source "VideoDecoderGLSurfaceView.java"


# instance fields
.field private final renderer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 37
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderGLSurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 38
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .line 45
    invoke-direct {p0, p1, p2}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 46
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;

    invoke-direct {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;-><init>(Landroid/opengl/GLSurfaceView;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderGLSurfaceView;->renderer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;

    .line 47
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderGLSurfaceView;->setPreserveEGLContextOnPause(Z)V

    .line 48
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderGLSurfaceView;->setEGLContextClientVersion(I)V

    .line 49
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderGLSurfaceView;->renderer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderGLSurfaceView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    .line 50
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderGLSurfaceView;->setRenderMode(I)V

    .line 51
    return-void
.end method


# virtual methods
.method public getVideoDecoderOutputBufferRenderer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;
    .locals 1

    .line 55
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderGLSurfaceView;->renderer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;

    return-object v0
.end method
