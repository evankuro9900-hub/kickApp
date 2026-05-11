.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;
.super Ljava/lang/Object;
.source "FlacExtractor.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor$Flags;
    }
.end annotation


# static fields
.field private static final BUFFER_LENGTH:I = 0x8000

.field public static final FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

.field public static final FLAG_DISABLE_ID3_METADATA:I = 0x1

.field private static final SAMPLE_NUMBER_UNKNOWN:I = -0x1

.field private static final STATE_GET_FRAME_START_MARKER:I = 0x4

.field private static final STATE_GET_STREAM_MARKER_AND_INFO_BLOCK_BYTES:I = 0x1

.field private static final STATE_READ_FRAMES:I = 0x5

.field private static final STATE_READ_ID3_METADATA:I = 0x0

.field private static final STATE_READ_METADATA_BLOCKS:I = 0x3

.field private static final STATE_READ_STREAM_MARKER:I = 0x2


# instance fields
.field private binarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker;

.field private final buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private currentFrameBytesWritten:I

.field private currentFrameFirstSampleNumber:J

.field private extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

.field private flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

.field private frameStartMarker:I

.field private id3Metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

.field private final id3MetadataDisabled:Z

.field private minFrameSize:I

.field private final sampleNumberHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;

.field private state:I

