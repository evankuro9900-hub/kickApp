.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/BaseMediaSource;
.source "SilenceMediaSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceMediaPeriod;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceSampleStream;
    }
.end annotation


# static fields
.field private static final CHANNEL_COUNT:I = 0x2

.field private static final ENCODING:I = 0x2

.field private static final FORMAT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private static final SAMPLE_RATE_HZ:I = 0xac44

.field private static final SILENCE_SAMPLE:[B


# instance fields
.field private final durationUs:J


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 39
    nop

    .line 40
    const/4 v0, 0x0

    const-string v1, "audio/raw"

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, -0x1

    const/4 v5, 0x2

    const v6, 0xac44

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v0 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;->FORMAT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 53
    nop

    .line 54
    const/4 v0, 0x2

    invoke-static {v0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getPcmFrameSize(II)I

    move-result v0

    mul-int/lit16 v0, v0, 0x400

    new-array v0, v0, [B

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;->SILENCE_SAMPLE:[B

    .line 53
    return-void
.end method

.method public constructor <init>(J)V
    .locals 2
    .param p1, "durationUs"    # J

    .line 63
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/BaseMediaSource;-><init>()V

    .line 64
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 65
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;->durationUs:J

    .line 66
    return-void
.end method

.method static synthetic access$000()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 1

    .line 34
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;->FORMAT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    return-object v0
.end method

.method static synthetic access$100(J)J
    .locals 2
    .param p0, "x0"    # J

    .line 34
    invoke-static {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;->getAudioByteCount(J)J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$200()[B
    .locals 1

    .line 34
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;->SILENCE_SAMPLE:[B

    return-object v0
.end method

.method static synthetic access$300(J)J
    .locals 2
    .param p0, "x0"    # J

    .line 34
    invoke-static {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;->getAudioPositionUs(J)J

    move-result-wide v0

    return-wide v0
.end method

.method private static getAudioByteCount(J)J
    .locals 4
    .param p0, "durationUs"    # J

    .line 245
    const-wide/32 v0, 0xac44

    mul-long/2addr v0, p0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    .line 246
    .local v0, "audioSampleCount":J
    const/4 v2, 0x2

    invoke-static {v2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getPcmFrameSize(II)I

    move-result v2

    int-to-long v2, v2

    mul-long/2addr v2, v0

    return-wide v2
.end method

.method private static getAudioPositionUs(J)J
    .locals 6
    .param p0, "bytes"    # J

    .line 250
    const/4 v0, 0x2

    invoke-static {v0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getPcmFrameSize(II)I

    move-result v0

    int-to-long v0, v0

    div-long v0, p0, v0

    .line 251
    .local v0, "audioSampleCount":J
    const-wide/32 v2, 0xf4240

    mul-long/2addr v2, v0

    const-wide/32 v4, 0xac44

    div-long/2addr v2, v4

    return-wide v2
.end method


# virtual methods
.method public createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    .locals 3
    .param p1, "id"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p2, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .param p3, "startPositionUs"    # J

    .line 80
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceMediaPeriod;

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;->durationUs:J

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceMediaPeriod;-><init>(J)V

    return-object v0
.end method

.method public maybeThrowSourceInfoRefreshError()V
    .locals 0

    .line 76
    return-void
.end method

.method protected prepareSourceInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V
    .locals 6
    .param p1, "mediaTransferListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    .line 70
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;->durationUs:J

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x1

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;-><init>(JZZZ)V

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;->refreshSourceInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    .line 73
    return-void
.end method

.method public releasePeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 0
    .param p1, "mediaPeriod"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 84
    return-void
.end method

.method protected releaseSourceInternal()V
    .locals 0

    .line 87
    return-void
.end method
