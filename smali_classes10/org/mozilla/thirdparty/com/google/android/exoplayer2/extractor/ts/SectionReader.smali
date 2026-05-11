.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;
.super Ljava/lang/Object;
.source "SectionReader.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;


# static fields
.field private static final DEFAULT_SECTION_BUFFER_LENGTH:I = 0x20

.field private static final MAX_SECTION_LENGTH:I = 0x1002

.field private static final SECTION_HEADER_LENGTH:I = 0x3


# instance fields
.field private bytesRead:I

.field private final reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionPayloadReader;

.field private final sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private sectionSyntaxIndicator:Z

.field private totalSectionLength:I

.field private waitingForPayloadStart:Z


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionPayloadReader;)V
    .locals 2
    .param p1, "reader"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionPayloadReader;

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionPayloadReader;

    .line 44
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 45
    return-void
.end method


# virtual methods
.method public consume(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V
    .locals 12
    .param p1, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "flags"    # I

    .line 61
    and-int/lit8 v0, p2, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 62
    .local v0, "payloadUnitStartIndicator":Z
    :goto_0
    const/4 v3, -0x1

    .line 63
    .local v3, "payloadStartPosition":I
    if-eqz v0, :cond_1

    .line 64
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v4

    .line 65
    .local v4, "payloadStartOffset":I
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v5

    add-int v3, v5, v4

    .line 68
    .end local v4    # "payloadStartOffset":I
    :cond_1
    iget-boolean v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->waitingForPayloadStart:Z

    if-eqz v4, :cond_3

    .line 69
    if-nez v0, :cond_2

    .line 70
    return-void

    .line 72
    :cond_2
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->waitingForPayloadStart:Z

    .line 73
    invoke-virtual {p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 74
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->bytesRead:I

    .line 77
    :cond_3
    :goto_1
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v4

    if-lez v4, :cond_b

    .line 78
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->bytesRead:I

    const/4 v5, 0x3

    if-ge v4, v5, :cond_7

    .line 81
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->bytesRead:I

    if-nez v4, :cond_4

    .line 82
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v4

    .line 83
    .local v4, "tableId":I
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v6

    sub-int/2addr v6, v2

    invoke-virtual {p1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 84
    const/16 v6, 0xff

    if-ne v4, v6, :cond_4

    .line 86
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->waitingForPayloadStart:Z

    .line 87
    return-void

    .line 90
    .end local v4    # "tableId":I
    :cond_4
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v4

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->bytesRead:I

    rsub-int/lit8 v6, v6, 0x3

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 91
    .local v4, "headerBytesToRead":I
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->bytesRead:I

    invoke-virtual {p1, v6, v7, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 92
    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->bytesRead:I

    add-int/2addr v6, v4

    iput v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->bytesRead:I

    .line 93
    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->bytesRead:I

    if-ne v6, v5, :cond_6

    .line 94
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v6, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 95
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v6, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 96
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v6

    .line 97
    .local v6, "secondHeaderByte":I
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v7

    .line 98
    .local v7, "thirdHeaderByte":I
    and-int/lit16 v8, v6, 0x80

    if-eqz v8, :cond_5

    move v8, v2

    goto :goto_2

    :cond_5
    move v8, v1

    :goto_2
    iput-boolean v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->sectionSyntaxIndicator:Z

    .line 99
    and-int/lit8 v8, v6, 0xf

    shl-int/lit8 v8, v8, 0x8

    or-int/2addr v8, v7

    add-int/2addr v8, v5

    iput v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->totalSectionLength:I

    .line 101
    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->capacity()I

    move-result v8

    iget v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->totalSectionLength:I

    if-ge v8, v9, :cond_6

    .line 103
    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v8, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    .line 104
    .local v8, "bytes":[B
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->totalSectionLength:I

    array-length v11, v8

    mul-int/lit8 v11, v11, 0x2

    .line 105
    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    move-result v10

    const/16 v11, 0x1002

    invoke-static {v11, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 104
    invoke-virtual {v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 106
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v9, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-static {v8, v1, v9, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 109
    .end local v4    # "headerBytesToRead":I
    .end local v6    # "secondHeaderByte":I
    .end local v7    # "thirdHeaderByte":I
    .end local v8    # "bytes":[B
    :cond_6
    goto/16 :goto_1

    .line 111
    :cond_7
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v4

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->totalSectionLength:I

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->bytesRead:I

    sub-int/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 112
    .local v4, "bodyBytesToRead":I
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->bytesRead:I

    invoke-virtual {p1, v5, v6, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 113
    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->bytesRead:I

    add-int/2addr v5, v4

    iput v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->bytesRead:I

    .line 114
    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->bytesRead:I

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->totalSectionLength:I

    if-ne v5, v6, :cond_a

    .line 115
    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->sectionSyntaxIndicator:Z

    .line 125
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 115
    if-eqz v5, :cond_9

    .line 117
    iget-object v5, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->totalSectionLength:I

    const/4 v7, -0x1

    invoke-static {v5, v1, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->crc32([BIII)I

    move-result v5

    if-eqz v5, :cond_8

    .line 119
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->waitingForPayloadStart:Z

    .line 120
    return-void

    .line 122
    :cond_8
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->totalSectionLength:I

    add-int/lit8 v6, v6, -0x4

    invoke-virtual {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    goto :goto_3

    .line 125
    :cond_9
    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->totalSectionLength:I

    invoke-virtual {v6, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 127
    :goto_3
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionPayloadReader;

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-interface {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionPayloadReader;->consume(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    .line 128
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->bytesRead:I

    .line 130
    .end local v4    # "bodyBytesToRead":I
    :cond_a
    goto/16 :goto_1

    .line 132
    :cond_b
    return-void
.end method

.method public init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;)V
    .locals 1
    .param p1, "timestampAdjuster"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    .param p2, "extractorOutput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;
    .param p3, "idGenerator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;

    .line 50
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionPayloadReader;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionPayloadReader;->init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;)V

    .line 51
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->waitingForPayloadStart:Z

    .line 52
    return-void
.end method

.method public seek()V
    .locals 1

    .line 56
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;->waitingForPayloadStart:Z

    .line 57
    return-void
.end method
