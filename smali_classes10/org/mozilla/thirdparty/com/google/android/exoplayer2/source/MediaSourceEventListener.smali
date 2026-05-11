.class public interface abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;
.super Ljava/lang/Object;
.source "MediaSourceEventListener.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    }
.end annotation


# virtual methods
.method public onDownstreamFormatChanged(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 0
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p3, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    .line 291
    return-void
.end method

.method public onLoadCanceled(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 0
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p3, "loadEventInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .param p4, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    .line 228
    return-void
.end method

.method public onLoadCompleted(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 0
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p3, "loadEventInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .param p4, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    .line 210
    return-void
.end method

.method public onLoadError(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;Ljava/io/IOException;Z)V
    .locals 0
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p3, "loadEventInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .param p4, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;
    .param p5, "error"    # Ljava/io/IOException;
    .param p6, "wasCanceled"    # Z

    .line 261
    return-void
.end method

.method public onLoadStarted(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 0
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p3, "loadEventInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .param p4, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    .line 192
    return-void
.end method

.method public onMediaPeriodCreated(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V
    .locals 0
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 167
    return-void
.end method

.method public onMediaPeriodReleased(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V
    .locals 0
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 175
    return-void
.end method

.method public onReadingStarted(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V
    .locals 0
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 269
    return-void
.end method

.method public onUpstreamDiscarded(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 0
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p3, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;

    .line 280
    return-void
.end method
