.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;
.super Ljava/lang/Object;
.source "Mp3Extractor.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor$Flags;
    }
.end annotation


# static fields
.field public static final FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

.field public static final FLAG_DISABLE_ID3_METADATA:I = 0x2

.field public static final FLAG_ENABLE_CONSTANT_BITRATE_SEEKING:I = 0x1

.field private static final MAX_SNIFF_BYTES:I = 0x4000

.field private static final MAX_SYNC_BYTES:I = 0x20000

.field private static final MPEG_AUDIO_HEADER_MASK:I = -0x1f400

.field private static final REQUIRED_ID3_FRAME_PREDICATE:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;

.field private static final SCRATCH_LENGTH:I = 0xa

.field private static final SEEK_HEADER_INFO:I = 0x496e666f

.field private static final SEEK_HEADER_UNSET:I = 0x0

.field private static final SEEK_HEADER_VBRI:I = 0x56425249

.field private static final SEEK_HEADER_XING:I = 0x58696e67


# instance fields
.field private basisTimeUs:J

.field private disableSeeking:Z

.field private extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

.field private firstSamplePosition:J

.field private final flags:I

.field private final forcedFirstSampleTimestampUs:J

.field private final gaplessInfoHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;

.field private final id3Peeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Id3Peeker;

.field private metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

.field private sampleBytesRemaining:I

.field private samplesRead:J

.field private final scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private seeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;

.field private final synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

.field private synchronizedHeaderData:I

.field private trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 50
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

    .line 74
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->REQUIRED_ID3_FRAME_PREDICATE:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 124
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;-><init>(I)V

    .line 125
    return-void
.end method

.method public constructor <init>(I)V
    .locals 2
    .param p1, "flags"    # I

    .line 131
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;-><init>(IJ)V

    .line 132
    return-void
.end method

.method public constructor <init>(IJ)V
    .locals 2
    .param p1, "flags"    # I
    .param p2, "forcedFirstSampleTimestampUs"    # J

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->flags:I

    .line 141
    iput-wide p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->forcedFirstSampleTimestampUs:J

    .line 142
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 143
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    .line 144
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->gaplessInfoHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;

    .line 145
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->basisTimeUs:J

    .line 146
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Id3Peeker;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Id3Peeker;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->id3Peeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Id3Peeker;

    .line 147
    return-void
.end method

