.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;
.super Ljava/lang/Object;
.source "AdtsExtractor.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor$Flags;
    }
.end annotation


# static fields
.field public static final FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

.field public static final FLAG_ENABLE_CONSTANT_BITRATE_SEEKING:I = 0x1

.field private static final MAX_PACKET_SIZE:I = 0x800

.field private static final MAX_SNIFF_BYTES:I = 0x2000

.field private static final NUM_FRAMES_FOR_AVERAGE_FRAME_SIZE:I = 0x3e8


# instance fields
.field private averageFrameSize:I

.field private extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

.field private firstFramePosition:J

.field private firstSampleTimestampUs:J

.field private final flags:I

.field private hasCalculatedAverageFrameSize:Z

.field private hasOutputSeekMap:Z

.field private final packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;

.field private final scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final scratchBits:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

.field private startedPacket:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 49
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 100
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;-><init>(I)V

    .line 101
    return-void
.end method

.method public constructor <init>(I)V
    .locals 2
    .param p1, "flags"    # I

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 109
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->flags:I

    .line 110
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;-><init>(Z)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;

    .line 111
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v1, 0x800

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 112
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->averageFrameSize:I

    .line 113
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->firstFramePosition:J

    .line 115
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 116
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;-><init>([B)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratchBits:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    .line 117
    return-void
.end method

.method private calculateAverageFrameSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V
    .locals 9
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 258
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->hasCalculatedAverageFrameSize:Z

    if-eqz v0, :cond_0

    .line 259
    return-void

    .line 261
    :cond_0
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->averageFrameSize:I

    .line 262
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 263
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_1

    .line 265
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->peekId3Header(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I

    .line 268
    :cond_1
    const/4 v1, 0x0

    .line 269
    .local v1, "numValidFrames":I
    const-wide/16 v2, 0x0

    .line 271
    .local v2, "totalValidFramesSize":J
    :goto_0
    const/4 v4, 0x1

    :try_start_0
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-interface {p1, v5, v7, v6, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BIIZ)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 273
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v5, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 274
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v5

    .line 275
    .local v5, "syncBytes":I
    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;->isAdtsSyncWord(I)Z

    move-result v6

    if-nez v6, :cond_2

    .line 278
    const/4 v1, 0x0

    .line 279
    goto :goto_1

    .line 282
    :cond_2
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v8, 0x4

    invoke-interface {p1, v6, v7, v8, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BIIZ)Z

    move-result v6

    if-nez v6, :cond_3

    .line 284
    goto :goto_1

    .line 286
    :cond_3
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratchBits:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v7, 0xe

    invoke-virtual {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->setPosition(I)V

    .line 287
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratchBits:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v7, 0xd

    invoke-virtual {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v6

    .line 289
    .local v6, "currentFrameSize":I
    const/4 v7, 0x6

    if-le v6, v7, :cond_6

    .line 293
    int-to-long v7, v6

    add-long/2addr v2, v7

    .line 294
    add-int/lit8 v1, v1, 0x1

    const/16 v7, 0x3e8

    if-ne v1, v7, :cond_4

    .line 295
    goto :goto_1

    .line 297
    :cond_4
    add-int/lit8 v7, v6, -0x6

    invoke-interface {p1, v7, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(IZ)Z

    move-result v7

    if-nez v7, :cond_5

    .line 298
    goto :goto_1

    .line 301
    .end local v5    # "syncBytes":I
    .end local v6    # "currentFrameSize":I
    :cond_5
    goto :goto_0

    .line 290
    .restart local v5    # "syncBytes":I
    .restart local v6    # "currentFrameSize":I
    :cond_6
    iput-boolean v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->hasCalculatedAverageFrameSize:Z

    .line 291
    new-instance v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v8, "Malformed ADTS stream"

    invoke-direct {v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    .end local v1    # "numValidFrames":I
    .end local v2    # "totalValidFramesSize":J
    .end local p1    # "input":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    throw v7
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    .line 307
    .end local v5    # "syncBytes":I
    .end local v6    # "currentFrameSize":I
    .restart local v1    # "numValidFrames":I
    .restart local v2    # "totalValidFramesSize":J
    .restart local p1    # "input":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    :cond_7
    :goto_1
    goto :goto_2

    .line 302
    :catch_0
    move-exception v5

    .line 308
    :goto_2
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 309
    if-lez v1, :cond_8

    .line 310
    int-to-long v5, v1

    div-long v5, v2, v5

    long-to-int v0, v5

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->averageFrameSize:I

    goto :goto_3

    .line 312
    :cond_8
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->averageFrameSize:I

    .line 314
    :goto_3
    iput-boolean v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->hasCalculatedAverageFrameSize:Z

    .line 315
    return-void
.end method

.method private static getBitrateFromFrameSize(IJ)I
    .locals 4
    .param p0, "frameSize"    # I
    .param p1, "durationUsPerFrame"    # J

    .line 330
    mul-int/lit8 v0, p0, 0x8

    int-to-long v0, v0

    const-wide/32 v2, 0xf4240

    mul-long/2addr v0, v2

    div-long/2addr v0, p1

    long-to-int v0, v0

    return v0
.end method

.method private getConstantBitrateSeekMap(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;
    .locals 10
    .param p1, "inputLength"    # J

    .line 318
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->averageFrameSize:I

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;->getSampleDurationUs()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->getBitrateFromFrameSize(IJ)I

    move-result v8

    .line 319
    .local v8, "bitrate":I
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ConstantBitrateSeekMap;

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->firstFramePosition:J

    iget v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->averageFrameSize:I

    move-wide v4, p1

    .end local p1    # "inputLength":J
    .local v4, "inputLength":J
    invoke-direct/range {v3 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ConstantBitrateSeekMap;-><init>(JJII)V

    return-object v3
.end method

.method static synthetic lambda$static$0()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    .locals 3

    .line 49
    const/4 v0, 0x1

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    return-object v0
.end method

.method private maybeOutputSeekMap(JZZ)V
    .locals 7
    .param p1, "inputLength"    # J
    .param p3, "canUseConstantBitrateSeeking"    # Z
    .param p4, "readEndOfStream"    # Z

    .line 235
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->hasOutputSeekMap:Z

    if-eqz v0, :cond_0

    .line 236
    return-void

    .line 238
    :cond_0
    const/4 v0, 0x1

    if-eqz p3, :cond_1

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->averageFrameSize:I

    if-lez v1, :cond_1

    move v1, v0

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 239
    .local v1, "useConstantBitrateSeeking":Z
    :goto_0
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v1, :cond_2

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;

    .line 240
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;->getSampleDurationUs()J

    move-result-wide v4

    cmp-long v4, v4, v2

    if-nez v4, :cond_2

    if-nez p4, :cond_2

    .line 244
    return-void

    .line 247
    :cond_2
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 248
    .local v4, "extractorOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;
    if-eqz v1, :cond_3

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;->getSampleDurationUs()J

    move-result-wide v5

    cmp-long v5, v5, v2

    if-eqz v5, :cond_3

    .line 249
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->getConstantBitrateSeekMap(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    move-result-object v2

    invoke-interface {v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V

    goto :goto_1

    .line 251
    :cond_3
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$Unseekable;

    invoke-direct {v5, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$Unseekable;-><init>(J)V

    invoke-interface {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V

    .line 253
    :goto_1
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->hasOutputSeekMap:Z

    .line 254
    return-void
.end method

.method private peekId3Header(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I
    .locals 5
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 213
    const/4 v0, 0x0

    .line 215
    .local v0, "firstFramePosition":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v2, 0x0

    const/16 v3, 0xa

    invoke-interface {p1, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 216
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 217
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v1

    const v2, 0x494433

    if-eq v1, v2, :cond_1

    .line 218
    nop

    .line 225
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 226
    invoke-interface {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(I)V

    .line 227
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->firstFramePosition:J

    const-wide/16 v3, -0x1

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    .line 228
    int-to-long v1, v0

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->firstFramePosition:J

    .line 230
    :cond_0
    return v0

    .line 220
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 221
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readSynchSafeInt()I

    move-result v1

    .line 222
    .local v1, "length":I
    add-int/lit8 v2, v1, 0xa

    add-int/2addr v0, v2

    .line 223
    invoke-interface {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(I)V

    .line 224
    .end local v1    # "length":I
    goto :goto_0
.end method


# virtual methods
.method public init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;)V
    .locals 4
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 163
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 164
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;->createTracks(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;)V

    .line 165
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->endTracks()V

    .line 166
    return-void
.end method

.method public read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 11
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "seekPosition"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 183
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v0

    .line 184
    .local v0, "inputLength":J
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->flags:I

    const/4 v3, 0x1

    and-int/2addr v2, v3

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    const-wide/16 v5, -0x1

    cmp-long v2, v0, v5

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    .line 186
    .local v2, "canUseConstantBitrateSeeking":Z
    :goto_0
    if-eqz v2, :cond_1

    .line 187
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->calculateAverageFrameSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V

    .line 190
    :cond_1
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/16 v6, 0x800

    invoke-interface {p1, v5, v4, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->read([BII)I

    move-result v5

    .line 191
    .local v5, "bytesRead":I
    const/4 v6, -0x1

    if-ne v5, v6, :cond_2

    move v7, v3

    goto :goto_1

    :cond_2
    move v7, v4

    .line 192
    .local v7, "readEndOfStream":Z
    :goto_1
    invoke-direct {p0, v0, v1, v2, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->maybeOutputSeekMap(JZZ)V

    .line 193
    if-eqz v7, :cond_3

    .line 194
    return v6

    .line 198
    :cond_3
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v6, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 199
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v6, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setLimit(I)V

    .line 201
    iget-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->startedPacket:Z

    if-nez v6, :cond_4

    .line 203
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;

    iget-wide v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->firstSampleTimestampUs:J

    const/4 v10, 0x4

    invoke-virtual {v6, v8, v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;->packetStarted(JI)V

    .line 204
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->startedPacket:Z

    .line 208
    :cond_4
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v3, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;->consume(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    .line 209
    return v4
.end method

.method public release()V
    .locals 0

    .line 178
    return-void
.end method

.method public seek(JJ)V
    .locals 1
    .param p1, "position"    # J
    .param p3, "timeUs"    # J

    .line 170
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->startedPacket:Z

    .line 171
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;->seek()V

    .line 172
    iput-wide p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->firstSampleTimestampUs:J

    .line 173
    return-void
.end method

.method public sniff(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z
    .locals 8
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 124
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->peekId3Header(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I

    move-result v0

    .line 127
    .local v0, "startPosition":I
    move v1, v0

    .line 128
    .local v1, "headerPosition":I
    const/4 v2, 0x0

    .line 129
    .local v2, "totalValidFramesSize":I
    const/4 v3, 0x0

    .line 131
    .local v3, "validFramesCount":I
    :goto_0
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-interface {p1, v4, v6, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 132
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v4, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 133
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v4

    .line 134
    .local v4, "syncBytes":I
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;->isAdtsSyncWord(I)Z

    move-result v5

    if-nez v5, :cond_1

    .line 135
    const/4 v3, 0x0

    .line 136
    const/4 v2, 0x0

    .line 137
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 138
    add-int/lit8 v1, v1, 0x1

    sub-int v5, v1, v0

    const/16 v7, 0x2000

    if-lt v5, v7, :cond_0

    .line 139
    return v6

    .line 141
    :cond_0
    invoke-interface {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(I)V

    goto :goto_1

    .line 143
    :cond_1
    add-int/lit8 v3, v3, 0x1

    const/4 v5, 0x4

    if-lt v3, v5, :cond_2

    const/16 v7, 0xbc

    if-le v2, v7, :cond_2

    .line 144
    const/4 v5, 0x1

    return v5

    .line 148
    :cond_2
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-interface {p1, v7, v6, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 149
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratchBits:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v7, 0xe

    invoke-virtual {v5, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->setPosition(I)V

    .line 150
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;->scratchBits:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v7, 0xd

    invoke-virtual {v5, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v5

    .line 152
    .local v5, "frameSize":I
    const/4 v7, 0x6

    if-gt v5, v7, :cond_3

    .line 153
    return v6

    .line 155
    :cond_3
    add-int/lit8 v6, v5, -0x6

    invoke-interface {p1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(I)V

    .line 156
    add-int/2addr v2, v5

    .line 158
    .end local v4    # "syncBytes":I
    .end local v5    # "frameSize":I
    :goto_1
    goto :goto_0
.end method
