.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;
.super Ljava/lang/Object;
.source "SingleSampleMediaPeriod.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SampleStreamImpl"
.end annotation


# static fields
.field private static final STREAM_STATE_END_OF_STREAM:I = 0x2

.field private static final STREAM_STATE_SEND_FORMAT:I = 0x0

.field private static final STREAM_STATE_SEND_SAMPLE:I = 0x1


# instance fields
.field private notifiedDownstreamFormat:Z

.field private streamState:I

.field final synthetic this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;


# direct methods
.method private constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;)V
    .locals 0

    .line 299
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$1;)V
    .locals 0
    .param p1, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;
    .param p2, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$1;

    .line 299
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;)V

    return-void
.end method

.method private maybeNotifyDownstreamFormat()V
    .locals 8

    .line 366
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->notifiedDownstreamFormat:Z

    if-nez v0, :cond_0

    .line 367
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    move-result-object v1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 368
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->getTrackType(Ljava/lang/String;)I

    move-result v2

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 367
    const/4 v4, 0x0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    invoke-virtual/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->downstreamFormatChanged(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;J)V

    .line 373
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->notifiedDownstreamFormat:Z

    .line 375
    :cond_0
    return-void
.end method


# virtual methods
.method public isReady()Z
    .locals 1

    .line 316
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;

    iget-boolean v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loadingFinished:Z

    return v0
.end method

.method public maybeThrowError()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 321
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;

    iget-boolean v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->treatLoadErrorsAsEndOfStream:Z

    if-nez v0, :cond_0

    .line 322
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->maybeThrowError()V

    .line 324
    :cond_0
    return-void
.end method

.method public readData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I
    .locals 6
    .param p1, "formatHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .param p2, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .param p3, "requireFormat"    # Z

    .line 329
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->maybeNotifyDownstreamFormat()V

    .line 330
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->streamState:I

    const/4 v1, 0x4

    const/4 v2, -0x4

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    .line 331
    invoke-virtual {p2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->addFlag(I)V

    .line 332
    return v2

    .line 333
    :cond_0
    const/4 v0, 0x1

    if-nez p3, :cond_5

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->streamState:I

    if-nez v4, :cond_1

    goto :goto_1

    .line 337
    :cond_1
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;

    iget-boolean v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loadingFinished:Z

    if-eqz v4, :cond_4

    .line 338
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->sampleData:[B

    if-eqz v4, :cond_3

    .line 339
    invoke-virtual {p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->addFlag(I)V

    .line 340
    const-wide/16 v0, 0x0

    iput-wide v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->timeUs:J

    .line 341
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isFlagsOnly()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 342
    return v2

    .line 344
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->sampleSize:I

    invoke-virtual {p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->ensureSpaceForWrite(I)V

    .line 345
    iget-object v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->sampleData:[B

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;

    iget v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->sampleSize:I

    const/4 v5, 0x0

    invoke-virtual {v0, v1, v5, v4}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    goto :goto_0

    .line 347
    :cond_3
    invoke-virtual {p2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->addFlag(I)V

    .line 349
    :goto_0
    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->streamState:I

    .line 350
    return v2

    .line 352
    :cond_4
    const/4 v0, -0x3

    return v0

    .line 334
    :cond_5
    :goto_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iput-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 335
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->streamState:I

    .line 336
    const/4 v0, -0x5

    return v0
.end method

.method public reset()V
    .locals 2

    .line 309
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->streamState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 310
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->streamState:I

    .line 312
    :cond_0
    return-void
.end method

.method public skipData(J)I
    .locals 2
    .param p1, "positionUs"    # J

    .line 357
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->maybeNotifyDownstreamFormat()V

    .line 358
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->streamState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 359
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->streamState:I

    .line 360
    const/4 v0, 0x1

    return v0

    .line 362
    :cond_0
    const/4 v0, 0x0

    return v0
.end method
