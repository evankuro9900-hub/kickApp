.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;
.super Ljava/lang/Object;
.source "DefaultEbmlReader.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlReader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader$MasterElement;
    }
.end annotation


# static fields
.field private static final ELEMENT_STATE_READ_CONTENT:I = 0x2

.field private static final ELEMENT_STATE_READ_CONTENT_SIZE:I = 0x1

.field private static final ELEMENT_STATE_READ_ID:I = 0x0

.field private static final MAX_ID_BYTES:I = 0x4

.field private static final MAX_INTEGER_ELEMENT_SIZE_BYTES:I = 0x8

.field private static final MAX_LENGTH_BYTES:I = 0x8

.field private static final VALID_FLOAT32_ELEMENT_SIZE_BYTES:I = 0x4

.field private static final VALID_FLOAT64_ELEMENT_SIZE_BYTES:I = 0x8


# instance fields
.field private elementContentSize:J

.field private elementId:I

.field private elementState:I

.field private final masterElementsStack:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader$MasterElement;",
            ">;"
        }
    .end annotation
.end field

.field private processor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;

.field private final scratch:[B

.field private final varintReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    const/16 v0, 0x8

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->scratch:[B

    .line 62
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->masterElementsStack:Ljava/util/ArrayDeque;

    .line 63
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->varintReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;

    .line 64
    return-void
.end method

.method private maybeResyncToNextLevel1Element(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)J
    .locals 4
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 164
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 166
    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->scratch:[B

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-interface {p1, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 167
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->scratch:[B

    aget-byte v0, v0, v1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;->parseUnsignedVarintLength(I)I

    move-result v0

    .line 168
    .local v0, "varintLength":I
    const/4 v3, -0x1

    if-eq v0, v3, :cond_0

    if-gt v0, v2, :cond_0

    .line 169
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->scratch:[B

    invoke-static {v2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;->assembleVarint([BIZ)J

    move-result-wide v1

    long-to-int v1, v1

    .line 170
    .local v1, "potentialId":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->processor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;

    invoke-interface {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;->isLevel1Element(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 171
    invoke-interface {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 172
    int-to-long v2, v1

    return-wide v2

    .line 175
    .end local v1    # "potentialId":I
    :cond_0
    const/4 v1, 0x1

    invoke-interface {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 176
    .end local v0    # "varintLength":I
    goto :goto_0
.end method

.method private readFloat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)D
    .locals 4
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "byteLength"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 209
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->readInteger(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)J

    move-result-wide v0

    .line 211
    .local v0, "integerValue":J
    const/4 v2, 0x4

    if-ne p2, v2, :cond_0

    .line 212
    long-to-int v2, v0

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    float-to-double v2, v2

    .local v2, "floatValue":D
    goto :goto_0

    .line 214
    .end local v2    # "floatValue":D
    :cond_0
    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v2

    .line 216
    .restart local v2    # "floatValue":D
    :goto_0
    return-wide v2
.end method

.method private readInteger(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)J
    .locals 7
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "byteLength"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 190
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->scratch:[B

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 191
    const-wide/16 v0, 0x0

    .line 192
    .local v0, "value":J
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_0

    .line 193
    const/16 v3, 0x8

    shl-long v3, v0, v3

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->scratch:[B

    aget-byte v5, v5, v2

    and-int/lit16 v5, v5, 0xff

    int-to-long v5, v5

    or-long v0, v3, v5

    .line 192
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 195
    .end local v2    # "i":I
    :cond_0
    return-wide v0
.end method

.method private readString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)Ljava/lang/String;
    .locals 4
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "byteLength"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 231
    if-nez p2, :cond_0

    .line 232
    const-string v0, ""

    return-object v0

    .line 234
    :cond_0
    new-array v0, p2, [B

    .line 235
    .local v0, "stringBytes":[B
    const/4 v1, 0x0

    invoke-interface {p1, v0, v1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 237
    move v2, p2

    .line 238
    .local v2, "trimmedLength":I
    :goto_0
    if-lez v2, :cond_1

    add-int/lit8 v3, v2, -0x1

    aget-byte v3, v0, v3

    if-nez v3, :cond_1

    .line 239
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 241
    :cond_1
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v0, v1, v2}, Ljava/lang/String;-><init>([BII)V

    return-object v3
.end method


# virtual methods
.method public init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;)V
    .locals 0
    .param p1, "processor"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;

    .line 68
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->processor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;

    .line 69
    return-void
.end method

.method public read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z
    .locals 11
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->processor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->masterElementsStack:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 83
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v2

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->masterElementsStack:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader$MasterElement;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader$MasterElement;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader$MasterElement;)J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-ltz v0, :cond_0

    .line 84
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->processor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->masterElementsStack:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader$MasterElement;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader$MasterElement;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader$MasterElement;)I

    move-result v2

    invoke-interface {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;->endMasterElement(I)V

    .line 85
    return v1

    .line 88
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementState:I

    const/4 v2, 0x0

    if-nez v0, :cond_3

    .line 89
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->varintReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;

    const/4 v3, 0x4

    invoke-virtual {v0, p1, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;->readUnsignedVarint(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;ZZI)J

    move-result-wide v3

    .line 90
    .local v3, "result":J
    const-wide/16 v5, -0x2

    cmp-long v0, v3, v5

    if-nez v0, :cond_1

    .line 91
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->maybeResyncToNextLevel1Element(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)J

    move-result-wide v3

    .line 93
    :cond_1
    const-wide/16 v5, -0x1

    cmp-long v0, v3, v5

    if-nez v0, :cond_2

    .line 94
    return v2

    .line 97
    :cond_2
    long-to-int v0, v3

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementId:I

    .line 98
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementState:I

    .line 101
    .end local v3    # "result":J
    :cond_3
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementState:I

    if-ne v0, v1, :cond_4

    .line 102
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->varintReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;

    const/16 v3, 0x8

    invoke-virtual {v0, p1, v2, v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;->readUnsignedVarint(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;ZZI)J

    move-result-wide v3

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementContentSize:J

    .line 103
    const/4 v0, 0x2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementState:I

    .line 106
    :cond_4
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->processor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementId:I

    invoke-interface {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;->getElementType(I)I

    move-result v0

    .line 107
    .local v0, "type":I
    const-wide/16 v3, 0x8

    packed-switch v0, :pswitch_data_0

    .line 146
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid element type "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 123
    :pswitch_0
    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementContentSize:J

    const-wide/16 v7, 0x4

    cmp-long v5, v5, v7

    if-eqz v5, :cond_6

    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementContentSize:J

    cmp-long v3, v5, v3

    if-nez v3, :cond_5

    goto :goto_1

    .line 125
    :cond_5
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid float size: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementContentSize:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 127
    :cond_6
    :goto_1
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->processor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementId:I

    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementContentSize:J

    long-to-int v5, v5

    invoke-direct {p0, p1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->readFloat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)D

    move-result-wide v5

    invoke-interface {v3, v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;->floatElement(ID)V

    .line 128
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementState:I

    .line 129
    return v1

    .line 138
    :pswitch_1
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->processor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementId:I

    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementContentSize:J

    long-to-int v5, v5

    invoke-interface {v3, v4, v5, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;->binaryElement(IILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V

    .line 139
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementState:I

    .line 140
    return v1

    .line 131
    :pswitch_2
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementContentSize:J

    const-wide/32 v5, 0x7fffffff

    cmp-long v3, v3, v5

    if-gtz v3, :cond_7

    .line 134
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->processor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementId:I

    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementContentSize:J

    long-to-int v5, v5

    invoke-direct {p0, p1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->readString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;->stringElement(ILjava/lang/String;)V

    .line 135
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementState:I

    .line 136
    return v1

    .line 132
    :cond_7
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "String element size: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementContentSize:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 116
    :pswitch_3
    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementContentSize:J

    cmp-long v3, v5, v3

    if-gtz v3, :cond_8

    .line 119
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->processor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementId:I

    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementContentSize:J

    long-to-int v5, v5

    invoke-direct {p0, p1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->readInteger(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)J

    move-result-wide v5

    invoke-interface {v3, v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;->integerElement(IJ)V

    .line 120
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementState:I

    .line 121
    return v1

    .line 117
    :cond_8
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid integer size: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementContentSize:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 109
    :pswitch_4
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v5

    .line 110
    .local v5, "elementContentPosition":J
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementContentSize:J

    add-long v9, v5, v3

    .line 111
    .local v9, "elementEndPosition":J
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->masterElementsStack:Ljava/util/ArrayDeque;

    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader$MasterElement;

    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementId:I

    const/4 v8, 0x0

    invoke-direct {v4, v7, v9, v10, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader$MasterElement;-><init>(IJLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader$1;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 112
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->processor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementId:I

    iget-wide v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementContentSize:J

    invoke-interface/range {v3 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;->startMasterElement(IJJ)V

    .line 113
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementState:I

    .line 114
    return v1

    .line 142
    .end local v5    # "elementContentPosition":J
    .end local v9    # "elementEndPosition":J
    :pswitch_5
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementContentSize:J

    long-to-int v1, v3

    invoke-interface {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 143
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementState:I

    .line 144
    nop

    .line 148
    .end local v0    # "type":I
    goto/16 :goto_0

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

.method public reset()V
    .locals 1

    .line 73
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->elementState:I

    .line 74
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->masterElementsStack:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 75
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;->varintReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;->reset()V

    .line 76
    return-void
.end method
