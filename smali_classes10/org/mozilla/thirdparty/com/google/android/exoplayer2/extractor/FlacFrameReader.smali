.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader;
.super Ljava/lang/Object;
.source "FlacFrameReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 335
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static checkAndReadBlockSizeSamples(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;I)Z
    .locals 2
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "flacStreamMetadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;
    .param p2, "blockSizeKey"    # I

    .line 279
    invoke-static {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader;->readFrameBlockSizeSamplesFromKey(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)I

    move-result v0

    .line 280
    .local v0, "blockSizeSamples":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->maxBlockSizeSamples:I

    if-gt v0, v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private static checkAndReadCrc(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Z
    .locals 5
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "frameStartPosition"    # I

    .line 328
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 329
    .local v0, "crc":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v1

    .line 330
    .local v1, "frameEndPosition":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    add-int/lit8 v3, v1, -0x1

    .line 331
    const/4 v4, 0x0

    invoke-static {v2, p1, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->crc8([BIII)I

    move-result v2

    .line 332
    .local v2, "expectedCrc":I
    if-ne v0, v2, :cond_0

    const/4 v4, 0x1

    :cond_0
    return v4
.end method

.method private static checkAndReadFirstSampleNumber(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;)Z
    .locals 4
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "flacStreamMetadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;
    .param p2, "isBlockSizeVariable"    # Z
    .param p3, "sampleNumberHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;

    .line 254
    :try_start_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUtf8EncodedLong()J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 257
    .local v0, "utf8Value":J
    nop

    .line 259
    nop

    .line 260
    if-eqz p2, :cond_0

    move-wide v2, v0

    goto :goto_0

    :cond_0
    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->maxBlockSizeSamples:I

    int-to-long v2, v2

    mul-long/2addr v2, v0

    :goto_0
    iput-wide v2, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;->sampleNumber:J

    .line 261
    const/4 v2, 0x1

    return v2

    .line 255
    .end local v0    # "utf8Value":J
    :catch_0
    move-exception v0

    .line 256
    .local v0, "e":Ljava/lang/NumberFormatException;
    const/4 v1, 0x0

    return v1
.end method

.method public static checkAndReadFrameHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;)Z
    .locals 18
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "flacStreamMetadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;
    .param p2, "frameStartMarker"    # I
    .param p3, "sampleNumberHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;

    .line 56
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v2

    .line 58
    .local v2, "frameStartPosition":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v3

    .line 59
    .local v3, "frameHeaderBytes":J
    const/16 v5, 0x10

    ushr-long v6, v3, v5

    move/from16 v8, p2

    int-to-long v9, v8

    cmp-long v6, v6, v9

    const/4 v7, 0x0

    if-eqz v6, :cond_0

    .line 60
    return v7

    .line 63
    :cond_0
    ushr-long v5, v3, v5

    const-wide/16 v9, 0x1

    and-long/2addr v5, v9

    cmp-long v5, v5, v9

    if-nez v5, :cond_1

    const/4 v5, 0x1

    goto :goto_0

    :cond_1
    move v5, v7

    .line 64
    .local v5, "isBlockSizeVariable":Z
    :goto_0
    const/16 v11, 0xc

    shr-long v11, v3, v11

    const-wide/16 v13, 0xf

    and-long/2addr v11, v13

    long-to-int v11, v11

    .line 65
    .local v11, "blockSizeKey":I
    const/16 v12, 0x8

    shr-long v15, v3, v12

    const/16 v17, 0x1

    and-long v6, v15, v13

    long-to-int v6, v6

    .line 66
    .local v6, "sampleRateKey":I
    const/4 v7, 0x4

    shr-long v15, v3, v7

    and-long/2addr v13, v15

    long-to-int v7, v13

    .line 67
    .local v7, "channelAssignmentKey":I
    shr-long v13, v3, v17

    const-wide/16 v15, 0x7

    and-long/2addr v13, v15

    long-to-int v13, v13

    .line 68
    .local v13, "bitsPerSampleKey":I
    and-long v14, v3, v9

    cmp-long v9, v14, v9

    if-nez v9, :cond_2

    move/from16 v9, v17

    goto :goto_1

    :cond_2
    const/4 v9, 0x0

    .line 69
    .local v9, "reservedBit":Z
    :goto_1
    invoke-static {v7, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader;->checkChannelAssignment(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;)Z

    move-result v10

    if-eqz v10, :cond_4

    .line 70
    invoke-static {v13, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader;->checkBitsPerSample(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;)Z

    move-result v10

    if-eqz v10, :cond_3

    if-nez v9, :cond_3

    .line 72
    move-object/from16 v10, p3

    invoke-static {v0, v1, v5, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader;->checkAndReadFirstSampleNumber(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;)Z

    move-result v14

    if-eqz v14, :cond_5

    .line 74
    invoke-static {v0, v1, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader;->checkAndReadBlockSizeSamples(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;I)Z

    move-result v14

    if-eqz v14, :cond_5

    .line 75
    invoke-static {v0, v1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader;->checkAndReadSampleRate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;I)Z

    move-result v14

    if-eqz v14, :cond_5

    .line 76
    invoke-static {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader;->checkAndReadCrc(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Z

    move-result v14

    if-eqz v14, :cond_5

    move/from16 v12, v17

    goto :goto_3

    .line 70
    :cond_3
    move-object/from16 v10, p3

    goto :goto_2

    .line 69
    :cond_4
    move-object/from16 v10, p3

    .line 76
    :cond_5
    :goto_2
    const/4 v12, 0x0

    .line 69
    :goto_3
    return v12
.end method

.method private static checkAndReadSampleRate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;I)Z
    .locals 5
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "flacStreamMetadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;
    .param p2, "sampleRateKey"    # I

    .line 297
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->sampleRate:I

    .line 298
    .local v0, "expectedSampleRate":I
    const/4 v1, 0x1

    if-nez p2, :cond_0

    .line 299
    return v1

    .line 300
    :cond_0
    const/16 v2, 0xb

    const/4 v3, 0x0

    if-gt p2, v2, :cond_2

    .line 301
    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->sampleRateLookupKey:I

    if-ne p2, v2, :cond_1

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    return v1

    .line 302
    :cond_2
    const/16 v2, 0xc

    if-ne p2, v2, :cond_4

    .line 303
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v2

    mul-int/lit16 v2, v2, 0x3e8

    if-ne v2, v0, :cond_3

    goto :goto_1

    :cond_3
    move v1, v3

    :goto_1
    return v1

    .line 304
    :cond_4
    const/16 v2, 0xe

    if-gt p2, v2, :cond_7

    .line 305
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v4

    .line 306
    .local v4, "sampleRate":I
    if-ne p2, v2, :cond_5

    .line 307
    mul-int/lit8 v4, v4, 0xa

    .line 309
    :cond_5
    if-ne v4, v0, :cond_6

    goto :goto_2

    :cond_6
    move v1, v3

    :goto_2
    return v1

    .line 311
    .end local v4    # "sampleRate":I
    :cond_7
    return v3
.end method

.method private static checkBitsPerSample(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;)Z
    .locals 2
    .param p0, "bitsPerSampleKey"    # I
    .param p1, "flacStreamMetadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    .line 226
    const/4 v0, 0x1

    if-nez p0, :cond_0

    .line 227
    return v0

    .line 229
    :cond_0
    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->bitsPerSampleLookupKey:I

    if-ne p0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static checkChannelAssignment(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;)Z
    .locals 4
    .param p0, "channelAssignmentKey"    # I
    .param p1, "flacStreamMetadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    .line 208
    const/4 v0, 0x7

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt p0, v0, :cond_1

    .line 209
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->channels:I

    sub-int/2addr v0, v2

    if-ne p0, v0, :cond_0

    move v1, v2

    :cond_0
    return v1

    .line 210
    :cond_1
    const/16 v0, 0xa

    if-gt p0, v0, :cond_3

    .line 211
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->channels:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_2

    move v1, v2

    :cond_2
    return v1

    .line 213
    :cond_3
    return v1
.end method

.method public static checkFrameHeaderFromPeek(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;)Z
    .locals 9
    .param p0, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p1, "flacStreamMetadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;
    .param p2, "frameStartMarker"    # I
    .param p3, "sampleNumberHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 98
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPeekPosition()J

    move-result-wide v0

    .line 100
    .local v0, "originalPeekPosition":J
    const/4 v2, 0x2

    new-array v3, v2, [B

    .line 101
    .local v3, "frameStartBytes":[B
    const/4 v4, 0x0

    invoke-interface {p0, v3, v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 102
    aget-byte v5, v3, v4

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    const/4 v6, 0x1

    aget-byte v6, v3, v6

    and-int/lit16 v6, v6, 0xff

    or-int/2addr v5, v6

    .line 103
    .local v5, "frameStart":I
    if-eq v5, p2, :cond_0

    .line 104
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 105
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v6

    sub-long v6, v0, v6

    long-to-int v2, v6

    invoke-interface {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(I)V

    .line 106
    return v4

    .line 109
    :cond_0
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v7, 0x10

    invoke-direct {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    .line 110
    .local v6, "scratch":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    iget-object v7, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-static {v3, v4, v7, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 113
    iget-object v4, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    .line 114
    const/16 v7, 0xe

    invoke-static {p0, v4, v2, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorUtil;->peekToLength(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;[BII)I

    move-result v2

    .line 115
    .local v2, "totalBytesPeeked":I
    invoke-virtual {v6, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setLimit(I)V

    .line 117
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 118
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v7

    sub-long v7, v0, v7

    long-to-int v4, v7

    invoke-interface {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(I)V

    .line 120
    invoke-static {v6, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader;->checkAndReadFrameHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;)Z

    move-result v4

    return v4
.end method

.method public static getFirstSampleNumber(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;)J
    .locals 8
    .param p0, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p1, "flacStreamMetadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 141
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 142
    const/4 v0, 0x1

    invoke-interface {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(I)V

    .line 143
    new-array v1, v0, [B

    .line 144
    .local v1, "blockingStrategyByte":[B
    const/4 v2, 0x0

    invoke-interface {p0, v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 145
    aget-byte v3, v1, v2

    and-int/2addr v3, v0

    if-ne v3, v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v2

    .line 146
    .local v0, "isBlockSizeVariable":Z
    :goto_0
    const/4 v3, 0x2

    invoke-interface {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(I)V

    .line 148
    if-eqz v0, :cond_1

    const/4 v3, 0x7

    goto :goto_1

    :cond_1
    const/4 v3, 0x6

    .line 149
    .local v3, "maxUtf8SampleNumberSize":I
    :goto_1
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    .line 150
    .local v4, "scratch":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    iget-object v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    .line 151
    invoke-static {p0, v5, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorUtil;->peekToLength(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;[BII)I

    move-result v2

    .line 152
    .local v2, "totalBytesPeeked":I
    invoke-virtual {v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setLimit(I)V

    .line 153
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 155
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;

    invoke-direct {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;-><init>()V

    .line 156
    .local v5, "sampleNumberHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;
    invoke-static {v4, p1, v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader;->checkAndReadFirstSampleNumber(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 161
    iget-wide v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;->sampleNumber:J

    return-wide v6

    .line 158
    :cond_2
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    invoke-direct {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>()V

    throw v6
.end method

.method public static readFrameBlockSizeSamplesFromKey(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)I
    .locals 2
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "blockSizeKey"    # I

    .line 173
    packed-switch p1, :pswitch_data_0

    .line 195
    const/4 v0, -0x1

    return v0

    .line 193
    :pswitch_0
    add-int/lit8 v0, p1, -0x8

    const/16 v1, 0x100

    shl-int v0, v1, v0

    return v0

    .line 184
    :pswitch_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    return v0

    .line 182
    :pswitch_2
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    return v0

    .line 180
    :pswitch_3
    add-int/lit8 v0, p1, -0x2

    const/16 v1, 0x240

    shl-int v0, v1, v0

    return v0

    .line 175
    :pswitch_4
    const/16 v0, 0xc0

    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
