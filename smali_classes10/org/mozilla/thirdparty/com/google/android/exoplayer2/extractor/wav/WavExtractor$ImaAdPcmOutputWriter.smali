.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;
.super Ljava/lang/Object;
.source "WavExtractor.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$OutputWriter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ImaAdPcmOutputWriter"
.end annotation


# static fields
.field private static final INDEX_TABLE:[I

.field private static final STEP_TABLE:[I


# instance fields
.field private final decodedData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

.field private final format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private final framesPerBlock:I

.field private final header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;

.field private final inputData:[B

.field private outputFrameCount:J

.field private pendingInputBytes:I

.field private pendingOutputBytes:I

.field private startTimeUs:J

.field private final targetSampleSizeFrames:I

.field private final trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 297
    const/16 v0, 0x10

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->INDEX_TABLE:[I

    .line 301
    const/16 v0, 0x59

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->STEP_TABLE:[I

    return-void

    nop

    :array_0
    .array-data 4
        -0x1
        -0x1
        -0x1
        -0x1
        0x2
        0x4
        0x6
        0x8
        -0x1
        -0x1
        -0x1
        -0x1
        0x2
        0x4
        0x6
        0x8
    .end array-data

    :array_1
    .array-data 4
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0x10
        0x11
        0x13
        0x15
        0x17
        0x19
        0x1c
        0x1f
        0x22
        0x25
        0x29
        0x2d
        0x32
        0x37
        0x3c
        0x42
        0x49
        0x50
        0x58
        0x61
        0x6b
        0x76
        0x82
        0x8f
        0x9d
        0xad
        0xbe
        0xd1
        0xe6
        0xfd
        0x117
        0x133
        0x151
        0x173
        0x198
        0x1c1
        0x1ee
        0x220
        0x256
        0x292
        0x2d4
        0x31c
        0x36c
        0x3c3
        0x424
        0x48e
        0x502
        0x583
        0x610
        0x6ab
        0x756
        0x812
        0x8e0
        0x9c3
        0xabd
        0xbd0
        0xcff
        0xe4c
        0xfba
        0x114c
        0x1307
        0x14ee
        0x1706
        0x1954
        0x1bdc
        0x1ea5
        0x21b6
        0x2515
        0x28ca
        0x2cdf
        0x315b
        0x364b
        0x3bb9
        0x41b2
        0x4844
        0x4f7e
        0x5771
        0x602f
        0x69ce
        0x7462
        0x7fff
    .end array-data
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;)V
    .locals 22
    .param p1, "extractorOutput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;
    .param p2, "trackOutput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    .param p3, "header"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 343
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 344
    move-object/from16 v2, p1

    iput-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 345
    move-object/from16 v3, p2

    iput-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 346
    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;

    .line 347
    iget v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->frameRateHz:I

    div-int/lit8 v4, v4, 0xa

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->targetSampleSizeFrames:I

    .line 349
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->extraData:[B

    invoke-direct {v4, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([B)V

    .line 350
    .local v4, "scratch":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLittleEndianUnsignedShort()I

    .line 351
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLittleEndianUnsignedShort()I

    move-result v6

    iput v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->framesPerBlock:I

    .line 353
    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->numChannels:I

    .line 357
    .local v6, "numChannels":I
    iget v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->blockSize:I

    mul-int/lit8 v8, v6, 0x4

    sub-int/2addr v7, v8

    mul-int/lit8 v7, v7, 0x8

    iget v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->bitsPerSample:I

    mul-int/2addr v8, v6

    div-int/2addr v7, v8

    add-int/2addr v7, v5

    .line 359
    .local v7, "expectedFramesPerBlock":I
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->framesPerBlock:I

    if-ne v5, v7, :cond_0

    .line 366
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->targetSampleSizeFrames:I

    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->framesPerBlock:I

    invoke-static {v5, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->ceilDivide(II)I

    move-result v5

    .line 367
    .local v5, "maxBlocksToDecode":I
    iget v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->blockSize:I

    mul-int/2addr v8, v5

    new-array v8, v8, [B

    iput-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->inputData:[B

    .line 368
    new-instance v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->framesPerBlock:I

    .line 370
    invoke-static {v9, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->numOutputFramesToBytes(II)I

    move-result v9

    mul-int/2addr v9, v5

    invoke-direct {v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    iput-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->decodedData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 374
    iget v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->frameRateHz:I

    iget v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->blockSize:I

    mul-int/2addr v8, v9

    mul-int/lit8 v8, v8, 0x8

    iget v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->framesPerBlock:I

    div-int v13, v8, v9

    .line 375
    .local v13, "bitrate":I
    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->targetSampleSizeFrames:I

    .line 381
    invoke-static {v8, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->numOutputFramesToBytes(II)I

    move-result v14

    iget v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->numChannels:I

    iget v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->frameRateHz:I

    .line 376
    const/4 v10, 0x0

    const-string v11, "audio/raw"

    const/4 v12, 0x0

    const/16 v17, 0x2

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move/from16 v16, v8

    invoke-static/range {v10 .. v21}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v8

    iput-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 389
    return-void

    .line 360
    .end local v5    # "maxBlocksToDecode":I
    .end local v13    # "bitrate":I
    :cond_0
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Expected frames per block: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "; got: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->framesPerBlock:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v5
.end method

.method private decode([BILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V
    .locals 3
    .param p1, "input"    # [B
    .param p2, "blockCount"    # I
    .param p3, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 478
    const/4 v0, 0x0

    .local v0, "blockIndex":I
    :goto_0
    if-ge v0, p2, :cond_1

    .line 479
    const/4 v1, 0x0

    .local v1, "channelIndex":I
    :goto_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->numChannels:I

    if-ge v1, v2, :cond_0

    .line 480
    iget-object v2, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-direct {p0, p1, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->decodeBlockForChannel([BII[B)V

    .line 479
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 478
    .end local v1    # "channelIndex":I
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 483
    .end local v0    # "blockIndex":I
    :cond_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->framesPerBlock:I

    mul-int/2addr v0, p2

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->numOutputFramesToBytes(I)I

    move-result v0

    .line 484
    .local v0, "decodedDataSize":I
    invoke-virtual {p3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 485
    return-void
.end method

.method private decodeBlockForChannel([BII[B)V
    .locals 19
    .param p1, "input"    # [B
    .param p2, "blockIndex"    # I
    .param p3, "channelIndex"    # I
    .param p4, "output"    # [B

    .line 489
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->blockSize:I

    .line 490
    .local v1, "blockSize":I
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->numChannels:I

    .line 499
    .local v2, "numChannels":I
    mul-int v3, p2, v1

    .line 500
    .local v3, "blockStartIndex":I
    mul-int/lit8 v4, p3, 0x4

    add-int/2addr v4, v3

    .line 501
    .local v4, "headerStartIndex":I
    mul-int/lit8 v5, v2, 0x4

    add-int/2addr v5, v4

    .line 502
    .local v5, "dataStartIndex":I
    div-int v6, v1, v2

    add-int/lit8 v6, v6, -0x4

    .line 506
    .local v6, "dataSizeBytes":I
    add-int/lit8 v7, v4, 0x1

    aget-byte v7, p1, v7

    and-int/lit16 v7, v7, 0xff

    shl-int/lit8 v7, v7, 0x8

    aget-byte v8, p1, v4

    and-int/lit16 v8, v8, 0xff

    or-int/2addr v7, v8

    int-to-short v7, v7

    .line 508
    .local v7, "predictedSample":I
    add-int/lit8 v8, v4, 0x2

    aget-byte v8, p1, v8

    and-int/lit16 v8, v8, 0xff

    const/16 v9, 0x58

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 509
    .local v8, "stepIndex":I
    sget-object v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->STEP_TABLE:[I

    aget v9, v9, v8

    .line 512
    .local v9, "step":I
    iget v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->framesPerBlock:I

    mul-int v10, v10, p2

    mul-int/2addr v10, v2

    add-int v10, v10, p3

    mul-int/lit8 v10, v10, 0x2

    .line 513
    .local v10, "outputIndex":I
    and-int/lit16 v11, v7, 0xff

    int-to-byte v11, v11

    aput-byte v11, p4, v10

    .line 514
    add-int/lit8 v11, v10, 0x1

    shr-int/lit8 v12, v7, 0x8

    int-to-byte v12, v12

    aput-byte v12, p4, v11

    .line 517
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_0
    mul-int/lit8 v12, v6, 0x2

    if-ge v11, v12, :cond_2

    .line 518
    div-int/lit8 v12, v11, 0x8

    .line 519
    .local v12, "dataSegmentIndex":I
    div-int/lit8 v13, v11, 0x2

    rem-int/lit8 v13, v13, 0x4

    .line 520
    .local v13, "dataSegmentOffset":I
    mul-int v14, v12, v2

    mul-int/lit8 v14, v14, 0x4

    add-int/2addr v14, v5

    add-int/2addr v14, v13

    .line 522
    .local v14, "dataIndex":I
    aget-byte v15, p1, v14

    and-int/lit16 v15, v15, 0xff

    .line 523
    .local v15, "originalSample":I
    rem-int/lit8 v16, v11, 0x2

    if-nez v16, :cond_0

    .line 524
    and-int/lit8 v15, v15, 0xf

    goto :goto_1

    .line 526
    :cond_0
    shr-int/lit8 v15, v15, 0x4

    .line 529
    :goto_1
    and-int/lit8 v16, v15, 0x7

    .line 530
    .local v16, "delta":I
    mul-int/lit8 v17, v16, 0x2

    add-int/lit8 v17, v17, 0x1

    mul-int v17, v17, v9

    shr-int/lit8 v0, v17, 0x3

    .line 532
    .local v0, "difference":I
    and-int/lit8 v17, v15, 0x8

    if-eqz v17, :cond_1

    .line 533
    neg-int v0, v0

    .line 536
    :cond_1
    add-int/2addr v7, v0

    .line 537
    move/from16 v17, v0

    .end local v0    # "difference":I
    .local v17, "difference":I
    const/16 v0, -0x8000

    move/from16 v18, v1

    .end local v1    # "blockSize":I
    .local v18, "blockSize":I
    const/16 v1, 0x7fff

    invoke-static {v7, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(III)I

    move-result v7

    .line 540
    mul-int/lit8 v0, v2, 0x2

    add-int/2addr v10, v0

    .line 541
    and-int/lit16 v0, v7, 0xff

    int-to-byte v0, v0

    aput-byte v0, p4, v10

    .line 542
    add-int/lit8 v0, v10, 0x1

    shr-int/lit8 v1, v7, 0x8

    int-to-byte v1, v1

    aput-byte v1, p4, v0

    .line 544
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->INDEX_TABLE:[I

    aget v0, v0, v15

    add-int/2addr v8, v0

    .line 545
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->STEP_TABLE:[I

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-static {v8, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(III)I

    move-result v8

    .line 546
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->STEP_TABLE:[I

    aget v9, v0, v8

    .line 517
    .end local v12    # "dataSegmentIndex":I
    .end local v13    # "dataSegmentOffset":I
    .end local v14    # "dataIndex":I
    .end local v15    # "originalSample":I
    .end local v16    # "delta":I
    .end local v17    # "difference":I
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v18

    goto :goto_0

    .line 548
    .end local v11    # "i":I
    .end local v18    # "blockSize":I
    .restart local v1    # "blockSize":I
    :cond_2
    return-void
.end method

.method private numOutputBytesToFrames(I)I
    .locals 1
    .param p1, "bytes"    # I

    .line 551
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->numChannels:I

    mul-int/lit8 v0, v0, 0x2

    div-int v0, p1, v0

    return v0
.end method

.method private numOutputFramesToBytes(I)I
    .locals 1
    .param p1, "frames"    # I

    .line 555
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->numChannels:I

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->numOutputFramesToBytes(II)I

    move-result v0

    return v0
.end method

.method private static numOutputFramesToBytes(II)I
    .locals 1
    .param p0, "frames"    # I
    .param p1, "numChannels"    # I

    .line 559
    mul-int/lit8 v0, p0, 0x2

    mul-int/2addr v0, p1

    return v0
.end method

.method private writeSampleMetadata(I)V
    .locals 11
    .param p1, "sampleFrames"    # I

    .line 459
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->startTimeUs:J

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->outputFrameCount:J

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;

    iget v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->frameRateHz:I

    int-to-long v6, v4

    .line 461
    const-wide/32 v4, 0xf4240

    invoke-static/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v2

    add-long v5, v0, v2

    .line 462
    .local v5, "timeUs":J
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->numOutputFramesToBytes(I)I

    move-result v8

    .line 463
    .local v8, "size":I
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->pendingOutputBytes:I

    sub-int v9, v0, v8

    .line 464
    .local v9, "offset":I
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    const/4 v7, 0x1

    const/4 v10, 0x0

    invoke-interface/range {v4 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleMetadata(JIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V

    .line 466
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->outputFrameCount:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->outputFrameCount:J

    .line 467
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->pendingOutputBytes:I

    sub-int/2addr v0, v8

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->pendingOutputBytes:I

    .line 468
    return-void
.end method


# virtual methods
.method public init(IJ)V
    .locals 8
    .param p1, "dataStartPosition"    # I
    .param p2, "dataEndPosition"    # J

    .line 401
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavSeekMap;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->framesPerBlock:I

    int-to-long v4, p1

    move-wide v6, p2

    .end local p2    # "dataEndPosition":J
    .local v6, "dataEndPosition":J
    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavSeekMap;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;IJJ)V

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V

    .line 403
    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-interface {p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 404
    return-void
.end method

.method public reset(J)V
    .locals 2
    .param p1, "timeUs"    # J

    .line 393
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->pendingInputBytes:I

    .line 394
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->startTimeUs:J

    .line 395
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->pendingOutputBytes:I

    .line 396
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->outputFrameCount:J

    .line 397
    return-void
.end method

.method public sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;J)Z
    .locals 8
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "bytesLeft"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 411
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->targetSampleSizeFrames:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->pendingOutputBytes:I

    .line 412
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->numOutputBytesToFrames(I)I

    move-result v1

    sub-int/2addr v0, v1

    .line 414
    .local v0, "targetFramesRemaining":I
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->framesPerBlock:I

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->ceilDivide(II)I

    move-result v1

    .line 415
    .local v1, "blocksToDecode":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->blockSize:I

    mul-int/2addr v2, v1

    .line 418
    .local v2, "targetReadBytes":I
    const-wide/16 v3, 0x0

    cmp-long v3, p2, v3

    if-nez v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 419
    .local v3, "endOfSampleData":Z
    :goto_0
    if-nez v3, :cond_2

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->pendingInputBytes:I

    if-ge v4, v2, :cond_2

    .line 420
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->pendingInputBytes:I

    sub-int v4, v2, v4

    int-to-long v4, v4

    invoke-static {v4, v5, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    .line 421
    .local v4, "bytesToRead":I
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->inputData:[B

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->pendingInputBytes:I

    invoke-interface {p1, v5, v6, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->read([BII)I

    move-result v5

    .line 422
    .local v5, "bytesAppended":I
    const/4 v6, -0x1

    if-ne v5, v6, :cond_1

    .line 423
    const/4 v3, 0x1

    goto :goto_1

    .line 425
    :cond_1
    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->pendingInputBytes:I

    add-int/2addr v6, v5

    iput v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->pendingInputBytes:I

    .line 427
    .end local v4    # "bytesToRead":I
    .end local v5    # "bytesAppended":I
    :goto_1
    goto :goto_0

    .line 429
    :cond_2
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->pendingInputBytes:I

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;

    iget v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->blockSize:I

    div-int/2addr v4, v5

    .line 430
    .local v4, "pendingBlockCount":I
    if-lez v4, :cond_3

    .line 432
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->inputData:[B

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->decodedData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {p0, v5, v4, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->decode([BILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    .line 433
    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->pendingInputBytes:I

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;

    iget v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->blockSize:I

    mul-int/2addr v6, v4

    sub-int/2addr v5, v6

    iput v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->pendingInputBytes:I

    .line 436
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->decodedData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v5

    .line 437
    .local v5, "decodedDataSize":I
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->decodedData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-interface {v6, v7, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 438
    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->pendingOutputBytes:I

    add-int/2addr v6, v5

    iput v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->pendingOutputBytes:I

    .line 441
    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->pendingOutputBytes:I

    invoke-direct {p0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->numOutputBytesToFrames(I)I

    move-result v6

    .line 442
    .local v6, "pendingOutputFrames":I
    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->targetSampleSizeFrames:I

    if-lt v6, v7, :cond_3

    .line 443
    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->targetSampleSizeFrames:I

    invoke-direct {p0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->writeSampleMetadata(I)V

    .line 448
    .end local v5    # "decodedDataSize":I
    .end local v6    # "pendingOutputFrames":I
    :cond_3
    if-eqz v3, :cond_4

    .line 449
    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->pendingOutputBytes:I

    invoke-direct {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->numOutputBytesToFrames(I)I

    move-result v5

    .line 450
    .local v5, "pendingOutputFrames":I
    if-lez v5, :cond_4

    .line 451
    invoke-direct {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$ImaAdPcmOutputWriter;->writeSampleMetadata(I)V

    .line 455
    .end local v5    # "pendingOutputFrames":I
    :cond_4
    return v3
.end method
