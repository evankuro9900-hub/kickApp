.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;
.source "VorbisReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;
    }
.end annotation


# instance fields
.field private commentHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;

.field private previousPacketBlockSize:I

.field private seenFirstAudioPacket:Z

.field private vorbisIdHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;

.field private vorbisSetup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;-><init>()V

    return-void
.end method

.method static appendNumberOfSamples(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;J)V
    .locals 6
    .param p0, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "packetSampleCount"    # J

    .line 155
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v0

    add-int/lit8 v0, v0, 0x4

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setLimit(I)V

    .line 158
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    add-int/lit8 v1, v1, -0x4

    const-wide/16 v2, 0xff

    and-long v4, p1, v2

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v0, v1

    .line 159
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    add-int/lit8 v1, v1, -0x3

    const/16 v4, 0x8

    ushr-long v4, p1, v4

    and-long/2addr v4, v2

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v0, v1

    .line 160
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    const/16 v4, 0x10

    ushr-long v4, p1, v4

    and-long/2addr v4, v2

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v0, v1

    .line 161
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/16 v4, 0x18

    ushr-long v4, p1, v4

    and-long/2addr v2, v4

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 162
    return-void
.end method

.method private static decodeBlockSize(BLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;)I
    .locals 2
    .param p0, "firstByteOfAudioPacket"    # B
    .param p1, "vorbisSetup"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;

    .line 166
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;->iLogModes:I

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->readBits(BII)I

    move-result v0

    .line 168
    .local v0, "modeNumber":I
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;->modes:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$Mode;

    aget-object v1, v1, v0

    iget-boolean v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$Mode;->blockFlag:Z

    if-nez v1, :cond_0

    .line 169
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;->idHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;->blockSize0:I

    .local v1, "currentBlockSize":I
    goto :goto_0

    .line 171
    .end local v1    # "currentBlockSize":I
    :cond_0
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;->idHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;->blockSize1:I

    .line 173
    .restart local v1    # "currentBlockSize":I
    :goto_0
    return v1
.end method

.method static readBits(BII)I
    .locals 3
    .param p0, "src"    # B
    .param p1, "length"    # I
    .param p2, "leastSignificantBitIndex"    # I

    .line 148
    shr-int v0, p0, p2

    rsub-int/lit8 v1, p1, 0x8

    const/16 v2, 0xff

    ushr-int v1, v2, v1

    and-int/2addr v0, v1

    return v0
.end method

.method public static verifyBitstreamType(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Z
    .locals 2
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 42
    const/4 v0, 0x1

    :try_start_0
    invoke-static {v0, p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->verifyVorbisHeaderCapturePattern(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Z)Z

    move-result v0
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 43
    :catch_0
    move-exception v0

    .line 44
    .local v0, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
    const/4 v1, 0x0

    return v1
.end method


# virtual methods
.method protected onSeekEnd(J)V
    .locals 2
    .param p1, "currentGranule"    # J

    .line 62
    invoke-super {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->onSeekEnd(J)V

    .line 63
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->seenFirstAudioPacket:Z

    .line 64
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->vorbisIdHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->vorbisIdHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;->blockSize0:I

    :cond_1
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->previousPacketBlockSize:I

    .line 65
    return-void
.end method

.method protected preparePayload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J
    .locals 5
    .param p1, "packet"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 70
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v1, 0x0

    aget-byte v0, v0, v1

    const/4 v2, 0x1

    and-int/2addr v0, v2

    if-ne v0, v2, :cond_0

    .line 71
    const-wide/16 v0, -0x1

    return-wide v0

    .line 75
    :cond_0
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    aget-byte v0, v0, v1

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->vorbisSetup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;

    invoke-static {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->decodeBlockSize(BLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;)I

    move-result v0

    .line 78
    .local v0, "packetBlockSize":I
    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->seenFirstAudioPacket:Z

    if-eqz v3, :cond_1

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->previousPacketBlockSize:I

    add-int/2addr v1, v0

    div-int/lit8 v1, v1, 0x4

    goto :goto_0

    .line 79
    :cond_1
    nop

    :goto_0
    nop

    .line 81
    .local v1, "samplesInPacket":I
    int-to-long v3, v1

    invoke-static {p1, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->appendNumberOfSamples(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;J)V

    .line 84
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->seenFirstAudioPacket:Z

    .line 85
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->previousPacketBlockSize:I

    .line 86
    int-to-long v2, v1

    return-wide v2
.end method

.method protected readHeaders(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;)Z
    .locals 13
    .param p1, "packet"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "position"    # J
    .param p4, "setupData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 92
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->vorbisSetup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;

    if-eqz v0, :cond_0

    .line 93
    const/4 v0, 0x0

    return v0

    .line 96
    :cond_0
    invoke-virtual/range {p0 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->readSetupHeaders(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->vorbisSetup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;

    .line 97
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->vorbisSetup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 98
    return v1

    .line 101
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v9, v0

    .line 102
    .local v9, "codecInitialisationData":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[B>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->vorbisSetup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;->idHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;->data:[B

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 103
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->vorbisSetup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;->setupHeaderData:[B

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 105
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->vorbisSetup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;->idHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;->bitrateNominal:I

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->vorbisSetup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;->idHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;

    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;->channels:I

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->vorbisSetup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;->idHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;

    iget-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;->sampleRate:J

    long-to-int v8, v2

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v2, 0x0

    const-string v3, "audio/vorbis"

    const/4 v4, 0x0

    const/4 v6, -0x1

    const/4 v10, 0x0

    invoke-static/range {v2 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    move-object/from16 v2, p4

    iput-object v0, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 109
    return v1
.end method

.method readSetupHeaders(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;
    .locals 7
    .param p1, "scratch"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->vorbisIdHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 116
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->readVorbisIdentificationHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->vorbisIdHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;

    .line 117
    return-object v1

    .line 120
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->commentHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;

    if-nez v0, :cond_1

    .line 121
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->readVorbisCommentHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->commentHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;

    .line 122
    return-object v1

    .line 126
    :cond_1
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v0

    new-array v4, v0, [B

    .line 128
    .local v4, "setupHeaderData":[B
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v0, v2, v4, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 130
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->vorbisIdHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;->channels:I

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->readVorbisModes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$Mode;

    move-result-object v5

    .line 132
    .local v5, "modes":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$Mode;
    array-length v0, v5

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->iLog(I)I

    move-result v6

    .line 134
    .local v6, "iLogModes":I
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->vorbisIdHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->commentHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;[B[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$Mode;I)V

    return-object v1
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

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->vorbisSetup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;

    .line 53
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->vorbisIdHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;

    .line 54
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->commentHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;

    .line 56
    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->previousPacketBlockSize:I

    .line 57
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;->seenFirstAudioPacket:Z

    .line 58
    return-void
.end method
