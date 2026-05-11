.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;
.source "FlacReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;
    }
.end annotation


# static fields
.field private static final AUDIO_PACKET_TYPE:B = -0x1t

.field private static final FRAME_HEADER_SAMPLE_NUMBER_OFFSET:I = 0x4


# instance fields
.field private flacOggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;

.field private streamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;

    .line 34
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;->streamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    return-object v0
.end method

.method private getFlacFrameBlockSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I
    .locals 3
    .param p1, "packet"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 92
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v1, 0x2

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x4

    shr-int/2addr v0, v1

    .line 93
    .local v0, "blockSizeKey":I
    const/4 v2, 0x6

    if-eq v0, v2, :cond_0

    const/4 v2, 0x7

    if-ne v0, v2, :cond_1

    .line 95
    :cond_0
    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 96
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUtf8EncodedLong()J

    .line 98
    :cond_1
    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacFrameReader;->readFrameBlockSizeSamplesFromKey(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)I

    move-result v1

    .line 99
    .local v1, "result":I
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 100
    return v1
.end method

.method private static isAudioPacket([B)Z
    .locals 3
    .param p0, "data"    # [B

    .line 58
    const/4 v0, 0x0

    aget-byte v1, p0, v0

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public static verifyBitstreamType(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Z
    .locals 4
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 44
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v0

    const/4 v1, 0x5

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    const/16 v1, 0x7f

    if-ne v0, v1, :cond_0

    .line 45
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v0

    const-wide/32 v2, 0x464c4143

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 44
    :goto_0
    return v0
.end method


# virtual methods
.method protected preparePayload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J
    .locals 2
    .param p1, "packet"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 63
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;->isAudioPacket([B)Z

    move-result v0

    if-nez v0, :cond_0

    .line 64
    const-wide/16 v0, -0x1

    return-wide v0

    .line 66
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;->getFlacFrameBlockSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method protected readHeaders(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;)Z
    .locals 4
    .param p1, "packet"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "position"    # J
    .param p4, "setupData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

    .line 71
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    .line 72
    .local v0, "data":[B
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;->streamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    if-nez v1, :cond_0

    .line 73
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    const/16 v2, 0x11

    invoke-direct {v1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;-><init>([BI)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;->streamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    .line 74
    const/16 v1, 0x9

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v2

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    .line 75
    .local v1, "metadata":[B
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;->streamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->getFormat([BLorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v2

    iput-object v2, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 76
    .end local v1    # "metadata":[B
    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    aget-byte v2, v0, v1

    and-int/lit8 v2, v2, 0x7f

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1

    .line 77
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;

    invoke-direct {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;->flacOggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;

    .line 78
    nop

    .line 79
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader;->readSeekTableMetadataBlock(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;

    move-result-object v1

    .line 80
    .local v1, "seekTable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;->streamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->copyWithSeekTable(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;->streamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    .end local v1    # "seekTable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;
    goto :goto_0

    .line 81
    :cond_1
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;->isAudioPacket([B)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 82
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;->flacOggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;

    if-eqz v2, :cond_2

    .line 83
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;->flacOggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;

    invoke-virtual {v2, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;->setFirstFrameOffset(J)V

    .line 84
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;->flacOggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;

    iput-object v2, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;->oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

    .line 86
    :cond_2
    return v1

    .line 81
    :cond_3
    :goto_0
    nop

    .line 88
    :goto_1
    const/4 v1, 0x1

    return v1
.end method

.method protected reset(Z)V
    .locals 1
    .param p1, "headerData"    # Z

    .line 50
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->reset(Z)V

    .line 51
    if-eqz p1, :cond_0

    .line 52
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;->streamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    .line 53
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader;->flacOggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/FlacReader$FlacOggSeeker;

    .line 55
    :cond_0
    return-void
.end method
