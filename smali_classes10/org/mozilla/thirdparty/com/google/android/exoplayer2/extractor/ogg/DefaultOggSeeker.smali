.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;
.super Ljava/lang/Object;
.source "DefaultOggSeeker.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggSeeker;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker$OggSeekMap;
    }
.end annotation


# static fields
.field private static final DEFAULT_OFFSET:I = 0x7530

.field private static final MATCH_BYTE_RANGE:I = 0x186a0

.field private static final MATCH_RANGE:I = 0x11940

.field private static final STATE_IDLE:I = 0x4

.field private static final STATE_READ_LAST_PAGE:I = 0x1

.field private static final STATE_SEEK:I = 0x2

.field private static final STATE_SEEK_TO_END:I = 0x0

.field private static final STATE_SKIP:I = 0x3


# instance fields
.field private end:J

.field private endGranule:J

.field private final pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

.field private final payloadEndPosition:J

.field private final payloadStartPosition:J

.field private positionBeforeSeekToEnd:J

.field private start:J

.field private startGranule:J

.field private state:I

.field private final streamReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;

.field private targetGranule:J

.field private totalGranules:J


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;JJJJZ)V
    .locals 4
    .param p1, "streamReader"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;
    .param p2, "payloadStartPosition"    # J
    .param p4, "payloadEndPosition"    # J
    .param p6, "firstPayloadPageSize"    # J
    .param p8, "firstPayloadPageGranulePosition"    # J
    .param p10, "firstPayloadPageIsLastPage"    # Z

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    .line 74
    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    const/4 v1, 0x0

    if-ltz v0, :cond_0

    cmp-long v0, p4, p2

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 76
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->streamReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;

    .line 77
    iput-wide p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->payloadStartPosition:J

    .line 78
    iput-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->payloadEndPosition:J

    .line 79
    sub-long v2, p4, p2

    cmp-long v0, p6, v2

    if-eqz v0, :cond_2

    if-eqz p10, :cond_1

    goto :goto_1

    .line 84
    :cond_1
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->state:I

    goto :goto_2

    .line 81
    :cond_2
    :goto_1
    iput-wide p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->totalGranules:J

    .line 82
    const/4 v0, 0x4

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->state:I

    .line 86
    :goto_2
    return-void
.end method

.method static synthetic access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;

    .line 30
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->streamReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/StreamReader;

    return-object v0
.end method

.method static synthetic access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;)J
    .locals 2
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;

    .line 30
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->payloadStartPosition:J

    return-wide v0
.end method

.method static synthetic access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;)J
    .locals 2
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;

    .line 30
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->payloadEndPosition:J

    return-wide v0
.end method

.method static synthetic access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;)J
    .locals 2
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;

    .line 30
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->totalGranules:J

    return-wide v0
.end method

