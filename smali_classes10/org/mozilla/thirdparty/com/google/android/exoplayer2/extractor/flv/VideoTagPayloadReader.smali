.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/TagPayloadReader;
.source "VideoTagPayloadReader.java"


# static fields
.field private static final AVC_PACKET_TYPE_AVC_NALU:I = 0x1

.field private static final AVC_PACKET_TYPE_SEQUENCE_HEADER:I = 0x0

.field private static final VIDEO_CODEC_AVC:I = 0x7

.field private static final VIDEO_FRAME_KEYFRAME:I = 0x1

.field private static final VIDEO_FRAME_VIDEO_INFO:I = 0x5


# instance fields
.field private frameType:I

.field private hasOutputFormat:Z

.field private hasOutputKeyframe:Z

.field private final nalLength:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final nalStartCode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private nalUnitLengthFieldLength:I


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;)V
    .locals 2
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 57
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/TagPayloadReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;)V

    .line 58
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->NAL_START_CODE:[B

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([B)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->nalStartCode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 59
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->nalLength:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 60
    return-void
.end method


# virtual methods
.method protected parseHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Z
    .locals 6
    .param p1, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/TagPayloadReader$UnsupportedFormatException;
        }
    .end annotation

    .line 69
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 70
    .local v0, "header":I
    shr-int/lit8 v1, v0, 0x4

    and-int/lit8 v1, v1, 0xf

    .line 71
    .local v1, "frameType":I
    and-int/lit8 v2, v0, 0xf

    .line 73
    .local v2, "videoCodec":I
    const/4 v3, 0x7

    if-ne v2, v3, :cond_1

    .line 76
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->frameType:I

    .line 77
    const/4 v3, 0x5

    if-eq v1, v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    return v3

    .line 74
    :cond_1
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/TagPayloadReader$UnsupportedFormatException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Video format not supported: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/TagPayloadReader$UnsupportedFormatException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method protected parsePayload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;J)Z
    .locals 23
    .param p1, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "timeUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 82
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v2

    .line 83
    .local v2, "packetType":I
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt24()I

    move-result v3

    .line 85
    .local v3, "compositionTimeMs":I
    int-to-long v4, v3

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    add-long v7, p2, v4

    .line 87
    .end local p2    # "timeUs":J
    .local v7, "timeUs":J
    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v2, :cond_0

    iget-boolean v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->hasOutputFormat:Z

    if-nez v6, :cond_0

    .line 88
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v9

    new-array v9, v9, [B

    invoke-direct {v6, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([B)V

    .line 89
    .local v6, "videoSequence":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    iget-object v9, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v10

    invoke-virtual {v1, v9, v5, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 90
    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;->parse(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;

    move-result-object v9

    .line 91
    .local v9, "avcConfig":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;
    iget v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;->nalUnitLengthFieldLength:I

    iput v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->nalUnitLengthFieldLength:I

    .line 93
    iget v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;->width:I

    iget v11, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;->height:I

    iget-object v12, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;->initializationData:Ljava/util/List;

    iget v13, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;->pixelWidthAspectRatio:F

    const/16 v22, 0x0

    move/from16 v17, v11

    const/4 v11, 0x0

    move-object/from16 v19, v12

    const-string/jumbo v12, "video/avc"

    move/from16 v21, v13

    const/4 v13, 0x0

    const/4 v14, -0x1

    const/4 v15, -0x1

    const/high16 v18, -0x40800000    # -1.0f

    const/16 v20, -0x1

    move/from16 v16, v10

    invoke-static/range {v11 .. v22}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createVideoSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFLjava/util/List;IFLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v10

    .line 96
    .local v10, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-interface {v11, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 97
    iput-boolean v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->hasOutputFormat:Z

    .line 98
    return v5

    .line 99
    .end local v6    # "videoSequence":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .end local v9    # "avcConfig":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;
    .end local v10    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :cond_0
    if-ne v2, v4, :cond_5

    iget-boolean v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->hasOutputFormat:Z

    if-eqz v6, :cond_5

    .line 100
    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->frameType:I

    if-ne v6, v4, :cond_1

    move v6, v4

    goto :goto_0

    :cond_1
    move v6, v5

    :goto_0
    move v13, v6

    .line 101
    .local v13, "isKeyframe":Z
    iget-boolean v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->hasOutputKeyframe:Z

    if-nez v6, :cond_2

    if-nez v13, :cond_2

    .line 102
    return v5

    .line 107
    :cond_2
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->nalLength:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v14, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    .line 108
    .local v14, "nalLengthData":[B
    aput-byte v5, v14, v5

    .line 109
    aput-byte v5, v14, v4

    .line 110
    const/4 v6, 0x2

    aput-byte v5, v14, v6

    .line 111
    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->nalUnitLengthFieldLength:I

    const/4 v9, 0x4

    rsub-int/lit8 v15, v6, 0x4

    .line 115
    .local v15, "nalUnitLengthFieldLengthDiff":I
    const/4 v6, 0x0

    move v10, v6

    .line 117
    .local v10, "bytesWritten":I
    :goto_1
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v6

    if-lez v6, :cond_3

    .line 119
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->nalLength:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    iget v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->nalUnitLengthFieldLength:I

    invoke-virtual {v1, v6, v15, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 120
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->nalLength:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v6, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 121
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->nalLength:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v6

    .line 124
    .local v6, "bytesToWrite":I
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->nalStartCode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v11, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 125
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->nalStartCode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-interface {v11, v12, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 126
    add-int/lit8 v10, v10, 0x4

    .line 129
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-interface {v11, v1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 130
    add-int/2addr v10, v6

    goto :goto_1

    .line 132
    .end local v6    # "bytesToWrite":I
    :cond_3
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 133
    if-eqz v13, :cond_4

    move v9, v4

    goto :goto_2

    :cond_4
    move v9, v5

    .line 132
    :goto_2
    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-interface/range {v6 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleMetadata(JIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V

    .line 134
    iput-boolean v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->hasOutputKeyframe:Z

    .line 135
    return v4

    .line 137
    .end local v10    # "bytesWritten":I
    .end local v13    # "isKeyframe":Z
    .end local v14    # "nalLengthData":[B
    .end local v15    # "nalUnitLengthFieldLengthDiff":I
    :cond_5
    return v5
.end method

.method public seek()V
    .locals 1

    .line 64
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/VideoTagPayloadReader;->hasOutputKeyframe:Z

    .line 65
    return-void
.end method
