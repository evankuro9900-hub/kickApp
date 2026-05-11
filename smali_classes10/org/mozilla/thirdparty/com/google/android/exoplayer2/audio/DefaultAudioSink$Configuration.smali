.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;
.super Ljava/lang/Object;
.source "DefaultAudioSink.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Configuration"
.end annotation


# instance fields
.field public final availableAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

.field public final bufferSize:I

.field public final canApplyPlaybackParameters:Z

.field public final inputPcmFrameSize:I

.field public final inputSampleRate:I

.field public final isInputPcm:Z

.field public final outputChannelConfig:I

.field public final outputEncoding:I

.field public final outputPcmFrameSize:I

.field public final outputSampleRate:I

.field public final processingEnabled:Z


# direct methods
.method public constructor <init>(ZIIIIIIIZZ[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;)V
    .locals 1
    .param p1, "isInputPcm"    # Z
    .param p2, "inputPcmFrameSize"    # I
    .param p3, "inputSampleRate"    # I
    .param p4, "outputPcmFrameSize"    # I
    .param p5, "outputSampleRate"    # I
    .param p6, "outputChannelConfig"    # I
    .param p7, "outputEncoding"    # I
    .param p8, "specifiedBufferSize"    # I
    .param p9, "processingEnabled"    # Z
    .param p10, "canApplyPlaybackParameters"    # Z
    .param p11, "availableAudioProcessors"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    .line 1346
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1347
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->isInputPcm:Z

    .line 1348
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->inputPcmFrameSize:I

    .line 1349
    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->inputSampleRate:I

    .line 1350
    iput p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputPcmFrameSize:I

    .line 1351
    iput p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputSampleRate:I

    .line 1352
    iput p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputChannelConfig:I

    .line 1353
    iput p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputEncoding:I

    .line 1354
    if-eqz p8, :cond_0

    move v0, p8

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->getDefaultBufferSize()I

    move-result v0

    :goto_0
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->bufferSize:I

    .line 1355
    iput-boolean p9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->processingEnabled:Z

    .line 1356
    iput-boolean p10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->canApplyPlaybackParameters:Z

    .line 1357
    iput-object p11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->availableAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    .line 1358
    return-void
.end method

.method private createAudioTrackV21(ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;I)Landroid/media/AudioTrack;
    .locals 7
    .param p1, "tunneling"    # Z
    .param p2, "audioAttributes"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;
    .param p3, "audioSessionId"    # I

    .line 1426
    if-eqz p1, :cond_0

    .line 1427
    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 1429
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    .line 1430
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setFlags(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    .line 1431
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    .line 1432
    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    move-object v2, v0

    .local v0, "attributes":Landroid/media/AudioAttributes;
    goto :goto_0

    .line 1434
    .end local v0    # "attributes":Landroid/media/AudioAttributes;
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;->getAudioAttributesV21()Landroid/media/AudioAttributes;

    move-result-object v0

    move-object v2, v0

    .line 1436
    .local v2, "attributes":Landroid/media/AudioAttributes;
    :goto_0
    new-instance v0, Landroid/media/AudioFormat$Builder;

    invoke-direct {v0}, Landroid/media/AudioFormat$Builder;-><init>()V

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputChannelConfig:I

    .line 1438
    invoke-virtual {v0, v1}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputEncoding:I

    .line 1439
    invoke-virtual {v0, v1}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputSampleRate:I

    .line 1440
    invoke-virtual {v0, v1}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    .line 1441
    invoke-virtual {v0}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v3

    .line 1442
    .local v3, "format":Landroid/media/AudioFormat;
    new-instance v1, Landroid/media/AudioTrack;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->bufferSize:I

    .line 1447
    if-eqz p3, :cond_1

    .line 1448
    move v6, p3

    goto :goto_1

    .line 1449
    :cond_1
    const/4 v0, 0x0

    move v6, v0

    :goto_1
    const/4 v5, 0x1

    invoke-direct/range {v1 .. v6}, Landroid/media/AudioTrack;-><init>(Landroid/media/AudioAttributes;Landroid/media/AudioFormat;III)V

    .line 1442
    return-object v1
.end method

.method private getDefaultBufferSize()I
    .locals 10

    .line 1453
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->isInputPcm:Z

    const-wide/32 v1, 0x3d090

    if-eqz v0, :cond_1

    .line 1454
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputSampleRate:I

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputChannelConfig:I

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputEncoding:I

    .line 1455
    invoke-static {v0, v3, v4}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v0

    .line 1456
    .local v0, "minBufferSize":I
    const/4 v3, -0x2

    if-eq v0, v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 1457
    mul-int/lit8 v3, v0, 0x4

    .line 1458
    .local v3, "multipliedBufferSize":I
    nop

    .line 1459
    invoke-virtual {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->durationUsToFrames(J)J

    move-result-wide v1

    long-to-int v1, v1

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputPcmFrameSize:I

    mul-int/2addr v1, v2

    .line 1460
    .local v1, "minAppBufferSize":I
    int-to-long v4, v0

    .line 1463
    const-wide/32 v6, 0xb71b0

    invoke-virtual {p0, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->durationUsToFrames(J)J

    move-result-wide v6

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputPcmFrameSize:I

    int-to-long v8, v2

    mul-long/2addr v6, v8

    .line 1462
    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-int v2, v4

    .line 1464
    .local v2, "maxAppBufferSize":I
    invoke-static {v3, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(III)I

    move-result v4

    return v4

    .line 1466
    .end local v0    # "minBufferSize":I
    .end local v1    # "minAppBufferSize":I
    .end local v2    # "maxAppBufferSize":I
    .end local v3    # "multipliedBufferSize":I
    :cond_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputEncoding:I

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->access$1100(I)I

    move-result v0

    .line 1467
    .local v0, "rate":I
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputEncoding:I

    const/4 v4, 0x5

    if-ne v3, v4, :cond_2

    .line 1468
    mul-int/lit8 v0, v0, 0x2

    .line 1470
    :cond_2
    int-to-long v3, v0

    mul-long/2addr v3, v1

    const-wide/32 v1, 0xf4240

    div-long/2addr v3, v1

    long-to-int v1, v3

    return v1
.end method


# virtual methods
.method public buildAudioTrack(ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;I)Landroid/media/AudioTrack;
    .locals 9
    .param p1, "tunneling"    # Z
    .param p2, "audioAttributes"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;
    .param p3, "audioSessionId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$InitializationException;
        }
    .end annotation

    .line 1382
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 1383
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->createAudioTrackV21(ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;I)Landroid/media/AudioTrack;

    move-result-object v0

    move v8, p3

    move-object p3, v0

    .local v0, "audioTrack":Landroid/media/AudioTrack;
    goto :goto_0

    .line 1385
    .end local v0    # "audioTrack":Landroid/media/AudioTrack;
    :cond_0
    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;->usage:I

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getStreamTypeForAudioUsage(I)I

    move-result v2

    .line 1386
    .local v2, "streamType":I
    if-nez p3, :cond_1

    .line 1387
    new-instance v1, Landroid/media/AudioTrack;

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputSampleRate:I

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputChannelConfig:I

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputEncoding:I

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->bufferSize:I

    const/4 v7, 0x1

    invoke-direct/range {v1 .. v7}, Landroid/media/AudioTrack;-><init>(IIIIII)V

    move-object v0, v1

    move v8, p3

    move-object p3, v0

    .restart local v0    # "audioTrack":Landroid/media/AudioTrack;
    goto :goto_0

    .line 1397
    .end local v0    # "audioTrack":Landroid/media/AudioTrack;
    :cond_1
    new-instance v1, Landroid/media/AudioTrack;

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputSampleRate:I

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputChannelConfig:I

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputEncoding:I

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->bufferSize:I

    const/4 v7, 0x1

    move v8, p3

    .end local p3    # "audioSessionId":I
    .local v8, "audioSessionId":I
    invoke-direct/range {v1 .. v8}, Landroid/media/AudioTrack;-><init>(IIIIIII)V

    move-object v0, v1

    move-object p3, v0

    .line 1409
    .end local v2    # "streamType":I
    .local p3, "audioTrack":Landroid/media/AudioTrack;
    :goto_0
    invoke-virtual {p3}, Landroid/media/AudioTrack;->getState()I

    move-result v1

    .line 1410
    .local v1, "state":I
    const/4 v0, 0x1

    if-ne v1, v0, :cond_2

    .line 1419
    return-object p3

    .line 1412
    :cond_2
    :try_start_0
    invoke-virtual {p3}, Landroid/media/AudioTrack;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1416
    goto :goto_1

    .line 1413
    :catch_0
    move-exception v0

    .line 1417
    :goto_1
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$InitializationException;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputSampleRate:I

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputChannelConfig:I

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->bufferSize:I

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$InitializationException;-><init>(IIII)V

    throw v0
.end method

.method public canReuseAudioTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;)Z
    .locals 2
    .param p1, "audioTrackConfiguration"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    .line 1361
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputEncoding:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputEncoding:I

    if-ne v0, v1, :cond_0

    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputSampleRate:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputSampleRate:I

    if-ne v0, v1, :cond_0

    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputChannelConfig:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputChannelConfig:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public durationUsToFrames(J)J
    .locals 4
    .param p1, "durationUs"    # J

    .line 1375
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputSampleRate:I

    int-to-long v0, v0

    mul-long/2addr v0, p1

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public framesToDurationUs(J)J
    .locals 4
    .param p1, "frameCount"    # J

    .line 1371
    const-wide/32 v0, 0xf4240

    mul-long/2addr v0, p1

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputSampleRate:I

    int-to-long v2, v2

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public inputFramesToDurationUs(J)J
    .locals 4
    .param p1, "frameCount"    # J

    .line 1367
    const-wide/32 v0, 0xf4240

    mul-long/2addr v0, p1

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->inputSampleRate:I

    int-to-long v2, v2

    div-long/2addr v0, v2

    return-wide v0
.end method
