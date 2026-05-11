.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceSampleStream;
.super Ljava/lang/Object;
.source "SilenceMediaSource.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SilenceSampleStream"
.end annotation


# instance fields
.field private final durationBytes:J

.field private positionBytes:J

.field private sentFormat:Z


# direct methods
.method public constructor <init>(J)V
    .locals 2
    .param p1, "durationUs"    # J

    .line 195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 196
    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;->access$100(J)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceSampleStream;->durationBytes:J

    .line 197
    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceSampleStream;->seekTo(J)V

    .line 198
    return-void
.end method


# virtual methods
.method public isReady()Z
    .locals 1

    .line 206
    const/4 v0, 0x1

    return v0
.end method

.method public maybeThrowError()V
    .locals 0

    .line 210
    return-void
.end method

.method public readData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I
    .locals 9
    .param p1, "formatHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .param p2, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .param p3, "formatRequired"    # Z

    .line 215
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceSampleStream;->sentFormat:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    if-eqz p3, :cond_0

    goto :goto_0

    .line 221
    :cond_0
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceSampleStream;->durationBytes:J

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceSampleStream;->positionBytes:J

    sub-long/2addr v2, v4

    .line 222
    .local v2, "bytesRemaining":J
    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    const/4 v4, -0x4

    if-nez v0, :cond_1

    .line 223
    const/4 v0, 0x4

    invoke-virtual {p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->addFlag(I)V

    .line 224
    return v4

    .line 227
    :cond_1
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;->access$200()[B

    move-result-object v0

    array-length v0, v0

    int-to-long v5, v0

    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int v0, v5

    .line 228
    .local v0, "bytesToWrite":I
    invoke-virtual {p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->ensureSpaceForWrite(I)V

    .line 229
    iget-object v5, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;->access$200()[B

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7, v0}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 230
    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceSampleStream;->positionBytes:J

    invoke-static {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;->access$300(J)J

    move-result-wide v5

    iput-wide v5, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->timeUs:J

    .line 231
    invoke-virtual {p2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->addFlag(I)V

    .line 232
    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceSampleStream;->positionBytes:J

    int-to-long v7, v0

    add-long/2addr v5, v7

    iput-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceSampleStream;->positionBytes:J

    .line 233
    return v4

    .line 216
    .end local v0    # "bytesToWrite":I
    .end local v2    # "bytesRemaining":J
    :cond_2
    :goto_0
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;->access$000()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    iput-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 217
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceSampleStream;->sentFormat:Z

    .line 218
    const/4 v0, -0x5

    return v0
.end method

.method public seekTo(J)V
    .locals 6
    .param p1, "positionUs"    # J

    .line 201
    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;->access$100(J)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceSampleStream;->durationBytes:J

    invoke-static/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(JJJ)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceSampleStream;->positionBytes:J

    .line 202
    return-void
.end method

.method public skipData(J)I
    .locals 6
    .param p1, "positionUs"    # J

    .line 238
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceSampleStream;->positionBytes:J

    .line 239
    .local v0, "oldPositionBytes":J
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceSampleStream;->seekTo(J)V

    .line 240
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource$SilenceSampleStream;->positionBytes:J

    sub-long/2addr v2, v0

    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SilenceMediaSource;->access$200()[B

    move-result-object v4

    array-length v4, v4

    int-to-long v4, v4

    div-long/2addr v2, v4

    long-to-int v2, v2

    return v2
.end method
