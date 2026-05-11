.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;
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
    name = "PassthroughOutputWriter"
.end annotation


# instance fields
.field private final extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

.field private final format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private final header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;

.field private outputFrameCount:J

.field private pendingOutputBytes:I

.field private startTimeUs:J

.field private final targetSampleSizeBytes:I

.field private final trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;Ljava/lang/String;I)V
    .locals 18
    .param p1, "extractorOutput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;
    .param p2, "trackOutput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    .param p3, "header"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;
    .param p4, "mimeType"    # Ljava/lang/String;
    .param p5, "pcmEncoding"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 214
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 215
    move-object/from16 v2, p1

    iput-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 216
    move-object/from16 v3, p2

    iput-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 217
    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;

    .line 219
    iget v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->numChannels:I

    iget v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->bitsPerSample:I

    mul-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x8

    .line 221
    .local v4, "bytesPerFrame":I
    iget v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->blockSize:I

    if-ne v5, v4, :cond_0

    .line 226
    iget v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->frameRateHz:I

    mul-int/2addr v5, v4

    div-int/lit8 v5, v5, 0xa

    .line 227
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    iput v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->targetSampleSizeBytes:I

    .line 228
    iget v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->frameRateHz:I

    mul-int/2addr v5, v4

    mul-int/lit8 v9, v5, 0x8

    iget v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->targetSampleSizeBytes:I

    iget v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->numChannels:I

    iget v12, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->frameRateHz:I

    .line 229
    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v7, p4

    move/from16 v13, p5

    invoke-static/range {v6 .. v17}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v5

    iput-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 242
    return-void

    .line 222
    :cond_0
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Expected block size: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "; got: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->blockSize:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v5
.end method


# virtual methods
.method public init(IJ)V
    .locals 8
    .param p1, "dataStartPosition"    # I
    .param p2, "dataEndPosition"    # J

    .line 253
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavSeekMap;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;

    const/4 v3, 0x1

    int-to-long v4, p1

    move-wide v6, p2

    .end local p2    # "dataEndPosition":J
    .local v6, "dataEndPosition":J
    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavSeekMap;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;IJJ)V

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V

    .line 255
    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-interface {p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 256
    return-void
.end method

.method public reset(J)V
    .locals 2
    .param p1, "timeUs"    # J

    .line 246
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->startTimeUs:J

    .line 247
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->pendingOutputBytes:I

    .line 248
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->outputFrameCount:J

    .line 249
    return-void
.end method

.method public sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;J)Z
    .locals 20
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "bytesLeft"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 262
    move-object/from16 v0, p0

    move-wide/from16 v1, p2

    .end local p2    # "bytesLeft":J
    .local v1, "bytesLeft":J
    :goto_0
    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    const/4 v6, 0x1

    if-lez v5, :cond_1

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->pendingOutputBytes:I

    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->targetSampleSizeBytes:I

    if-ge v5, v7, :cond_1

    .line 263
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->targetSampleSizeBytes:I

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->pendingOutputBytes:I

    sub-int/2addr v3, v4

    int-to-long v3, v3

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v3, v3

    .line 264
    .local v3, "bytesToRead":I
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move-object/from16 v5, p1

    invoke-interface {v4, v5, v3, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;IZ)I

    move-result v4

    .line 265
    .local v4, "bytesAppended":I
    const/4 v6, -0x1

    if-ne v4, v6, :cond_0

    .line 266
    const-wide/16 v1, 0x0

    goto :goto_1

    .line 268
    :cond_0
    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->pendingOutputBytes:I

    add-int/2addr v6, v4

    iput v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->pendingOutputBytes:I

    .line 269
    int-to-long v6, v4

    sub-long/2addr v1, v6

    .line 271
    .end local v3    # "bytesToRead":I
    .end local v4    # "bytesAppended":I
    :goto_1
    goto :goto_0

    .line 262
    :cond_1
    move-object/from16 v5, p1

    .line 276
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;

    iget v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->blockSize:I

    .line 277
    .local v7, "bytesPerFrame":I
    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->pendingOutputBytes:I

    div-int/2addr v8, v7

    .line 278
    .local v8, "pendingFrames":I
    if-lez v8, :cond_2

    .line 279
    iget-wide v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->startTimeUs:J

    iget-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->outputFrameCount:J

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;

    iget v13, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;->frameRateHz:I

    int-to-long v13, v13

    .line 281
    move-wide v15, v13

    const-wide/32 v13, 0xf4240

    invoke-static/range {v11 .. v16}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v11

    add-long v14, v9, v11

    .line 283
    .local v14, "timeUs":J
    mul-int v17, v8, v7

    .line 284
    .local v17, "size":I
    iget v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->pendingOutputBytes:I

    sub-int v18, v9, v17

    .line 285
    .local v18, "offset":I
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    const/16 v16, 0x1

    const/16 v19, 0x0

    invoke-interface/range {v13 .. v19}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleMetadata(JIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V

    .line 287
    move/from16 v9, v18

    .end local v18    # "offset":I
    .local v9, "offset":I
    iget-wide v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->outputFrameCount:J

    int-to-long v12, v8

    add-long/2addr v10, v12

    iput-wide v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->outputFrameCount:J

    .line 288
    iput v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor$PassthroughOutputWriter;->pendingOutputBytes:I

    .line 291
    .end local v9    # "offset":I
    .end local v14    # "timeUs":J
    .end local v17    # "size":I
    :cond_2
    cmp-long v3, v1, v3

    if-gtz v3, :cond_3

    goto :goto_2

    :cond_3
    const/4 v6, 0x0

    :goto_2
    return v6
.end method
