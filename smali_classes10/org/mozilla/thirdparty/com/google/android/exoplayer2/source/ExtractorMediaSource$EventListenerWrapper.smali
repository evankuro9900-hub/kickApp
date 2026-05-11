.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListenerWrapper;
.super Ljava/lang/Object;
.source "ExtractorMediaSource.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EventListenerWrapper"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private final eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;)V
    .locals 1
    .param p1, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;

    .line 379
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 380
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListenerWrapper;->eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;

    .line 381
    return-void
.end method


# virtual methods
.method public onLoadError(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;Ljava/io/IOException;Z)V
    .locals 1
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p3, "loadEventInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;
    .param p4, "mediaLoadData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;
    .param p5, "error"    # Ljava/io/IOException;
    .param p6, "wasCanceled"    # Z

    .line 391
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListenerWrapper;->eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;

    invoke-interface {v0, p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$EventListener;->onLoadError(Ljava/io/IOException;)V

    .line 392
    return-void
.end method
