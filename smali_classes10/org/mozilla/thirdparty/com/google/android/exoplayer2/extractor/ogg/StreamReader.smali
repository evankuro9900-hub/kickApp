.class abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;
.super Ljava/lang/Object;
.source "StreamReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$UnseekableOggSeeker;
    }
.end annotation


# static fields
.field private static final STATE_END_OF_INPUT:I = 0x3

.field private static final STATE_READ_HEADERS:I = 0x0

.field private static final STATE_READ_PAYLOAD:I = 0x2

.field private static final STATE_SKIP_HEADERS:I = 0x1


# instance fields
.field private currentGranule:J

.field private extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

.field private formatSet:Z

.field private lengthOfReadPacket:J

.field private final oggPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

.field private oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

.field private payloadStartPosition:J

.field private sampleRate:I

.field private seekMapSet:Z

.field private setupData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

.field private state:I

.field private targetGranule:J

.field private trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

    .line 60
    return-void
.end method

.method private readHeaders(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I
    .locals 16
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 122
    move-object/from16 v1, p0

    const/4 v0, 0x1

    move v11, v0

    .line 123
    .local v11, "readingHeaders":Z
    :cond_0
    :goto_0
    if-eqz v11, :cond_2

    .line 124
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

    move-object/from16 v12, p1

    invoke-virtual {v0, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;->populate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 125
    const/4 v0, 0x3

    iput v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->state:I

    .line 126
    const/4 v0, -0x1

    return v0

    .line 128
    :cond_1
    invoke-interface {v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v2

    iget-wide v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->payloadStartPosition:J

    sub-long/2addr v2, v4

    iput-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->lengthOfReadPacket:J

    .line 130
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;->getPayload()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    move-result-object v0

    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->payloadStartPosition:J

    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->setupData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

    invoke-virtual {v1, v0, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->readHeaders(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;)Z

    move-result v11

    .line 131
    if-eqz v11, :cond_0

    .line 132
    invoke-interface {v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v2

    iput-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->payloadStartPosition:J

    goto :goto_0

    .line 136
    :cond_2
    move-object/from16 v12, p1

    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->setupData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    iput v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->sampleRate:I

    .line 137
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->formatSet:Z

    const/4 v2, 0x1

    if-nez v0, :cond_3

    .line 138
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->setupData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-interface {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 139
    iput-boolean v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->formatSet:Z

    .line 142
    :cond_3
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->setupData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;->oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

    const/4 v13, 0x0

    const/4 v14, 0x0

    if-eqz v0, :cond_4

    .line 143
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->setupData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;->oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

    iput-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

    goto :goto_2

    .line 144
    :cond_4
    invoke-interface {v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v3

    const-wide/16 v5, -0x1

    cmp-long v0, v3, v5

    if-nez v0, :cond_5

    .line 145
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$UnseekableOggSeeker;

    invoke-direct {v0, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$UnseekableOggSeeker;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$1;)V

    iput-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

    goto :goto_2

    .line 147
    :cond_5
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;->getPageHeader()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    move-result-object v15

    .line 148
    .local v15, "firstPayloadPageHeader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;
    iget v0, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->type:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_6

    move v10, v2

    goto :goto_1

    :cond_6
    move v10, v13

    .line 149
    .local v10, "isLastPage":Z
    :goto_1
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;

    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->payloadStartPosition:J

    .line 153
    invoke-interface {v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v4

    iget v6, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->headerSize:I

    iget v7, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->bodySize:I

    add-int/2addr v6, v7

    int-to-long v6, v6

    iget-wide v8, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->granulePosition:J

    invoke-direct/range {v0 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;JJJJZ)V

    iput-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

    .line 159
    .end local v10    # "isLastPage":Z
    .end local v15    # "firstPayloadPageHeader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;
    :goto_2
    iput-object v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->setupData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

    .line 160
    const/4 v0, 0x2

    iput v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->state:I

    .line 162
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;->trimPayload()V

    .line 163
    return v13
.end method

.method private readPayload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 19
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "seekPosition"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 168
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

    invoke-interface {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;->read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)J

    move-result-wide v2

    .line 169
    .local v2, "position":J
    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    const/4 v7, 0x1

    if-ltz v6, :cond_0

    .line 170
    move-object/from16 v6, p2

    iput-wide v2, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;->position:J

    .line 171
    return v7

    .line 172
    :cond_0
    move-object/from16 v6, p2

    const-wide/16 v8, -0x1

    cmp-long v10, v2, v8

    if-gez v10, :cond_1

    .line 173
    const-wide/16 v10, 0x2

    add-long/2addr v10, v2

    neg-long v10, v10

    invoke-virtual {v0, v10, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->onSeekEnd(J)V

    .line 175
    :cond_1
    iget-boolean v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->seekMapSet:Z

    if-nez v10, :cond_2

    .line 176
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

    invoke-interface {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;->createSeekMap()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    move-result-object v10

    .line 177
    .local v10, "seekMap":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    invoke-interface {v11, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V

    .line 178
    iput-boolean v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->seekMapSet:Z

    .line 181
    .end local v10    # "seekMap":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;
    :cond_2
    iget-wide v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->lengthOfReadPacket:J

    cmp-long v7, v10, v4

    if-gtz v7, :cond_4

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

    invoke-virtual {v7, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;->populate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_0

    .line 194
    :cond_3
    const/4 v4, 0x3

    iput v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->state:I

    .line 195
    const/4 v4, -0x1

    return v4

    .line 182
    :cond_4
    :goto_0
    iput-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->lengthOfReadPacket:J

    .line 183
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;->getPayload()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    move-result-object v7

    .line 184
    .local v7, "payload":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->preparePayload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J

    move-result-wide v10

    .line 185
    .local v10, "granulesInPacket":J
    cmp-long v4, v10, v4

    if-ltz v4, :cond_5

    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->currentGranule:J

    add-long/2addr v4, v10

    iget-wide v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->targetGranule:J

    cmp-long v4, v4, v12

    if-ltz v4, :cond_5

    .line 187
    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->currentGranule:J

    invoke-virtual {v0, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->convertGranuleToTime(J)J

    move-result-wide v13

    .line 188
    .local v13, "timeUs":J
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v5

    invoke-interface {v4, v7, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 189
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v15, 0x1

    invoke-interface/range {v12 .. v18}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleMetadata(JIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V

    .line 190
    iput-wide v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->targetGranule:J

    .line 192
    .end local v13    # "timeUs":J
    :cond_5
    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->currentGranule:J

    add-long/2addr v4, v10

    iput-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->currentGranule:J

    .line 193
    .end local v7    # "payload":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .end local v10    # "granulesInPacket":J
    nop

    .line 197
    const/4 v4, 0x0

    return v4
.end method


# virtual methods
.method protected convertGranuleToTime(J)J
    .locals 4
    .param p1, "granule"    # J

    .line 207
    const-wide/32 v0, 0xf4240

    mul-long/2addr v0, p1

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->sampleRate:I

    int-to-long v2, v2

    div-long/2addr v0, v2

    return-wide v0
.end method

.method protected convertTimeToGranule(J)J
    .locals 4
    .param p1, "timeUs"    # J

    .line 217
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->sampleRate:I

    int-to-long v0, v0

    mul-long/2addr v0, p1

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    return-wide v0
.end method

.method init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;)V
    .locals 1
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;
    .param p2, "trackOutput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 63
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 64
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 65
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->reset(Z)V

    .line 66
    return-void
.end method

.method protected onSeekEnd(J)V
    .locals 0
    .param p1, "currentGranule"    # J

    .line 246
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->currentGranule:J

    .line 247
    return-void
.end method

.method protected abstract preparePayload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J
.end method

.method final read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 2
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "seekPosition"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 106
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->state:I

    packed-switch v0, :pswitch_data_0

    .line 117
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 114
    :pswitch_0
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->readPayload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result v0

    return v0

    .line 110
    :pswitch_1
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->payloadStartPosition:J

    long-to-int v0, v0

    invoke-interface {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 111
    const/4 v0, 0x2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->state:I

    .line 112
    const/4 v0, 0x0

    return v0

    .line 108
    :pswitch_2
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->readHeaders(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I

    move-result v0

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected abstract readHeaders(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation
.end method

.method protected reset(Z)V
    .locals 4
    .param p1, "headerData"    # Z

    .line 74
    const-wide/16 v0, 0x0

    if-eqz p1, :cond_0

    .line 75
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

    invoke-direct {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;-><init>()V

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->setupData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader$SetupData;

    .line 76
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->payloadStartPosition:J

    .line 77
    const/4 v2, 0x0

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->state:I

    goto :goto_0

    .line 79
    :cond_0
    const/4 v2, 0x1

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->state:I

    .line 81
    :goto_0
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->targetGranule:J

    .line 82
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->currentGranule:J

    .line 83
    return-void
.end method

.method final seek(JJ)V
    .locals 3
    .param p1, "position"    # J
    .param p3, "timeUs"    # J

    .line 89
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPacket;->reset()V

    .line 90
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    .line 91
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->seekMapSet:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->reset(Z)V

    goto :goto_0

    .line 93
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->state:I

    if-eqz v0, :cond_1

    .line 94
    invoke-virtual {p0, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->convertTimeToGranule(J)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->targetGranule:J

    .line 95
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->oggSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->targetGranule:J

    invoke-interface {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;->startSeek(J)V

    .line 96
    const/4 v0, 0x2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;->state:I

    .line 99
    :cond_1
    :goto_0
    return-void
.end method