.field private final streamMarkerAndInfoBlock:[B

.field private trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 53
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 118
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;-><init>(I)V

    .line 119
    return-void
.end method

.method public constructor <init>(I)V
    .locals 3
    .param p1, "flags"    # I

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    const/16 v0, 0x2a

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->streamMarkerAndInfoBlock:[B

    .line 130
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const v1, 0x8000

    new-array v1, v1, [B

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([BI)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 131
    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->id3MetadataDisabled:Z

    .line 132
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->sampleNumberHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;

    .line 133
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->state:I

    .line 134
    return-void
.end method

.method private findFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Z)J
    .locals 4
    .param p1, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "foundEndOfInput"    # Z

    .line 333
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 335
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 336
    .local v0, "frameOffset":I
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    add-int/lit8 v1, v1, -0x10

    if-gt v0, v1, :cond_1

    .line 337
    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 338
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->frameStartMarker:I

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->sampleNumberHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;

    invoke-static {p1, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader;->checkAndReadFrameHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 340
    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 341
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->sampleNumberHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;

    iget-wide v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;->sampleNumber:J

    return-wide v1

    .line 343
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 346
    :cond_1
    if-eqz p2, :cond_5

    .line 366
    :goto_1
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->minFrameSize:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_4

    .line 367
    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 370
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->frameStartMarker:I

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->sampleNumberHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;

    .line 371
    invoke-static {p1, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader;->checkAndReadFrameHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 376
    .local v1, "frameFound":Z
    goto :goto_2

    .line 373
    .end local v1    # "frameFound":Z
    :catch_0
    move-exception v1

    .line 375
    .local v1, "e":Ljava/lang/IndexOutOfBoundsException;
    const/4 v2, 0x0

    move v1, v2

    .line 377
    .local v1, "frameFound":Z
    :goto_2
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v3

    if-le v2, v3, :cond_2

    .line 380
    const/4 v1, 0x0

    .line 382
    :cond_2
    if-eqz v1, :cond_3

    .line 384
    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 385
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->sampleNumberHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;

    iget-wide v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader$SampleNumberHolder;->sampleNumber:J

    return-wide v2

    .line 387
    :cond_3
    nop

    .end local v1    # "frameFound":Z
    add-int/lit8 v0, v0, 0x1

    .line 388
    goto :goto_1

    .line 390
    :cond_4
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    goto :goto_3

    .line 392
    :cond_5
    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 395
    :goto_3
    const-wide/16 v1, -0x1

    return-wide v1
.end method

.method private getFrameStartMarker(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V
    .locals 5
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 230
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader;->getFrameStartMarker(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->frameStartMarker:I

    .line 231
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 234
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v1

    .line 235
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v3

    .line 233
    invoke-direct {p0, v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->getSeekMap(JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    move-result-object v1

    .line 232
    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V

    .line 237
    const/4 v0, 0x5

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->state:I

    .line 238
    return-void
.end method

.method private getSeekMap(JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;
    .locals 8
    .param p1, "firstFramePosition"    # J
    .param p3, "streamLength"    # J

    .line 306
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 307
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->seekTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;

    if-eqz v0, :cond_0

    .line 308
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacSeekTableSeekMap;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    invoke-direct {v0, v1, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacSeekTableSeekMap;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;J)V

    return-object v0

    .line 309
    :cond_0
    const-wide/16 v0, -0x1

    cmp-long v0, p3, v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->totalSamples:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    .line 310
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->frameStartMarker:I

    move-wide v4, p1

    move-wide v6, p3

    .end local p1    # "firstFramePosition":J
    .end local p3    # "streamLength":J
    .local v4, "firstFramePosition":J
    .local v6, "streamLength":J
    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;IJJ)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->binarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker;

    .line 313
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->binarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker;

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker;->getSeekMap()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    move-result-object p1

    return-object p1

    .line 309
    .end local v4    # "firstFramePosition":J
    .end local v6    # "streamLength":J
    .restart local p1    # "firstFramePosition":J
    .restart local p3    # "streamLength":J
    :cond_1
    move-wide v4, p1

    move-wide v6, p3

    .line 315
    .end local p1    # "firstFramePosition":J
    .end local p3    # "streamLength":J
    .restart local v4    # "firstFramePosition":J
    .restart local v6    # "streamLength":J
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$Unseekable;

    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->getDurationUs()J

    move-result-wide p2

    invoke-direct {p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$Unseekable;-><init>(J)V

    return-object p1
.end method

.method private getStreamMarkerAndInfoBlockBytes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V
    .locals 3
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 201
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->streamMarkerAndInfoBlock:[B

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->streamMarkerAndInfoBlock:[B

    array-length v1, v1

    const/4 v2, 0x0

    invoke-interface {p1, v0, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 202
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 203
    const/4 v0, 0x2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->state:I

    .line 204
    return-void
.end method

.method static synthetic lambda$static$0()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    .locals 3

    .line 53
    const/4 v0, 0x1

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    return-object v0
.end method

.method private outputSampleMetadata()V
    .locals 11

    .line 399
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->currentFrameFirstSampleNumber:J

    const-wide/32 v2, 0xf4240

    mul-long/2addr v0, v2

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    .line 402
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->sampleRate:I

    int-to-long v2, v2

    div-long v5, v0, v2

    .line 403
    .local v5, "timeUs":J
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->currentFrameBytesWritten:I

    .line 404
    const/4 v7, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-interface/range {v4 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleMetadata(JIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V

    .line 410
    return-void
.end method

.method private readFrames(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 11
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "seekPosition"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 242
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->binarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->binarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker;->isSeeking()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 247
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->binarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker;->handlePendingSeek(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result v0

    return v0

    .line 251
    :cond_0
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->currentFrameFirstSampleNumber:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 252
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    .line 253
    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader;->getFirstSampleNumber(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;)J

    move-result-wide v2

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->currentFrameFirstSampleNumber:J

    .line 254
    return v1

    .line 258
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v0

    .line 259
    .local v0, "currentLimit":I
    const/4 v4, 0x0

    .line 260
    .local v4, "foundEndOfInput":Z
    const v5, 0x8000

    if-ge v0, v5, :cond_4

    .line 261
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    sub-int/2addr v5, v0

    .line 262
    invoke-interface {p1, v6, v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->read([BII)I

    move-result v5

    .line 264
    .local v5, "bytesRead":I
    const/4 v6, -0x1

    if-ne v5, v6, :cond_2

    const/4 v7, 0x1

    goto :goto_0

    :cond_2
    move v7, v1

    :goto_0
    move v4, v7

    .line 265
    nop

    .line 267
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 265
    if-nez v4, :cond_3

    .line 266
    add-int v6, v0, v5

    invoke-virtual {v7, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setLimit(I)V

    goto :goto_1

    .line 267
    :cond_3
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v7

    if-nez v7, :cond_4

    .line 268
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->outputSampleMetadata()V

    .line 269
    return v6

    .line 274
    .end local v5    # "bytesRead":I
    :cond_4
    :goto_1
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v5

    .line 277
    .local v5, "positionBeforeFindingAFrame":I
    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->currentFrameBytesWritten:I

    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->minFrameSize:I

    if-ge v6, v7, :cond_5

    .line 278
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->minFrameSize:I

    iget v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->currentFrameBytesWritten:I

    sub-int/2addr v7, v8

    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-virtual {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 281
    :cond_5
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {p0, v6, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->findFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Z)J

    move-result-wide v6

    .line 282
    .local v6, "nextFrameFirstSampleNumber":J
    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v8

    sub-int/2addr v8, v5

    .line 283
    .local v8, "numberOfFrameBytes":I
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v9, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 284
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-interface {v9, v10, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 285
    iget v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->currentFrameBytesWritten:I

    add-int/2addr v9, v8

    iput v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->currentFrameBytesWritten:I

    .line 288
    cmp-long v2, v6, v2

    if-eqz v2, :cond_6

    .line 289
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->outputSampleMetadata()V

    .line 290
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->currentFrameBytesWritten:I

    .line 291
    iput-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->currentFrameFirstSampleNumber:J

    .line 294
    :cond_6
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v2

    const/16 v3, 0x10

    if-ge v2, v3, :cond_7

    .line 297
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 298
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v3

    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v9, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v10

    .line 297
    invoke-static {v2, v3, v9, v1, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 299
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v3

    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 302
    :cond_7
    return v1
.end method

.method private readId3Metadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V
    .locals 2
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 195
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->id3MetadataDisabled:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader;->readId3Metadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->id3Metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 196
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->state:I

    .line 197
    return-void
.end method

.method private readMetadataBlocks(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V
    .locals 6
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 212
    const/4 v0, 0x0

    .line 213
    .local v0, "isLastMetadataBlock":Z
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader$FlacStreamMetadataHolder;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader$FlacStreamMetadataHolder;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;)V

    .line 215
    .local v1, "metadataHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader$FlacStreamMetadataHolder;
    :goto_0
    if-nez v0, :cond_0

    .line 216
    invoke-static {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader;->readMetadataBlock(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader$FlacStreamMetadataHolder;)Z

    move-result v0

    .line 218
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader$FlacStreamMetadataHolder;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    goto :goto_0

    .line 221
    :cond_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->minFrameSize:I

    const/4 v3, 0x6

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->minFrameSize:I

    .line 223
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->streamMarkerAndInfoBlock:[B

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->id3Metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 224
    invoke-virtual {v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->getFormat([BLorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v3

    invoke-interface {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 226
    const/4 v2, 0x4

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->state:I

    .line 227
    return-void
.end method

.method private readStreamMarker(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V
    .locals 1
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 207
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader;->readStreamMarker(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V

    .line 208
    const/4 v0, 0x3

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->state:I

    .line 209
    return-void
.end method


# virtual methods
.method public init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;)V
    .locals 2
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 144
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 145
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->track(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 146
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->endTracks()V

    .line 147
    return-void
.end method

.method public read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 2
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "seekPosition"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 152
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->state:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    .line 171
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 169
    :pswitch_0
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->readFrames(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result v0

    return v0

    .line 166
    :pswitch_1
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->getFrameStartMarker(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V

    .line 167
    return v1

    .line 163
    :pswitch_2
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->readMetadataBlocks(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V

    .line 164
    return v1

    .line 160
    :pswitch_3
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->readStreamMarker(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V

    .line 161
    return v1

    .line 157
    :pswitch_4
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->getStreamMarkerAndInfoBlockBytes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V

    .line 158
    return v1

    .line 154
    :pswitch_5
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->readId3Metadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V

    .line 155
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public release()V
    .locals 0

    .line 190
    return-void
.end method

.method public seek(JJ)V
    .locals 4
    .param p1, "position"    # J
    .param p3, "timeUs"    # J

    .line 177
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 178
    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->state:I

    goto :goto_0

    .line 179
    :cond_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->binarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker;

    if-eqz v2, :cond_1

    .line 180
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->binarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker;

    invoke-virtual {v2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacBinarySearchSeeker;->setSeekTargetUs(J)V

    .line 182
    :cond_1
    :goto_0
    cmp-long v2, p3, v0

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    const-wide/16 v0, -0x1

    :goto_1
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->currentFrameFirstSampleNumber:J

    .line 183
    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->currentFrameBytesWritten:I

    .line 184
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset()V

    .line 185
    return-void
.end method

.method public sniff(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z
    .locals 1
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 138
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader;->peekId3Metadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 139
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader;->checkAndPeekStreamMarker(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v0

    return v0
.end method
