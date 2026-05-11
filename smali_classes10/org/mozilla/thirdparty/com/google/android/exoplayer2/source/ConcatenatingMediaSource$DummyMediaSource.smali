.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$DummyMediaSource;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/BaseMediaSource;
.source "ConcatenatingMediaSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DummyMediaSource"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 968
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/BaseMediaSource;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$1;)V
    .locals 0
    .param p1, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$1;

    .line 968
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$DummyMediaSource;-><init>()V

    return-void
.end method


# virtual methods
.method public createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    .locals 1
    .param p1, "id"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p2, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .param p3, "startPositionUs"    # J

    .line 993
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public getTag()Ljava/lang/Object;
    .locals 1

    .line 978
    const/4 v0, 0x0

    return-object v0
.end method

.method public maybeThrowSourceInfoRefreshError()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 989
    return-void
.end method

.method protected prepareSourceInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V
    .locals 0
    .param p1, "mediaTransferListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    .line 973
    return-void
.end method

.method public releasePeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 0
    .param p1, "mediaPeriod"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 999
    return-void
.end method

.method protected releaseSourceInternal()V
    .locals 0

    .line 984
    return-void
.end method