.method private getNextSeekPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)J
    .locals 24
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 152
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->start:J

    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->end:J

    cmp-long v2, v2, v4

    const-wide/16 v3, -0x1

    if-nez v2, :cond_0

    .line 153
    return-wide v3

    .line 156
    :cond_0
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v5

    .line 157
    .local v5, "currentPosition":J
    iget-wide v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->end:J

    invoke-direct {v0, v1, v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->skipToNextPage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;J)Z

    move-result v2

    if-nez v2, :cond_2

    .line 158
    iget-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->start:J

    cmp-long v2, v2, v5

    if-eqz v2, :cond_1

    .line 161
    iget-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->start:J

    return-wide v2

    .line 159
    :cond_1
    new-instance v2, Ljava/io/IOException;

    const-string v3, "No ogg page can be found."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 164
    :cond_2
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    const/4 v7, 0x0

    invoke-virtual {v2, v1, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->populate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Z)Z

    .line 165
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 167
    iget-wide v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->targetGranule:J

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    iget-wide v9, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->granulePosition:J

    sub-long/2addr v7, v9

    .line 168
    .local v7, "granuleDistance":J
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->headerSize:I

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    iget v9, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->bodySize:I

    add-int/2addr v2, v9

    .line 169
    .local v2, "pageSize":I
    const-wide/16 v9, 0x0

    cmp-long v11, v9, v7

    if-gtz v11, :cond_3

    const-wide/32 v11, 0x11940

    cmp-long v11, v7, v11

    if-gez v11, :cond_3

    .line 170
    return-wide v3

    .line 173
    :cond_3
    cmp-long v3, v7, v9

    if-gez v3, :cond_4

    .line 174
    iput-wide v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->end:J

    .line 175
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    iget-wide v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->granulePosition:J

    iput-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->endGranule:J

    goto :goto_0

    .line 177
    :cond_4
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v3

    int-to-long v11, v2

    add-long/2addr v3, v11

    iput-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->start:J

    .line 178
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    iget-wide v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->granulePosition:J

    iput-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->startGranule:J

    .line 181
    :goto_0
    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->end:J

    iget-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->start:J

    sub-long/2addr v3, v11

    const-wide/32 v11, 0x186a0

    cmp-long v3, v3, v11

    if-gez v3, :cond_5

    .line 182
    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->start:J

    iput-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->end:J

    .line 183
    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->start:J

    return-wide v3

    .line 186
    :cond_5
    int-to-long v3, v2

    cmp-long v9, v7, v9

    if-gtz v9, :cond_6

    const-wide/16 v12, 0x2

    goto :goto_1

    :cond_6
    const-wide/16 v12, 0x1

    :goto_1
    mul-long/2addr v3, v12

    .line 187
    .local v3, "offset":J
    nop

    .line 188
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v12

    sub-long/2addr v12, v3

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->end:J

    const-wide/16 v16, 0x1

    iget-wide v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->start:J

    sub-long/2addr v14, v10

    mul-long/2addr v14, v7

    iget-wide v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->endGranule:J

    move v11, v2

    .end local v2    # "pageSize":I
    .local v11, "pageSize":I
    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->startGranule:J

    sub-long/2addr v9, v1

    div-long/2addr v14, v9

    add-long v18, v12, v14

    .line 191
    .local v18, "nextPosition":J
    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->start:J

    iget-wide v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->end:J

    sub-long v22, v9, v16

    move-wide/from16 v20, v1

    invoke-static/range {v18 .. v23}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(JJJ)J

    move-result-wide v1

    return-wide v1
.end method

