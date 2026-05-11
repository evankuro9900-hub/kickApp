.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;
.super Ljava/lang/Object;
.source "ClippingMediaPeriod.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ClippingSampleStream"
.end annotation


# instance fields
.field public final childStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

.field private sentEos:Z

.field final synthetic this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;)V
    .locals 0
    .param p2, "childStream"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 285
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 286
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->childStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 287
    return-void
.end method


# virtual methods
.method public clearSentEos()V
    .locals 1

    .line 290
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->sentEos:Z

    .line 291
    return-void
.end method

.method public isReady()Z
    .locals 1

    .line 295
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->isPendingInitialDiscontinuity()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->childStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public maybeThrowError()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 300
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->childStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;->maybeThrowError()V

    .line 301
    return-void
.end method

.method public readData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I
    .locals 11
    .param p1, "formatHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .param p2, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .param p3, "requireFormat"    # Z

    .line 306
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->isPendingInitialDiscontinuity()Z

    move-result v0

    const/4 v1, -0x3

    if-eqz v0, :cond_0

    .line 307
    return v1

    .line 309
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->sentEos:Z

    const/4 v2, 0x4

    const/4 v3, -0x4

    if-eqz v0, :cond_1

    .line 310
    invoke-virtual {p2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->setFlags(I)V

    .line 311
    return v3

    .line 313
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->childStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;->readData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I

    move-result v0

    .line 314
    .local v0, "result":I
    const/4 v4, -0x5

    const-wide/high16 v5, -0x8000000000000000L

    if-ne v0, v4, :cond_6

    .line 315
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 316
    .local v1, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    if-nez v2, :cond_2

    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    if-eqz v2, :cond_5

    .line 318
    :cond_2
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;

    iget-wide v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    const-wide/16 v7, 0x0

    cmp-long v2, v2, v7

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    move v2, v3

    goto :goto_0

    :cond_3
    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    .line 319
    .local v2, "encoderDelay":I
    :goto_0
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;

    iget-wide v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    cmp-long v5, v7, v5

    if-eqz v5, :cond_4

    goto :goto_1

    :cond_4
    iget v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    .line 320
    .local v3, "encoderPadding":I
    :goto_1
    invoke-virtual {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->copyWithGaplessInfo(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v5

    iput-object v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 322
    .end local v2    # "encoderDelay":I
    .end local v3    # "encoderPadding":I
    :cond_5
    return v4

    .line 324
    .end local v1    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :cond_6
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;

    iget-wide v7, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    cmp-long v4, v7, v5

    if-eqz v4, :cond_9

    if-ne v0, v3, :cond_7

    iget-wide v7, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->timeUs:J

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;

    iget-wide v9, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    cmp-long v4, v7, v9

    if-gez v4, :cond_8

    :cond_7
    if-ne v0, v1, :cond_9

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;

    .line 327
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->getBufferedPositionUs()J

    move-result-wide v7

    cmp-long v1, v7, v5

    if-nez v1, :cond_9

    iget-boolean v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->waitingForKeys:Z

    if-nez v1, :cond_9

    .line 329
    :cond_8
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->clear()V

    .line 330
    invoke-virtual {p2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->setFlags(I)V

    .line 331
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->sentEos:Z

    .line 332
    return v3

    .line 334
    :cond_9
    return v0
.end method

.method public skipData(J)I
    .locals 1
    .param p1, "positionUs"    # J

    .line 339
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->isPendingInitialDiscontinuity()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 340
    const/4 v0, -0x3

    return v0

    .line 342
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->childStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;->skipData(J)I

    move-result v0

    return v0
.end method
