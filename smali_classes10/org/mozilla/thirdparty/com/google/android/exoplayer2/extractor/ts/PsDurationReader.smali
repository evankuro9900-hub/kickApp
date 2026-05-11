.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;
.super Ljava/lang/Object;
.source "PsDurationReader.java"


# static fields
.field private static final TIMESTAMP_SEARCH_BYTES:I = 0x4e20


# instance fields
.field private durationUs:J

.field private firstScrValue:J

.field private isDurationRead:Z

.field private isFirstScrValueRead:Z

.field private isLastScrValueRead:Z

.field private lastScrValue:J

.field private final packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final scrTimestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;


# direct methods
.method constructor <init>()V
    .locals 3

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;-><init>(J)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->scrTimestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    .line 57
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->firstScrValue:J

    .line 58
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->lastScrValue:J

    .line 59
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->durationUs:J

    .line 60
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 61
    return-void
.end method

.method private static checkMarkerBits([B)Z
    .locals 4
    .param p0, "scrBytes"    # [B

    .line 221
    const/4 v0, 0x0

    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xc4

    const/16 v2, 0x44

    if-eq v1, v2, :cond_0

    .line 222
    return v0

    .line 226
    :cond_0
    const/4 v1, 0x2

    aget-byte v1, p0, v1

    const/4 v2, 0x4

    and-int/2addr v1, v2

    if-eq v1, v2, :cond_1

    .line 227
    return v0

    .line 231
    :cond_1
    aget-byte v1, p0, v2

    and-int/2addr v1, v2

    if-eq v1, v2, :cond_2

    .line 232
    return v0

    .line 235
    :cond_2
    const/4 v1, 0x5

    aget-byte v1, p0, v1

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-eq v1, v2, :cond_3

    .line 236
    return v0

    .line 240
    :cond_3
    const/16 v1, 0x8

    aget-byte v1, p0, v1

    const/4 v3, 0x3

    and-int/2addr v1, v3

    if-ne v1, v3, :cond_4

    move v0, v2

    :cond_4
    return v0
.end method

.method private finishReadDuration(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I
    .locals 2
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;

    .line 133
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->EMPTY_BYTE_ARRAY:[B

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset([B)V

    .line 134
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->isDurationRead:Z

    .line 135
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 136
    const/4 v0, 0x0

    return v0
.end method

.method private peekIntAtPosition([BI)I
    .locals 2
    .param p1, "data"    # [B
    .param p2, "position"    # I

    .line 213
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 v1, p2, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p2, 0x3

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0
.end method

.method private readFirstScrValue(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 7
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "seekPositionHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 141
    const-wide/16 v0, 0x4e20

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    .line 142
    .local v0, "bytesToSearch":I
    const/4 v1, 0x0

    .line 143
    .local v1, "searchStartPosition":I
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v2

    int-to-long v4, v1

    cmp-long v2, v2, v4

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    .line 144
    int-to-long v4, v1

    iput-wide v4, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;->position:J

    .line 145
    return v3

    .line 148
    :cond_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 149
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 150
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v4, 0x0

    invoke-interface {p1, v2, v4, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 152
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->readFirstScrValueFromBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J

    move-result-wide v5

    iput-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->firstScrValue:J

    .line 153
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->isFirstScrValueRead:Z

    .line 154
    return v4
.end method

.method private readFirstScrValueFromBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J
    .locals 8
    .param p1, "packetBuffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 158
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 159
    .local v0, "searchStartPosition":I
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    .line 160
    .local v1, "searchEndPosition":I
    move v2, v0

    .line 161
    .local v2, "searchPosition":I
    :goto_0
    add-int/lit8 v3, v1, -0x3

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    if-ge v2, v3, :cond_1

    .line 163
    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-direct {p0, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->peekIntAtPosition([BI)I

    move-result v3

    .line 164
    .local v3, "nextStartCode":I
    const/16 v6, 0x1ba

    if-ne v3, v6, :cond_0

    .line 165
    add-int/lit8 v6, v2, 0x4

    invoke-virtual {p1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 166
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->readScrValueFromPack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J

    move-result-wide v6

    .line 167
    .local v6, "scrValue":J
    cmp-long v4, v6, v4

    if-eqz v4, :cond_0

    .line 168
    return-wide v6

    .line 162
    .end local v3    # "nextStartCode":I
    .end local v6    # "scrValue":J
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 172
    .end local v2    # "searchPosition":I
    :cond_1
    return-wide v4
.end method

.method private readLastScrValue(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 10
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "seekPositionHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 177
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v0

    .line 178
    .local v0, "inputLength":J
    const-wide/16 v2, 0x4e20

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    .line 179
    .local v2, "bytesToSearch":I
    int-to-long v3, v2

    sub-long v3, v0, v3

    .line 180
    .local v3, "searchStartPosition":J
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v5

    cmp-long v5, v5, v3

    const/4 v6, 0x1

    if-eqz v5, :cond_0

    .line 181
    iput-wide v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;->position:J

    .line 182
    return v6

    .line 185
    :cond_0
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v5, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 186
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 187
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v7, 0x0

    invoke-interface {p1, v5, v7, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 189
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->readLastScrValueFromBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J

    move-result-wide v8

    iput-wide v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->lastScrValue:J

    .line 190
    iput-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->isLastScrValueRead:Z

    .line 191
    return v7
.end method

.method private readLastScrValueFromBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J
    .locals 8
    .param p1, "packetBuffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 195
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 196
    .local v0, "searchStartPosition":I
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    .line 197
    .local v1, "searchEndPosition":I
    add-int/lit8 v2, v1, -0x4

    .line 198
    .local v2, "searchPosition":I
    :goto_0
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    if-lt v2, v0, :cond_1

    .line 200
    iget-object v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-direct {p0, v5, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->peekIntAtPosition([BI)I

    move-result v5

    .line 201
    .local v5, "nextStartCode":I
    const/16 v6, 0x1ba

    if-ne v5, v6, :cond_0

    .line 202
    add-int/lit8 v6, v2, 0x4

    invoke-virtual {p1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 203
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->readScrValueFromPack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J

    move-result-wide v6

    .line 204
    .local v6, "scrValue":J
    cmp-long v3, v6, v3

    if-eqz v3, :cond_0

    .line 205
    return-wide v6

    .line 199
    .end local v5    # "nextStartCode":I
    .end local v6    # "scrValue":J
    :cond_0
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 209
    .end local v2    # "searchPosition":I
    :cond_1
    return-wide v3
.end method

.method public static readScrValueFromPack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J
    .locals 6
    .param p0, "packetBuffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 118
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 119
    .local v0, "originalPosition":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v1

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    const/16 v4, 0x9

    if-ge v1, v4, :cond_0

    .line 121
    return-wide v2

    .line 123
    :cond_0
    new-array v1, v4, [B

    .line 124
    .local v1, "scrBytes":[B
    const/4 v4, 0x0

    array-length v5, v1

    invoke-virtual {p0, v1, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 125
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 126
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->checkMarkerBits([B)Z

    move-result v4

    if-nez v4, :cond_1

    .line 127
    return-wide v2

    .line 129
    :cond_1
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->readScrValueFromPackHeader([B)J

    move-result-wide v2

    return-wide v2
.end method

.method private static readScrValueFromPackHeader([B)J
    .locals 13
    .param p0, "scrBytes"    # [B

    .line 251
    const/4 v0, 0x0

    aget-byte v1, p0, v0

    int-to-long v1, v1

    const-wide/16 v3, 0x38

    and-long/2addr v1, v3

    const/4 v3, 0x3

    shr-long/2addr v1, v3

    const/16 v4, 0x1e

    shl-long/2addr v1, v4

    aget-byte v0, p0, v0

    int-to-long v4, v0

    const-wide/16 v6, 0x3

    and-long/2addr v4, v6

    const/16 v0, 0x1c

    shl-long/2addr v4, v0

    or-long v0, v1, v4

    const/4 v2, 0x1

    aget-byte v2, p0, v2

    int-to-long v4, v2

    const-wide/16 v8, 0xff

    and-long/2addr v4, v8

    const/16 v2, 0x14

    shl-long/2addr v4, v2

    or-long/2addr v0, v4

    const/4 v2, 0x2

    aget-byte v4, p0, v2

    int-to-long v4, v4

    const-wide/16 v10, 0xf8

    and-long/2addr v4, v10

    shr-long/2addr v4, v3

    const/16 v12, 0xf

    shl-long/2addr v4, v12

    or-long/2addr v0, v4

    aget-byte v2, p0, v2

    int-to-long v4, v2

    and-long/2addr v4, v6

    const/16 v2, 0xd

    shl-long/2addr v4, v2

    or-long/2addr v0, v4

    aget-byte v2, p0, v3

    int-to-long v4, v2

    and-long/2addr v4, v8

    const/4 v2, 0x5

    shl-long/2addr v4, v2

    or-long/2addr v0, v4

    const/4 v2, 0x4

    aget-byte v2, p0, v2

    int-to-long v4, v2

    and-long/2addr v4, v10

    shr-long v2, v4, v3

    or-long/2addr v0, v2

    return-wide v0
.end method


# virtual methods
.method public getDurationUs()J
    .locals 2

    .line 110
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->durationUs:J

    return-wide v0
.end method

.method public getScrTimestampAdjuster()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    .locals 1

    .line 69
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->scrTimestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    return-object v0
.end method

.method public isDurationReadFinished()Z
    .locals 1

    .line 65
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->isDurationRead:Z

    return v0
.end method

.method public readDuration(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 6
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "seekPositionHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 89
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->isLastScrValueRead:Z

    if-nez v0, :cond_0

    .line 90
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->readLastScrValue(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result v0

    return v0

    .line 92
    :cond_0
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->lastScrValue:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    .line 93
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->finishReadDuration(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I

    move-result v0

    return v0

    .line 95
    :cond_1
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->isFirstScrValueRead:Z

    if-nez v0, :cond_2

    .line 96
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->readFirstScrValue(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result v0

    return v0

    .line 98
    :cond_2
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->firstScrValue:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_3

    .line 99
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->finishReadDuration(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I

    move-result v0

    return v0

    .line 102
    :cond_3
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->scrTimestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->firstScrValue:J

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->adjustTsTimestamp(J)J

    move-result-wide v0

    .line 103
    .local v0, "minScrPositionUs":J
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->scrTimestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->lastScrValue:J

    invoke-virtual {v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->adjustTsTimestamp(J)J

    move-result-wide v2

    .line 104
    .local v2, "maxScrPositionUs":J
    sub-long v4, v2, v0

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->durationUs:J

    .line 105
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->finishReadDuration(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I

    move-result v4

    return v4
.end method
