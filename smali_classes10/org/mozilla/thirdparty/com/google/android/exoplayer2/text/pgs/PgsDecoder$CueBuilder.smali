.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;
.super Ljava/lang/Object;
.source "PgsDecoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CueBuilder"
.end annotation


# instance fields
.field private final bitmapData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private bitmapHeight:I

.field private bitmapWidth:I

.field private bitmapX:I

.field private bitmapY:I

.field private final colors:[I

.field private colorsSet:Z

.field private planeHeight:I

.field private planeWidth:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 129
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 130
    const/16 v0, 0x100

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->colors:[I

    .line 131
    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;
    .param p1, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "x2"    # I

    .line 115
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->parsePaletteSection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    return-void
.end method

.method static synthetic access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;
    .param p1, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "x2"    # I

    .line 115
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->parseBitmapSection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    return-void
.end method

.method static synthetic access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;
    .param p1, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "x2"    # I

    .line 115
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->parseIdentifierSection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    return-void
.end method

.method private parseBitmapSection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V
    .locals 6
    .param p1, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "sectionLength"    # I

    .line 161
    const/4 v0, 0x4

    if-ge p2, v0, :cond_0

    .line 162
    return-void

    .line 164
    :cond_0
    const/4 v1, 0x3

    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 165
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 166
    .local v1, "isBaseSection":Z
    :goto_0
    add-int/lit8 p2, p2, -0x4

    .line 168
    if-eqz v1, :cond_4

    .line 169
    const/4 v2, 0x7

    if-ge p2, v2, :cond_2

    .line 170
    return-void

    .line 172
    :cond_2
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v2

    .line 173
    .local v2, "totalLength":I
    if-ge v2, v0, :cond_3

    .line 174
    return-void

    .line 176
    :cond_3
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapWidth:I

    .line 177
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapHeight:I

    .line 178
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    add-int/lit8 v3, v2, -0x4

    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 179
    add-int/lit8 p2, p2, -0x7

    .line 182
    .end local v2    # "totalLength":I
    :cond_4
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 183
    .local v0, "position":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v2

    .line 184
    .local v2, "limit":I
    if-ge v0, v2, :cond_5

    if-lez p2, :cond_5

    .line 185
    sub-int v3, v2, v0

    invoke-static {p2, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 186
    .local v3, "bytesToRead":I
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-virtual {p1, v4, v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 187
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    add-int v5, v0, v3

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 189
    .end local v3    # "bytesToRead":I
    :cond_5
    return-void
.end method

.method private parseIdentifierSection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V
    .locals 1
    .param p1, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "sectionLength"    # I

    .line 192
    const/16 v0, 0x13

    if-ge p2, v0, :cond_0

    .line 193
    return-void

    .line 195
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->planeWidth:I

    .line 196
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->planeHeight:I

    .line 197
    const/16 v0, 0xb

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 198
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapX:I

    .line 199
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapY:I

    .line 200
    return-void
.end method

.method private parsePaletteSection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V
    .locals 18
    .param p1, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "sectionLength"    # I

    .line 134
    move-object/from16 v0, p0

    rem-int/lit8 v1, p2, 0x5

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    .line 136
    return-void

    .line 138
    :cond_0
    move-object/from16 v1, p1

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 140
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->colors:[I

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ljava/util/Arrays;->fill([II)V

    .line 141
    div-int/lit8 v2, p2, 0x5

    .line 142
    .local v2, "entryCount":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-ge v4, v2, :cond_1

    .line 143
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v5

    .line 144
    .local v5, "index":I
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v6

    .line 145
    .local v6, "y":I
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v7

    .line 146
    .local v7, "cr":I
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v8

    .line 147
    .local v8, "cb":I
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v9

    .line 148
    .local v9, "a":I
    int-to-double v10, v6

    add-int/lit8 v12, v7, -0x80

    int-to-double v12, v12

    const-wide v14, 0x3ff66e978d4fdf3bL    # 1.402

    mul-double/2addr v12, v14

    add-double/2addr v10, v12

    double-to-int v10, v10

    .line 149
    .local v10, "r":I
    int-to-double v11, v6

    add-int/lit8 v13, v8, -0x80

    int-to-double v13, v13

    const-wide v15, 0x3fd60663c74fb54aL    # 0.34414

    mul-double/2addr v13, v15

    sub-double/2addr v11, v13

    add-int/lit8 v13, v7, -0x80

    int-to-double v13, v13

    const-wide v15, 0x3fe6da3c21187e7cL    # 0.71414

    mul-double/2addr v13, v15

    sub-double/2addr v11, v13

    double-to-int v11, v11

    .line 150
    .local v11, "g":I
    int-to-double v12, v6

    add-int/lit8 v14, v8, -0x80

    int-to-double v14, v14

    const-wide v16, 0x3ffc5a1cac083127L    # 1.772

    mul-double v14, v14, v16

    add-double/2addr v12, v14

    double-to-int v12, v12

    .line 151
    .local v12, "b":I
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->colors:[I

    shl-int/lit8 v14, v9, 0x18

    .line 153
    const/16 v15, 0xff

    invoke-static {v10, v3, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(III)I

    move-result v16

    shl-int/lit8 v16, v16, 0x10

    or-int v14, v14, v16

    .line 154
    invoke-static {v11, v3, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(III)I

    move-result v16

    shl-int/lit8 v16, v16, 0x8

    or-int v14, v14, v16

    .line 155
    invoke-static {v12, v3, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(III)I

    move-result v15

    or-int/2addr v14, v15

    aput v14, v13, v5

    .line 142
    .end local v5    # "index":I
    .end local v6    # "y":I
    .end local v7    # "cr":I
    .end local v8    # "cb":I
    .end local v9    # "a":I
    .end local v10    # "r":I
    .end local v11    # "g":I
    .end local v12    # "b":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 157
    .end local v4    # "i":I
    :cond_1
    const/4 v3, 0x1

    iput-boolean v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->colorsSet:Z

    .line 158
    return-void
.end method


# virtual methods
.method public build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;
    .locals 13

    .line 204
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->planeWidth:I

    if-eqz v0, :cond_6

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->planeHeight:I

    if-eqz v0, :cond_6

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapWidth:I

    if-eqz v0, :cond_6

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapHeight:I

    if-eqz v0, :cond_6

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 208
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 209
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    if-ne v0, v1, :cond_6

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->colorsSet:Z

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 214
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 215
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapWidth:I

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapHeight:I

    mul-int/2addr v0, v2

    new-array v0, v0, [I

    .line 216
    .local v0, "argbBitmapData":[I
    const/4 v2, 0x0

    .line 217
    .local v2, "argbBitmapDataIndex":I
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_5

    .line 218
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v3

    .line 219
    .local v3, "colorIndex":I
    if-eqz v3, :cond_1

    .line 220
    add-int/lit8 v4, v2, 0x1

    .end local v2    # "argbBitmapDataIndex":I
    .local v4, "argbBitmapDataIndex":I
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->colors:[I

    aget v5, v5, v3

    aput v5, v0, v2

    move v2, v4

    goto :goto_3

    .line 222
    .end local v4    # "argbBitmapDataIndex":I
    .restart local v2    # "argbBitmapDataIndex":I
    :cond_1
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v4

    .line 223
    .local v4, "switchBits":I
    if-eqz v4, :cond_4

    .line 225
    and-int/lit8 v5, v4, 0x40

    if-nez v5, :cond_2

    .line 226
    and-int/lit8 v5, v4, 0x3f

    goto :goto_1

    .line 227
    :cond_2
    and-int/lit8 v5, v4, 0x3f

    shl-int/lit8 v5, v5, 0x8

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v6

    or-int/2addr v5, v6

    :goto_1
    nop

    .line 228
    .local v5, "runLength":I
    and-int/lit16 v6, v4, 0x80

    if-nez v6, :cond_3

    move v6, v1

    goto :goto_2

    :cond_3
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->colors:[I

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v7

    aget v6, v6, v7

    .line 229
    .local v6, "color":I
    :goto_2
    add-int v7, v2, v5

    invoke-static {v0, v2, v7, v6}, Ljava/util/Arrays;->fill([IIII)V

    .line 231
    add-int/2addr v2, v5

    .line 234
    .end local v3    # "colorIndex":I
    .end local v4    # "switchBits":I
    .end local v5    # "runLength":I
    .end local v6    # "color":I
    :cond_4
    :goto_3
    goto :goto_0

    .line 235
    :cond_5
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapWidth:I

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapHeight:I

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 236
    invoke-static {v0, v1, v3, v4}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 238
    .local v6, "bitmap":Landroid/graphics/Bitmap;
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapX:I

    int-to-float v1, v1

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->planeWidth:I

    int-to-float v3, v3

    div-float v7, v1, v3

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapY:I

    int-to-float v1, v1

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->planeHeight:I

    int-to-float v3, v3

    div-float v9, v1, v3

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapWidth:I

    int-to-float v1, v1

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->planeWidth:I

    int-to-float v3, v3

    div-float v11, v1, v3

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapHeight:I

    int-to-float v1, v1

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->planeHeight:I

    int-to-float v3, v3

    div-float v12, v1, v3

    const/4 v8, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v5 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;-><init>(Landroid/graphics/Bitmap;FIFIFF)V

    return-object v5

    .line 211
    .end local v0    # "argbBitmapData":[I
    .end local v2    # "argbBitmapDataIndex":I
    .end local v6    # "bitmap":Landroid/graphics/Bitmap;
    :cond_6
    :goto_4
    const/4 v0, 0x0

    return-object v0
.end method

.method public reset()V
    .locals 2

    .line 249
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->planeWidth:I

    .line 250
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->planeHeight:I

    .line 251
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapX:I

    .line 252
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapY:I

    .line 253
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapWidth:I

    .line 254
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapHeight:I

    .line 255
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->bitmapData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 256
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->colorsSet:Z

    .line 257
    return-void
.end method
