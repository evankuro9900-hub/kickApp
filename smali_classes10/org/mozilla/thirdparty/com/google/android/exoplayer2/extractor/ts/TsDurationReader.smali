.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;
.super Ljava/lang/Object;
.source "TsDurationReader.java"


# static fields
.field private static final TIMESTAMP_SEARCH_BYTES:I = 0x1b8a0


# instance fields
.field private durationUs:J

.field private firstPcrValue:J

.field private isDurationRead:Z

.field private isFirstPcrValueRead:Z

.field private isLastPcrValueRead:Z

.field private lastPcrValue:J

.field private final packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final pcrTimestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;


# direct methods
.method constructor <init>()V
    .locals 3

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;-><init>(J)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->pcrTimestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    .line 54
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->firstPcrValue:J

    .line 55
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->lastPcrValue:J

    .line 56
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->durationUs:J

    .line 57
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 58
    return-void
.end method

.method private finishReadDuration(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I
    .locals 2
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;

    .line 120
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->EMPTY_BYTE_ARRAY:[B

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset([B)V

    .line 121
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->isDurationRead:Z

    .line 122
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 123
    const/4 v0, 0x0

    return v0
.end method

.method private readFirstPcrValue(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;I)I
    .locals 7
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "seekPositionHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .param p3, "pcrPid"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 128
    const-wide/32 v0, 0x1b8a0

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    .line 129
    .local v0, "bytesToSearch":I
    const/4 v1, 0x0

    .line 130
    .local v1, "searchStartPosition":I
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v2

    int-to-long v4, v1

    cmp-long v2, v2, v4

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    .line 131
    int-to-long v4, v1

    iput-wide v4, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;->position:J

    .line 132
    return v3

    .line 135
    :cond_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 136
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 137
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v4, 0x0

    invoke-interface {p1, v2, v4, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 139
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {p0, v2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->readFirstPcrValueFromBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)J

    move-result-wide v5

    iput-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->firstPcrValue:J

    .line 140
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->isFirstPcrValueRead:Z

    .line 141
    return v4
.end method

.method private readFirstPcrValueFromBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)J
    .locals 7
    .param p1, "packetBuffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "pcrPid"    # I

    .line 145
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 146
    .local v0, "searchStartPosition":I
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    .line 147
    .local v1, "searchEndPosition":I
    move v2, v0

    .line 148
    .local v2, "searchPosition":I
    :goto_0
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    if-ge v2, v1, :cond_2

    .line 150
    iget-object v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    aget-byte v5, v5, v2

    const/16 v6, 0x47

    if-eq v5, v6, :cond_0

    .line 151
    goto :goto_1

    .line 153
    :cond_0
    invoke-static {p1, v2, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsUtil;->readPcrFromPacket(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)J

    move-result-wide v5

    .line 154
    .local v5, "pcrValue":J
    cmp-long v3, v5, v3

    if-eqz v3, :cond_1

    .line 155
    return-wide v5

    .line 149
    .end local v5    # "pcrValue":J
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 158
    .end local v2    # "searchPosition":I
    :cond_2
    return-wide v3
.end method

.method private readLastPcrValue(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;I)I
    .locals 10
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "seekPositionHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .param p3, "pcrPid"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 163
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v0

    .line 164
    .local v0, "inputLength":J
    const-wide/32 v2, 0x1b8a0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    .line 165
    .local v2, "bytesToSearch":I
    int-to-long v3, v2

    sub-long v3, v0, v3

    .line 166
    .local v3, "searchStartPosition":J
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v5

    cmp-long v5, v5, v3

    const/4 v6, 0x1

    if-eqz v5, :cond_0

    .line 167
    iput-wide v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;->position:J

    .line 168
    return v6

    .line 171
    :cond_0
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v5, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 172
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 173
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v7, 0x0

    invoke-interface {p1, v5, v7, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 175
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->packetBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {p0, v5, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->readLastPcrValueFromBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)J

    move-result-wide v8

    iput-wide v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->lastPcrValue:J

    .line 176
    iput-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->isLastPcrValueRead:Z

    .line 177
    return v7
.end method

.method private readLastPcrValueFromBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)J
    .locals 7
    .param p1, "packetBuffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "pcrPid"    # I

    .line 181
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 182
    .local v0, "searchStartPosition":I
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    .line 183
    .local v1, "searchEndPosition":I
    add-int/lit8 v2, v1, -0x1

    .line 184
    .local v2, "searchPosition":I
    :goto_0
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    if-lt v2, v0, :cond_2

    .line 186
    iget-object v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    aget-byte v5, v5, v2

    const/16 v6, 0x47

    if-eq v5, v6, :cond_0

    .line 187
    goto :goto_1

    .line 189
    :cond_0
    invoke-static {p1, v2, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsUtil;->readPcrFromPacket(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)J

    move-result-wide v5

    .line 190
    .local v5, "pcrValue":J
    cmp-long v3, v5, v3

    if-eqz v3, :cond_1

    .line 191
    return-wide v5

    .line 185
    .end local v5    # "pcrValue":J
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 194
    .end local v2    # "searchPosition":I
    :cond_2
    return-wide v3
.end method


# virtual methods
.method public getDurationUs()J
    .locals 2

    .line 108
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->durationUs:J

    return-wide v0
.end method

.method public getPcrTimestampAdjuster()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    .locals 1

    .line 116
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->pcrTimestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    return-object v0
.end method

.method public isDurationReadFinished()Z
    .locals 1

    .line 62
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->isDurationRead:Z

    return v0
.end method

.method public readDuration(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;I)I
    .locals 6
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "seekPositionHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .param p3, "pcrPid"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 82
    if-gtz p3, :cond_0

    .line 83
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->finishReadDuration(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I

    move-result v0

    return v0

    .line 85
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->isLastPcrValueRead:Z

    if-nez v0, :cond_1

    .line 86
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->readLastPcrValue(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;I)I

    move-result v0

    return v0

    .line 88
    :cond_1
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->lastPcrValue:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-nez v0, :cond_2

    .line 89
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->finishReadDuration(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I

    move-result v0

    return v0

    .line 91
    :cond_2
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->isFirstPcrValueRead:Z

    if-nez v0, :cond_3

    .line 92
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->readFirstPcrValue(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;I)I

    move-result v0

    return v0

    .line 94
    :cond_3
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->firstPcrValue:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_4

    .line 95
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->finishReadDuration(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I

    move-result v0

    return v0

    .line 98
    :cond_4
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->pcrTimestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->firstPcrValue:J

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->adjustTsTimestamp(J)J

    move-result-wide v0

    .line 99
    .local v0, "minPcrPositionUs":J
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->pcrTimestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->lastPcrValue:J

    invoke-virtual {v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->adjustTsTimestamp(J)J

    move-result-wide v2

    .line 100
    .local v2, "maxPcrPositionUs":J
    sub-long v4, v2, v0

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->durationUs:J

    .line 101
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->finishReadDuration(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I

    move-result v4

    return v4
.end method