.method private getConstantBitrateSeeker(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;
    .locals 8
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 432
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-interface {p1, v0, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 433
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 434
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->populateHeader(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;)Z

    .line 435
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/ConstantBitrateSeeker;

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v3

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v5

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    invoke-direct/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/ConstantBitrateSeeker;-><init>(JJLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;)V

    return-object v2
.end method

.method private static getSeekFrameHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)I
    .locals 2
    .param p0, "frame"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "xingBase"    # I

    .line 451
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v0

    add-int/lit8 v1, p1, 0x4

    if-lt v0, v1, :cond_1

    .line 452
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 453
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 454
    .local v0, "headerData":I
    const v1, 0x58696e67

    if-eq v0, v1, :cond_0

    const v1, 0x496e666f

    if-ne v0, v1, :cond_1

    .line 455
    :cond_0
    return v0

    .line 458
    .end local v0    # "headerData":I
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v0

    const/16 v1, 0x28

    if-lt v0, v1, :cond_2

    .line 459
    const/16 v0, 0x24

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 460
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    const v1, 0x56425249

    if-ne v0, v1, :cond_2

    .line 461
    return v1

    .line 464
    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method private static headersMatch(IJ)Z
    .locals 4
    .param p0, "headerA"    # I
    .param p1, "headerB"    # J

    .line 442
    const v0, -0x1f400

    and-int/2addr v0, p0

    int-to-long v0, v0

    const-wide/32 v2, -0x1f400

    and-long/2addr v2, p1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$static$0()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    .locals 3

    .line 50
    const/4 v0, 0x1

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    return-object v0
.end method

.method static synthetic lambda$static$1(IIIII)Z
    .locals 3
    .param p0, "majorVersion"    # I
    .param p1, "id0"    # I
    .param p2, "id1"    # I
    .param p3, "id2"    # I
    .param p4, "id3"    # I

    .line 76
    const/16 v0, 0x43

    const/4 v1, 0x2

    const/16 v2, 0x4d

    if-ne p1, v0, :cond_0

    const/16 v0, 0x4f

    if-ne p2, v0, :cond_0

    if-ne p3, v2, :cond_0

    if-eq p4, v2, :cond_1

    if-eq p0, v1, :cond_1

    :cond_0
    if-ne p1, v2, :cond_2

    const/16 v0, 0x4c

    if-ne p2, v0, :cond_2

    if-ne p3, v0, :cond_2

    const/16 v0, 0x54

    if-eq p4, v0, :cond_1

    if-ne p0, v1, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static maybeHandleSeekMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/MlltSeeker;
    .locals 4
    .param p0, "metadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .param p1, "firstFramePosition"    # J

    .line 469
    if-eqz p0, :cond_1

    .line 470
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->length()I

    move-result v0

    .line 471
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_1

    .line 472
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    move-result-object v2

    .line 473
    .local v2, "entry":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;
    instance-of v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/MlltFrame;

    if-eqz v3, :cond_0

    .line 474
    move-object v3, v2

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/MlltFrame;

    invoke-static {p1, p2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/MlltSeeker;->create(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/MlltFrame;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/MlltSeeker;

    move-result-object v3

    return-object v3

    .line 471
    .end local v2    # "entry":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 478
    .end local v0    # "length":I
    .end local v1    # "i":I
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private maybeReadSeekFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;
    .locals 10
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 394
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->frameSize:I

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    move-object v7, v0

    .line 395
    .local v7, "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    iget-object v0, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->frameSize:I

    const/4 v8, 0x0

    invoke-interface {p1, v0, v8, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 396
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->version:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    .line 398
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    .line 396
    const/16 v3, 0x15

    if-eqz v0, :cond_0

    .line 397
    iget v0, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->channels:I

    if-eq v0, v1, :cond_2

    const/16 v3, 0x24

    goto :goto_0

    .line 398
    :cond_0
    iget v0, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->channels:I

    if-eq v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/16 v3, 0xd

    :cond_2
    :goto_0
    move v0, v3

    .line 399
    .local v0, "xingBase":I
    invoke-static {v7, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->getSeekFrameHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)I

    move-result v1

    .line 401
    .local v1, "seekHeader":I
    const v2, 0x58696e67

    const v9, 0x496e666f

    if-eq v1, v2, :cond_5

    if-ne v1, v9, :cond_3

    goto :goto_1

    .line 416
    :cond_3
    const v2, 0x56425249

    if-ne v1, v2, :cond_4

    .line 417
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v2

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v4

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    invoke-static/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;->create(JJLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;

    move-result-object v2

    .line 418
    .local v2, "seeker":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->frameSize:I

    invoke-interface {p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    goto :goto_2

    .line 421
    .end local v2    # "seeker":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;
    :cond_4
    const/4 v2, 0x0

    .line 422
    .restart local v2    # "seeker":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    goto :goto_2

    .line 402
    .end local v2    # "seeker":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;
    :cond_5
    :goto_1
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v2

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v4

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    invoke-static/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/XingSeeker;->create(JJLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/XingSeeker;

    move-result-object v2

    .line 403
    .restart local v2    # "seeker":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;
    if-eqz v2, :cond_6

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->gaplessInfoHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;->hasGaplessInfo()Z

    move-result v3

    if-nez v3, :cond_6

    .line 405
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 406
    add-int/lit16 v3, v0, 0x8d

    invoke-interface {p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(I)V

    .line 407
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v4, 0x3

    invoke-interface {p1, v3, v8, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 408
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v3, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 409
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->gaplessInfoHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v4

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;->setFromXingHeaderValue(I)Z

    .line 411
    :cond_6
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->frameSize:I

    invoke-interface {p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 412
    if-eqz v2, :cond_7

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;->isSeekable()Z

    move-result v3

    if-nez v3, :cond_7

    if-ne v1, v9, :cond_7

    .line 414
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->getConstantBitrateSeeker(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;

    move-result-object v3

    return-object v3

    .line 424
    :cond_7
    :goto_2
    return-object v2
.end method

.method private peekEndOfStreamOrHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z
    .locals 8
    .param p1, "extractorInput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 366
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->seeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 367
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->seeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;->getDataEndPosition()J

    move-result-wide v2

    .line 368
    .local v2, "dataEndPosition":J
    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-eqz v0, :cond_0

    .line 369
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPeekPosition()J

    move-result-wide v4

    const-wide/16 v6, 0x4

    sub-long v6, v2, v6

    cmp-long v0, v4, v6

    if-lez v0, :cond_0

    .line 370
    return v1

    .line 374
    .end local v2    # "dataEndPosition":J
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-interface {p1, v0, v2, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BIIZ)Z

    move-result v0
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    xor-int/2addr v0, v1

    return v0

    .line 376
    :catch_0
    move-exception v0

    .line 377
    .local v0, "e":Ljava/io/EOFException;
    return v1
.end method

.method private readSample(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I
    .locals 13
    .param p1, "extractorInput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 246
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->sampleBytesRemaining:I

    const/4 v1, 0x1

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-nez v0, :cond_4

    .line 247
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 248
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->peekEndOfStreamOrHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 249
    return v2

    .line 251
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 252
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 253
    .local v0, "sampleHeaderData":I
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeaderData:I

    int-to-long v4, v4

    invoke-static {v0, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->headersMatch(IJ)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 254
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->getFrameSize(I)I

    move-result v4

    if-ne v4, v2, :cond_1

    goto :goto_0

    .line 260
    :cond_1
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    invoke-static {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->populateHeader(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;)Z

    .line 261
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->basisTimeUs:J

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v4, v6

    if-nez v4, :cond_2

    .line 262
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->seeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v8

    invoke-interface {v4, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;->getTimeUs(J)J

    move-result-wide v4

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->basisTimeUs:J

    .line 263
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->forcedFirstSampleTimestampUs:J

    cmp-long v4, v4, v6

    if-eqz v4, :cond_2

    .line 264
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->seeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;

    const-wide/16 v5, 0x0

    invoke-interface {v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;->getTimeUs(J)J

    move-result-wide v4

    .line 265
    .local v4, "embeddedFirstSampleTimestampUs":J
    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->basisTimeUs:J

    iget-wide v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->forcedFirstSampleTimestampUs:J

    sub-long/2addr v8, v4

    add-long/2addr v6, v8

    iput-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->basisTimeUs:J

    .line 268
    .end local v4    # "embeddedFirstSampleTimestampUs":J
    :cond_2
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    iget v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->frameSize:I

    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->sampleBytesRemaining:I

    goto :goto_1

    .line 256
    :cond_3
    :goto_0
    invoke-interface {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 257
    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeaderData:I

    .line 258
    return v3

    .line 270
    .end local v0    # "sampleHeaderData":I
    :cond_4
    :goto_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->sampleBytesRemaining:I

    invoke-interface {v0, p1, v4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;IZ)I

    move-result v0

    .line 271
    .local v0, "bytesAppended":I
    if-ne v0, v2, :cond_5

    .line 272
    return v2

    .line 274
    :cond_5
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->sampleBytesRemaining:I

    sub-int/2addr v1, v0

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->sampleBytesRemaining:I

    .line 275
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->sampleBytesRemaining:I

    if-lez v1, :cond_6

    .line 276
    return v3

    .line 278
    :cond_6
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->basisTimeUs:J

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->samplesRead:J

    const-wide/32 v6, 0xf4240

    mul-long/2addr v4, v6

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    iget v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->sampleRate:I

    int-to-long v6, v6

    div-long/2addr v4, v6

    add-long v7, v1, v4

    .line 279
    .local v7, "timeUs":J
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    iget v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->frameSize:I

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v9, 0x1

    invoke-interface/range {v6 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleMetadata(JIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V

    .line 281
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->samplesRead:J

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    iget v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->samplesPerFrame:I

    int-to-long v4, v4

    add-long/2addr v1, v4

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->samplesRead:J

    .line 282
    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->sampleBytesRemaining:I

    .line 283
    return v3
.end method

.method private synchronize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Z)Z
    .locals 11
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "sniffing"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 288
    const/4 v0, 0x0

    .line 289
    .local v0, "validFrameCount":I
    const/4 v1, 0x0

    .line 290
    .local v1, "candidateSynchronizedHeaderData":I
    const/4 v2, 0x0

    .line 291
    .local v2, "peekedId3Bytes":I
    const/4 v3, 0x0

    .line 292
    .local v3, "searchedBytes":I
    if-eqz p2, :cond_0

    const/16 v4, 0x4000

    goto :goto_0

    :cond_0
    const/high16 v4, 0x20000

    .line 293
    .local v4, "searchLimitBytes":I
    :goto_0
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 294
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-nez v5, :cond_4

    .line 297
    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->flags:I

    and-int/lit8 v5, v5, 0x2

    if-nez v5, :cond_1

    move v5, v7

    goto :goto_1

    :cond_1
    move v5, v6

    .line 299
    .local v5, "parseAllId3Frames":Z
    :goto_1
    if-eqz v5, :cond_2

    const/4 v8, 0x0

    goto :goto_2

    :cond_2
    sget-object v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->REQUIRED_ID3_FRAME_PREDICATE:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;

    .line 300
    .local v8, "id3FramePredicate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;
    :goto_2
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->id3Peeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Id3Peeker;

    invoke-virtual {v9, p1, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Id3Peeker;->peekId3Data(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v9

    iput-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 301
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    if-eqz v9, :cond_3

    .line 302
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->gaplessInfoHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;

    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    invoke-virtual {v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;->setFromMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Z

    .line 304
    :cond_3
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPeekPosition()J

    move-result-wide v9

    long-to-int v2, v9

    .line 305
    if-nez p2, :cond_4

    .line 306
    invoke-interface {p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 310
    .end local v5    # "parseAllId3Frames":Z
    .end local v8    # "id3FramePredicate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;
    :cond_4
    :goto_3
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->peekEndOfStreamOrHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 311
    if-lez v0, :cond_5

    .line 313
    goto :goto_5

    .line 315
    :cond_5
    new-instance v5, Ljava/io/EOFException;

    invoke-direct {v5}, Ljava/io/EOFException;-><init>()V

    throw v5

    .line 317
    :cond_6
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 318
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v5

    .line 320
    .local v5, "headerData":I
    if-eqz v1, :cond_7

    int-to-long v8, v1

    .line 321
    invoke-static {v5, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->headersMatch(IJ)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 322
    :cond_7
    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->getFrameSize(I)I

    move-result v8

    move v9, v8

    .local v9, "frameSize":I
    const/4 v10, -0x1

    if-ne v8, v10, :cond_c

    .line 324
    .end local v9    # "frameSize":I
    :cond_8
    add-int/lit8 v8, v3, 0x1

    .end local v3    # "searchedBytes":I
    .local v8, "searchedBytes":I
    if-ne v3, v4, :cond_a

    .line 325
    if-eqz p2, :cond_9

    .line 328
    return v6

    .line 326
    :cond_9
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v6, "Searched too many bytes."

    invoke-direct {v3, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 330
    :cond_a
    const/4 v0, 0x0

    .line 331
    const/4 v1, 0x0

    .line 332
    if-eqz p2, :cond_b

    .line 333
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 334
    add-int v3, v2, v8

    invoke-interface {p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(I)V

    goto :goto_4

    .line 336
    :cond_b
    invoke-interface {p1, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 349
    .end local v5    # "headerData":I
    :goto_4
    move v3, v8

    goto :goto_8

    .line 340
    .end local v8    # "searchedBytes":I
    .restart local v3    # "searchedBytes":I
    .restart local v5    # "headerData":I
    .restart local v9    # "frameSize":I
    :cond_c
    add-int/lit8 v0, v0, 0x1

    .line 341
    if-ne v0, v7, :cond_d

    .line 342
    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    invoke-static {v5, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->populateHeader(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;)Z

    .line 343
    move v1, v5

    goto :goto_7

    .line 344
    :cond_d
    const/4 v8, 0x4

    if-ne v0, v8, :cond_f

    .line 345
    nop

    .line 351
    .end local v5    # "headerData":I
    .end local v9    # "frameSize":I
    :goto_5
    if-eqz p2, :cond_e

    .line 352
    add-int v5, v2, v3

    invoke-interface {p1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    goto :goto_6

    .line 354
    :cond_e
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 356
    :goto_6
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeaderData:I

    .line 357
    return v7

    .line 347
    .restart local v5    # "headerData":I
    .restart local v9    # "frameSize":I
    :cond_f
    :goto_7
    add-int/lit8 v8, v9, -0x4

    invoke-interface {p1, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(I)V

    .line 349
    .end local v5    # "headerData":I
    .end local v9    # "frameSize":I
    :goto_8
    goto :goto_3
.end method


# virtual methods
.method public disableSeeking()V
    .locals 1

    .line 240
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->disableSeeking:Z

    .line 241
    return-void
.end method

.method public init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;)V
    .locals 3
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 158
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 159
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->track(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 160
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->endTracks()V

    .line 161
    return-void
.end method

.method public read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 21
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "seekPosition"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 179
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeaderData:I

    if-nez v0, :cond_0

    .line 181
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Z)Z
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    .line 184
    goto :goto_0

    .line 182
    :catch_0
    move-exception v0

    .line 183
    .local v0, "e":Ljava/io/EOFException;
    const/4 v3, -0x1

    return v3

    .line 186
    .end local v0    # "e":Ljava/io/EOFException;
    :cond_0
    :goto_0
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->seeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;

    if-nez v0, :cond_7

    .line 189
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->maybeReadSeekFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;

    move-result-object v0

    .line 190
    .local v0, "seekFrameSeeker":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v4

    invoke-static {v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->maybeHandleSeekMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/MlltSeeker;

    move-result-object v3

    .line 192
    .local v3, "metadataSeeker":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;
    iget-boolean v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->disableSeeking:Z

    if-eqz v4, :cond_1

    .line 193
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker$UnseekableSeeker;

    invoke-direct {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker$UnseekableSeeker;-><init>()V

    iput-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->seeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;

    goto :goto_2

    .line 195
    :cond_1
    if-eqz v3, :cond_2

    .line 196
    iput-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->seeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;

    goto :goto_1

    .line 197
    :cond_2
    if-eqz v0, :cond_3

    .line 198
    iput-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->seeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;

    .line 200
    :cond_3
    :goto_1
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->seeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;

    if-eqz v4, :cond_4

    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->seeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;

    .line 201
    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;->isSeekable()Z

    move-result v4

    if-nez v4, :cond_5

    iget v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->flags:I

    and-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_5

    .line 202
    :cond_4
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->getConstantBitrateSeeker(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;

    move-result-object v4

    iput-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->seeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;

    .line 205
    :cond_5
    :goto_2
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->seeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;

    invoke-interface {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V

    .line 206
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    iget-object v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->mimeType:Ljava/lang/String;

    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    iget v11, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->channels:I

    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    iget v12, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->sampleRate:I

    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->gaplessInfoHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;

    iget v14, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;->encoderDelay:I

    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->gaplessInfoHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;

    iget v15, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;->encoderPadding:I

    .line 222
    iget v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->flags:I

    and-int/lit8 v5, v5, 0x2

    if-eqz v5, :cond_6

    const/4 v5, 0x0

    goto :goto_3

    :cond_6
    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    :goto_3
    move-object/from16 v20, v5

    .line 207
    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, -0x1

    const/16 v10, 0x1000

    const/4 v13, -0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v6 .. v20}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v5

    .line 206
    invoke-interface {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 223
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v4

    iput-wide v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->firstSamplePosition:J

    .end local v0    # "seekFrameSeeker":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;
    .end local v3    # "metadataSeeker":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;
    goto :goto_4

    .line 224
    :cond_7
    iget-wide v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->firstSamplePosition:J

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-eqz v0, :cond_8

    .line 225
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v3

    .line 226
    .local v3, "inputPosition":J
    iget-wide v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->firstSamplePosition:J

    cmp-long v0, v3, v5

    if-gez v0, :cond_9

    .line 228
    iget-wide v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->firstSamplePosition:J

    sub-long/2addr v5, v3

    long-to-int v0, v5

    invoke-interface {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    goto :goto_5

    .line 224
    .end local v3    # "inputPosition":J
    :cond_8
    :goto_4
    nop

    .line 231
    :cond_9
    :goto_5
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->readSample(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I

    move-result v0

    return v0
.end method

.method public release()V
    .locals 0

    .line 174
    return-void
.end method

.method public seek(JJ)V
    .locals 3
    .param p1, "position"    # J
    .param p3, "timeUs"    # J

    .line 165
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronizedHeaderData:I

    .line 166
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->basisTimeUs:J

    .line 167
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->samplesRead:J

    .line 168
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->sampleBytesRemaining:I

    .line 169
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

    .line 153
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;->synchronize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Z)Z

    move-result v0

    return v0
.end method