.method private skipToNextPage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;J)Z
    .locals 6
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "limit"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 241
    const-wide/16 v0, 0x3

    add-long/2addr v0, p2

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->payloadEndPosition:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    .line 242
    const/16 v0, 0x800

    new-array v0, v0, [B

    .line 243
    .local v0, "buffer":[B
    array-length v1, v0

    .line 245
    .local v1, "peekLength":I
    :goto_0
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v2

    int-to-long v4, v1

    add-long/2addr v2, v4

    cmp-long v2, v2, p2

    const/4 v3, 0x0

    if-lez v2, :cond_0

    .line 247
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v4

    sub-long v4, p2, v4

    long-to-int v1, v4

    .line 248
    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    .line 250
    return v3

    .line 253
    :cond_0
    invoke-interface {p1, v0, v3, v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BIIZ)Z

    .line 254
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    add-int/lit8 v3, v1, -0x3

    if-ge v2, v3, :cond_2

    .line 255
    aget-byte v3, v0, v2

    const/16 v4, 0x4f

    if-ne v3, v4, :cond_1

    add-int/lit8 v3, v2, 0x1

    aget-byte v3, v0, v3

    const/16 v4, 0x67

    if-ne v3, v4, :cond_1

    add-int/lit8 v3, v2, 0x2

    aget-byte v3, v0, v3

    if-ne v3, v4, :cond_1

    add-int/lit8 v3, v2, 0x3

    aget-byte v3, v0, v3

    const/16 v4, 0x53

    if-ne v3, v4, :cond_1

    .line 260
    invoke-interface {p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 261
    const/4 v3, 0x1

    return v3

    .line 254
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 265
    .end local v2    # "i":I
    :cond_2
    add-int/lit8 v2, v1, -0x3

    invoke-interface {p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    goto :goto_0
.end method

.method private skipToPageOfTargetGranule(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V
    .locals 6
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 204
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->populate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Z)Z

    .line 205
    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    iget-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->granulePosition:J

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->targetGranule:J

    cmp-long v0, v2, v4

    if-gtz v0, :cond_0

    .line 206
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->headerSize:I

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->bodySize:I

    add-int/2addr v0, v2

    invoke-interface {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 207
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v2

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->start:J

    .line 208
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    iget-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->granulePosition:J

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->startGranule:J

    .line 209
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->populate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Z)Z

    goto :goto_0

    .line 211
    :cond_0
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 212
    return-void
.end method


# virtual methods
.method public bridge synthetic createSeekMap()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;
    .locals 1

    .line 30
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->createSeekMap()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker$OggSeekMap;

    move-result-object v0

    return-object v0
.end method

.method public createSeekMap()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker$OggSeekMap;
    .locals 4

    .line 126
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->totalGranules:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker$OggSeekMap;

    invoke-direct {v0, p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker$OggSeekMap;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker$1;)V

    move-object v1, v0

    :cond_0
    return-object v1
.end method

.method public read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)J
    .locals 6
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 91
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->state:I

    const-wide/16 v1, -0x1

    const/4 v3, 0x4

    packed-switch v0, :pswitch_data_0

    .line 120
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 93
    :pswitch_0
    return-wide v1

    .line 108
    :pswitch_1
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->getNextSeekPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)J

    move-result-wide v4

    .line 109
    .local v4, "position":J
    cmp-long v0, v4, v1

    if-eqz v0, :cond_0

    .line 110
    return-wide v4

    .line 112
    :cond_0
    const/4 v0, 0x3

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->state:I

    .line 115
    .end local v4    # "position":J
    :pswitch_2
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->skipToPageOfTargetGranule(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V

    .line 116
    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->state:I

    .line 117
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->startGranule:J

    const-wide/16 v2, 0x2

    add-long/2addr v0, v2

    neg-long v0, v0

    return-wide v0

    .line 95
    :pswitch_3
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->positionBeforeSeekToEnd:J

    .line 96
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->state:I

    .line 98
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->payloadEndPosition:J

    const-wide/32 v4, 0xff1b

    sub-long/2addr v0, v4

    .line 99
    .local v0, "lastPageSearchPosition":J
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->positionBeforeSeekToEnd:J

    cmp-long v2, v0, v4

    if-lez v2, :cond_1

    .line 100
    return-wide v0

    .line 104
    .end local v0    # "lastPageSearchPosition":J
    :cond_1
    :pswitch_4
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->readGranuleOfLastPage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->totalGranules:J

    .line 105
    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->state:I

    .line 106
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->positionBeforeSeekToEnd:J

    return-wide v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_4
        :pswitch_1
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method

.method readGranuleOfLastPage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)J
    .locals 4
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 280
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->skipToNextPage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V

    .line 281
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->reset()V

    .line 282
    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->type:I

    const/4 v1, 0x4

    and-int/2addr v0, v1

    if-eq v0, v1, :cond_0

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v0

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->payloadEndPosition:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    .line 283
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->populate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Z)Z

    .line 284
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->headerSize:I

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->bodySize:I

    add-int/2addr v0, v1

    invoke-interface {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    goto :goto_0

    .line 286
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->pageHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggPageHeader;->granulePosition:J

    return-wide v0
.end method

.method skipToNextPage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V
    .locals 2
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 224
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->payloadEndPosition:J

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->skipToNextPage(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;J)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 228
    return-void

    .line 226
    :cond_0
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public startSeek(J)V
    .locals 10
    .param p1, "targetGranule"    # J

    .line 131
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->totalGranules:J

    const-wide/16 v2, 0x1

    sub-long v8, v0, v2

    const-wide/16 v6, 0x0

    move-wide v4, p1

    .end local p1    # "targetGranule":J
    .local v4, "targetGranule":J
    invoke-static/range {v4 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(JJJ)J

    move-result-wide p1

    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->targetGranule:J

    .line 132
    const/4 p1, 0x2

    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->state:I

    .line 133
    iget-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->payloadStartPosition:J

    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->start:J

    .line 134
    iget-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->payloadEndPosition:J

    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->end:J

    .line 135
    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->startGranule:J

    .line 136
    iget-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->totalGranules:J

    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/DefaultOggSeeker;->endGranule:J

    .line 137
    return-void
.end method
