.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader;
.super Ljava/lang/Object;
.source "WavHeaderReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "WavHeaderReader"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 153
    return-void
.end method

.method public static peek(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;
    .locals 15
    .param p0, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 47
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    .line 53
    .local v0, "scratch":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    invoke-static {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;->peek(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;

    move-result-object v2

    .line 54
    .local v2, "chunkHeader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;
    iget v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;->id:I

    const v4, 0x52494646

    const/4 v5, 0x0

    if-eq v3, v4, :cond_0

    .line 55
    return-object v5

    .line 58
    :cond_0
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v4, 0x4

    const/4 v6, 0x0

    invoke-interface {p0, v3, v6, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 59
    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 60
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v3

    .line 61
    .local v3, "riffFormat":I
    const v4, 0x57415645

    if-eq v3, v4, :cond_1

    .line 62
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unsupported RIFF format: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "WavHeaderReader"

    invoke-static {v4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    return-object v5

    .line 67
    :cond_1
    invoke-static {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;->peek(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;

    move-result-object v2

    .line 68
    :goto_0
    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;->id:I

    const v5, 0x666d7420

    if-eq v4, v5, :cond_2

    .line 69
    iget-wide v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;->size:J

    long-to-int v4, v4

    invoke-interface {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(I)V

    .line 70
    invoke-static {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;->peek(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;

    move-result-object v2

    goto :goto_0

    .line 73
    :cond_2
    iget-wide v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;->size:J

    const-wide/16 v7, 0x10

    cmp-long v4, v4, v7

    if-ltz v4, :cond_3

    const/4 v4, 0x1

    goto :goto_1

    :cond_3
    move v4, v6

    :goto_1
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 74
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-interface {p0, v4, v6, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 75
    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 76
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLittleEndianUnsignedShort()I

    move-result v8

    .line 77
    .local v8, "audioFormatType":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLittleEndianUnsignedShort()I

    move-result v9

    .line 78
    .local v9, "numChannels":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLittleEndianUnsignedIntToInt()I

    move-result v10

    .line 79
    .local v10, "frameRateHz":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLittleEndianUnsignedIntToInt()I

    move-result v11

    .line 80
    .local v11, "averageBytesPerSecond":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLittleEndianUnsignedShort()I

    move-result v12

    .line 81
    .local v12, "blockSize":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLittleEndianUnsignedShort()I

    move-result v13

    .line 83
    .local v13, "bitsPerSample":I
    iget-wide v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;->size:J

    long-to-int v4, v4

    sub-int/2addr v4, v1

    .line 85
    .local v4, "bytesLeft":I
    if-lez v4, :cond_4

    .line 86
    new-array v1, v4, [B

    .line 87
    .local v1, "extraData":[B
    invoke-interface {p0, v1, v6, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    move-object v14, v1

    goto :goto_2

    .line 89
    .end local v1    # "extraData":[B
    :cond_4
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->EMPTY_BYTE_ARRAY:[B

    move-object v14, v1

    .line 92
    .local v14, "extraData":[B
    :goto_2
    new-instance v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;

    invoke-direct/range {v7 .. v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeader;-><init>(IIIIII[B)V

    return-object v7
.end method

.method public static skipToData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Landroid/util/Pair;
    .locals 12
    .param p0, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 115
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 120
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    .line 122
    .local v0, "scratch":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    invoke-static {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;->peek(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;

    move-result-object v2

    .line 123
    .local v2, "chunkHeader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;
    :goto_0
    iget v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;->id:I

    const v4, 0x64617461

    const-string v5, "WavHeaderReader"

    if-eq v3, v4, :cond_3

    .line 124
    iget v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;->id:I

    const v4, 0x52494646

    if-eq v3, v4, :cond_0

    iget v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;->id:I

    const v6, 0x666d7420

    if-eq v3, v6, :cond_0

    .line 125
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Ignoring unknown WAV chunk: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v6, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;->id:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    :cond_0
    const-wide/16 v5, 0x8

    iget-wide v7, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;->size:J

    add-long/2addr v7, v5

    .line 129
    .local v7, "bytesToSkip":J
    iget v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;->id:I

    if-ne v3, v4, :cond_1

    .line 130
    const-wide/16 v7, 0xc

    .line 132
    :cond_1
    const-wide/32 v3, 0x7fffffff

    cmp-long v3, v7, v3

    if-gtz v3, :cond_2

    .line 135
    long-to-int v3, v7

    invoke-interface {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 136
    invoke-static {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;->peek(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;

    move-result-object v2

    .line 137
    .end local v7    # "bytesToSkip":J
    goto :goto_0

    .line 133
    .restart local v7    # "bytesToSkip":J
    :cond_2
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Chunk is too large (~2GB+) to skip; id: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;->id:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 139
    .end local v7    # "bytesToSkip":J
    :cond_3
    invoke-interface {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 141
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v3

    .line 142
    .local v3, "dataStartPosition":J
    iget-wide v6, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavHeaderReader$ChunkHeader;->size:J

    add-long/2addr v6, v3

    .line 143
    .local v6, "dataEndPosition":J
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v8

    .line 144
    .local v8, "inputLength":J
    const-wide/16 v10, -0x1

    cmp-long v1, v8, v10

    if-eqz v1, :cond_4

    cmp-long v1, v6, v8

    if-lez v1, :cond_4

    .line 145
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Data exceeds input length: "

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v10, ", "

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    move-wide v6, v8

    .line 148
    :cond_4
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    return-object v1
.end method
