.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Sniffer;
.super Ljava/lang/Object;
.source "Sniffer.java"


# static fields
.field private static final COMPATIBLE_BRANDS:[I

.field private static final SEARCH_LENGTH:I = 0x1000


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    const/16 v0, 0x1a

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Sniffer;->COMPATIBLE_BRANDS:[I

    return-void

    :array_0
    .array-data 4
        0x69736f6d
        0x69736f32
        0x69736f33
        0x69736f34
        0x69736f35
        0x69736f36
        0x61766331
        0x68766331
        0x68657631
        0x61763031
        0x6d703431
        0x6d703432
        0x33673261
        0x33673262
        0x33677236
        0x33677336
        0x33676536
        0x33676736
        0x4d345620    # 1.89096448E8f
        0x4d344120    # 1.89010432E8f
        0x66347620
        0x6b646469
        0x4d345650
        0x71742020
        0x4d534e56    # 2.215704E8f
        0x64627931
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 197
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 199
    return-void
.end method

.method private static isCompatibleBrand(I)Z
    .locals 6
    .param p0, "brand"    # I

    .line 186
    ushr-int/lit8 v0, p0, 0x8

    const v1, 0x336770

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 187
    return v2

    .line 189
    :cond_0
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Sniffer;->COMPATIBLE_BRANDS:[I

    array-length v1, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_2

    aget v5, v0, v4

    .line 190
    .local v5, "compatibleBrand":I
    if-ne v5, p0, :cond_1

    .line 191
    return v2

    .line 189
    .end local v5    # "compatibleBrand":I
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 194
    :cond_2
    return v3
.end method

.method public static sniffFragmented(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z
    .locals 1
    .param p0, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 73
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Sniffer;->sniffInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Z)Z

    move-result v0

    return v0
.end method

.method private static sniffInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Z)Z
    .locals 23
    .param p0, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p1, "fragmented"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 92
    move-object/from16 v0, p0

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v1

    .line 93
    .local v1, "inputLength":J
    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    const-wide/16 v6, 0x1000

    if-eqz v5, :cond_1

    cmp-long v5, v1, v6

    if-lez v5, :cond_0

    goto :goto_0

    .line 94
    :cond_0
    move-wide v6, v1

    goto :goto_1

    :cond_1
    :goto_0
    nop

    :goto_1
    long-to-int v5, v6

    .line 96
    .local v5, "bytesToSearch":I
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v7, 0x40

    invoke-direct {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    .line 97
    .local v6, "buffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    const/4 v7, 0x0

    .line 98
    .local v7, "bytesSearched":I
    const/4 v8, 0x0

    .line 99
    .local v8, "foundGoodFileType":Z
    const/4 v9, 0x0

    .line 100
    .local v9, "isFragmented":Z
    :goto_2
    const/4 v11, 0x0

    if-ge v7, v5, :cond_11

    .line 102
    const/16 v12, 0x8

    .line 103
    .local v12, "headerSize":I
    invoke-virtual {v6, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 104
    iget-object v13, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-interface {v0, v13, v11, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 105
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v13

    .line 106
    .local v13, "atomSize":J
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v15

    .line 107
    .local v15, "atomType":I
    const-wide/16 v16, 0x1

    cmp-long v16, v13, v16

    move-wide/from16 v17, v3

    const/16 v3, 0x8

    if-nez v16, :cond_2

    .line 109
    const/16 v12, 0x10

    .line 110
    iget-object v4, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-interface {v0, v4, v3, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 111
    const/16 v4, 0x10

    invoke-virtual {v6, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setLimit(I)V

    .line 112
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLong()J

    move-result-wide v13

    move/from16 v16, v11

    goto :goto_3

    .line 113
    :cond_2
    const-wide/16 v19, 0x0

    cmp-long v4, v13, v19

    if-nez v4, :cond_4

    .line 115
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v19

    .line 116
    .local v19, "fileEndPosition":J
    cmp-long v4, v19, v17

    if-eqz v4, :cond_3

    .line 117
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPeekPosition()J

    move-result-wide v21

    sub-long v21, v19, v21

    move/from16 v16, v11

    int-to-long v10, v12

    add-long v13, v21, v10

    goto :goto_3

    .line 116
    :cond_3
    move/from16 v16, v11

    goto :goto_3

    .line 113
    .end local v19    # "fileEndPosition":J
    :cond_4
    move/from16 v16, v11

    .line 121
    :goto_3
    int-to-long v10, v12

    cmp-long v10, v13, v10

    if-gez v10, :cond_5

    .line 123
    return v16

    .line 125
    :cond_5
    add-int/2addr v7, v12

    .line 127
    const v10, 0x6d6f6f76

    if-ne v15, v10, :cond_7

    .line 130
    long-to-int v3, v13

    add-int/2addr v5, v3

    .line 131
    cmp-long v3, v1, v17

    if-eqz v3, :cond_6

    int-to-long v3, v5

    cmp-long v3, v3, v1

    if-lez v3, :cond_6

    .line 133
    long-to-int v5, v1

    move-wide/from16 v3, v17

    goto :goto_2

    .line 100
    .end local v12    # "headerSize":I
    .end local v13    # "atomSize":J
    .end local v15    # "atomType":I
    :cond_6
    move-wide/from16 v3, v17

    goto :goto_2

    .line 139
    .restart local v12    # "headerSize":I
    .restart local v13    # "atomSize":J
    .restart local v15    # "atomType":I
    :cond_7
    const v10, 0x6d6f6f66

    if-eq v15, v10, :cond_10

    const v10, 0x6d766578

    if-ne v15, v10, :cond_8

    goto :goto_8

    .line 145
    :cond_8
    int-to-long v10, v7

    add-long/2addr v10, v13

    int-to-long v3, v12

    sub-long/2addr v10, v3

    int-to-long v3, v5

    cmp-long v3, v10, v3

    if-ltz v3, :cond_9

    .line 147
    goto :goto_9

    .line 150
    :cond_9
    int-to-long v3, v12

    sub-long v3, v13, v3

    long-to-int v3, v3

    .line 151
    .local v3, "atomDataSize":I
    add-int/2addr v7, v3

    .line 152
    const v4, 0x66747970

    if-ne v15, v4, :cond_f

    .line 154
    const/16 v4, 0x8

    if-ge v3, v4, :cond_a

    .line 155
    return v16

    .line 157
    :cond_a
    invoke-virtual {v6, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 158
    iget-object v4, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    move/from16 v10, v16

    invoke-interface {v0, v4, v10, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 159
    div-int/lit8 v4, v3, 0x4

    .line 160
    .local v4, "brandsCount":I
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_4
    if-ge v10, v4, :cond_d

    .line 161
    const/4 v11, 0x1

    if-ne v10, v11, :cond_b

    .line 163
    const/4 v11, 0x4

    invoke-virtual {v6, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    goto :goto_5

    .line 164
    :cond_b
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v11

    invoke-static {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Sniffer;->isCompatibleBrand(I)Z

    move-result v11

    if-eqz v11, :cond_c

    .line 165
    const/4 v8, 0x1

    .line 166
    goto :goto_6

    .line 160
    :cond_c
    :goto_5
    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    .line 169
    .end local v10    # "i":I
    :cond_d
    :goto_6
    if-nez v8, :cond_e

    .line 171
    const/16 v16, 0x0

    return v16

    .line 173
    .end local v4    # "brandsCount":I
    :cond_e
    goto :goto_7

    :cond_f
    if-eqz v3, :cond_e

    .line 175
    invoke-interface {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(I)V

    .line 177
    .end local v3    # "atomDataSize":I
    .end local v12    # "headerSize":I
    .end local v13    # "atomSize":J
    .end local v15    # "atomType":I
    :goto_7
    move-wide/from16 v3, v17

    goto/16 :goto_2

    .line 141
    .restart local v12    # "headerSize":I
    .restart local v13    # "atomSize":J
    .restart local v15    # "atomType":I
    :cond_10
    :goto_8
    const/4 v9, 0x1

    .line 142
    goto :goto_9

    .line 100
    .end local v12    # "headerSize":I
    .end local v13    # "atomSize":J
    .end local v15    # "atomType":I
    :cond_11
    move/from16 v16, v11

    .line 178
    :goto_9
    if-eqz v8, :cond_12

    move/from16 v3, p1

    if-ne v3, v9, :cond_13

    const/4 v10, 0x1

    goto :goto_a

    :cond_12
    move/from16 v3, p1

    :cond_13
    move/from16 v10, v16

    :goto_a
    return v10
.end method

.method public static sniffUnfragmented(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z
    .locals 1
    .param p0, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 87
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Sniffer;->sniffInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Z)Z

    move-result v0

    return v0
.end method
