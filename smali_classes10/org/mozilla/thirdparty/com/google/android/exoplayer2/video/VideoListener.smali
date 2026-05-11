.class public interface abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;
.super Ljava/lang/Object;
.source "VideoListener.java"


# virtual methods
.method public onRenderedFirstFrame()V
    .locals 0

    .line 57
    return-void
.end method

.method public onSurfaceSizeChanged(II)V
    .locals 0
    .param p1, "width"    # I
    .param p2, "height"    # I

    .line 51
    return-void
.end method

.method public onVideoSizeChanged(IIIF)V
    .locals 0
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "unappliedRotationDegrees"    # I
    .param p4, "pixelWidthHeightRatio"    # F

    .line 38
    return-void
.end method
