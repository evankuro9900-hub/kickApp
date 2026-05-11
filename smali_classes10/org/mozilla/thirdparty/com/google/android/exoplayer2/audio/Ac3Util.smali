.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;
.super Ljava/lang/Object;
.source "Ac3Util.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util$SyncFrameInfo;
    }
.end annotation


# static fields
.field private static final AC3_SYNCFRAME_AUDIO_SAMPLE_COUNT:I = 0x600

.field private static final AUDIO_SAMPLES_PER_AUDIO_BLOCK:I = 0x100

.field private static final BITRATE_BY_HALF_FRMSIZECOD:[I

.field private static final BLOCKS_PER_SYNCFRAME_BY_NUMBLKSCOD:[I

.field private static final CHANNEL_COUNT_BY_ACMOD:[I

.field private static final SAMPLE_RATE_BY_FSCOD:[I

.field private static final SAMPLE_RATE_BY_FSCOD2:[I

.field private static final SYNCFRAME_SIZE_WORDS_BY_HALF_FRMSIZECOD_44_1:[I

.field public static final TRUEHD_RECHUNK_SAMPLE_COUNT:I = 0x10

.field public static final TRUEHD_SYNCFRAME_PREFIX_LENGTH:I = 0xa


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 122
    const/4 v0, 0x3

    const/4 v1, 0x6

    const/4 v2, 0x1

    const/4 v3, 0x2

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->BLOCKS_PER_SYNCFRAME_BY_NUMBLKSCOD:[I

    .line 126
    const v0, 0xac44

    const/16 v1, 0x7d00

    const v2, 0xbb80

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->SAMPLE_RATE_BY_FSCOD:[I

    .line 130
    const/16 v0, 0x5622

    const/16 v1, 0x3e80

    const/16 v2, 0x5dc0

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->SAMPLE_RATE_BY_FSCOD2:[I

    .line 134
    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->CHANNEL_COUNT_BY_ACMOD:[I

    .line 136
    const/16 v0, 0x13

    new-array v1, v0, [I

    fill-array-data v1, :array_1

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->BITRATE_BY_HALF_FRMSIZECOD:[I

    .line 141
    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->SYNCFRAME_SIZE_WORDS_BY_HALF_FRMSIZECOD_44_1:[I

    return-void

    :array_0
    .array-data 4
        0x2
        0x1
        0x2
        0x3
        0x3
        0x4
        0x4
        0x5
    .end array-data

    :array_1
    .array-data 4
        0x20
        0x28
        0x30
        0x38
        0x40
        0x50
        0x60
        0x70
        0x80
        0xa0
        0xc0
        0xe0
        0x100
        0x140
        0x180
        0x1c0
        0x200
        0x240
        0x280
    .end array-data

    :array_2
    .array-data 4
        0x45
        0x57
        0x68
        0x79
        0x8b
        0xae
        0xd0
        0xf3
        0x116
        0x15c
        0x1a1
        0x1e7
        0x22d
        0x2b8
        0x343
        0x3cf
        0x45a
        0x4e5
        0x571
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 582
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static findTrueHdSyncframeOffset(Ljava/nio/ByteBuffer;)I
    .locals 5
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;

    .line 516
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 517
    .local v0, "startIndex":I
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    add-int/lit8 v1, v1, -0xa

    .line 518
    .local v1, "endIndex":I
    move v2, v0

    .local v2, "i":I
    :goto_0
    if-gt v2, v1, :cond_1

    .line 520
    add-int/lit8 v3, v2, 0x4

    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v3

    const v4, -0x1000001

    and-int/2addr v3, v4

    const v4, -0x45908d08

    if-ne v3, v4, :cond_0

    .line 521
    sub-int v3, v2, v0

    return v3

    .line 518
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 524
    .end local v2    # "i":I
    :cond_1
    const/4 v2, -0x1

    return v2
.end method

.method private static getAc3SyncframeSize(II)I
    .locals 4
    .param p0, "fscod"    # I
    .param p1, "frmsizecod"    # I

    .line 564
    div-int/lit8 v0, p1, 0x2

    .line 565
    .local v0, "halfFrmsizecod":I
    if-ltz p0, :cond_3

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->SAMPLE_RATE_BY_FSCOD:[I

    array-length v1, v1

    if-ge p0, v1, :cond_3

    if-ltz p1, :cond_3

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->SYNCFRAME_SIZE_WORDS_BY_HALF_FRMSIZECOD_44_1:[I

    array-length v1, v1

    if-lt v0, v1, :cond_0

    goto :goto_0

    .line 570
    :cond_0
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->SAMPLE_RATE_BY_FSCOD:[I

    aget v1, v1, p0

    .line 571
    .local v1, "sampleRate":I
    const v2, 0xac44

    if-ne v1, v2, :cond_1

    .line 572
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->SYNCFRAME_SIZE_WORDS_BY_HALF_FRMSIZECOD_44_1:[I

    aget v2, v2, v0

    rem-int/lit8 v3, p1, 0x2

    add-int/2addr v2, v3

    mul-int/lit8 v2, v2, 0x2

    return v2

    .line 574
    :cond_1
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->BITRATE_BY_HALF_FRMSIZECOD:[I

    aget v2, v2, v0

    .line 575
    .local v2, "bitrate":I
    const/16 v3, 0x7d00

    if-ne v1, v3, :cond_2

    .line 576
    mul-int/lit8 v3, v2, 0x6

    return v3

    .line 578
    :cond_2
    mul-int/lit8 v3, v2, 0x4

    return v3

    .line 568
    .end local v1    # "sampleRate":I
    .end local v2    # "bitrate":I
    :cond_3
    :goto_0
    const/4 v1, -0x1

    return v1
.end method

.method public static parseAc3AnnexFFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 13
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "trackId"    # Ljava/lang/String;
    .param p2, "language"    # Ljava/lang/String;
    .param p3, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 159
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    and-int/lit16 v0, v0, 0xc0

    shr-int/lit8 v0, v0, 0x6

    .line 160
    .local v0, "fscod":I
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->SAMPLE_RATE_BY_FSCOD:[I

    aget v8, v1, v0

    .line 161
    .local v8, "sampleRate":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    .line 162
    .local v1, "nextByte":I
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->CHANNEL_COUNT_BY_ACMOD:[I

    and-int/lit8 v3, v1, 0x38

    shr-int/lit8 v3, v3, 0x3

    aget v2, v2, v3

    .line 163
    .local v2, "channelCount":I
    and-int/lit8 v3, v1, 0x4

    if-eqz v3, :cond_0

    .line 164
    add-int/lit8 v2, v2, 0x1

    move v7, v2

    goto :goto_0

    .line 163
    :cond_0
    move v7, v2

    .line 166
    .end local v2    # "channelCount":I
    .local v7, "channelCount":I
    :goto_0
    const/4 v9, 0x0

    const/4 v11, 0x0

    const-string v3, "audio/ac3"

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v6, -0x1

    move-object v2, p1

    move-object v12, p2

    move-object/from16 v10, p3

    invoke-static/range {v2 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v3

    return-object v3
.end method

.method public static parseAc3SyncframeAudioSampleCount(Ljava/nio/ByteBuffer;)I
    .locals 4
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;

    .line 497
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/lit8 v0, v0, 0x5

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    and-int/lit16 v0, v0, 0xf8

    const/4 v1, 0x3

    shr-int/2addr v0, v1

    const/16 v2, 0xa

    if-le v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 498
    .local v0, "isEac3":Z
    :goto_0
    if-eqz v0, :cond_2

    .line 499
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    add-int/lit8 v2, v2, 0x4

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    and-int/lit16 v2, v2, 0xc0

    shr-int/lit8 v2, v2, 0x6

    .line 500
    .local v2, "fscod":I
    if-ne v2, v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    add-int/lit8 v1, v1, 0x4

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    and-int/lit8 v1, v1, 0x30

    shr-int/lit8 v1, v1, 0x4

    .line 501
    .local v1, "numblkscod":I
    :goto_1
    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->BLOCKS_PER_SYNCFRAME_BY_NUMBLKSCOD:[I

    aget v3, v3, v1

    mul-int/lit16 v3, v3, 0x100

    return v3

    .line 503
    .end local v1    # "numblkscod":I
    .end local v2    # "fscod":I
    :cond_2
    const/16 v1, 0x600

    return v1
.end method

.method public static parseAc3SyncframeInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util$SyncFrameInfo;
    .locals 29
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    .line 243
    move-object/from16 v0, p0

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->getPosition()I

    move-result v1

    .line 244
    .local v1, "initialPosition":I
    const/16 v2, 0x28

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 246
    const/4 v2, 0x5

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v3

    const/4 v4, 0x1

    const/16 v5, 0xa

    if-le v3, v5, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 247
    .local v3, "isEac3":Z
    :goto_0
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->setPosition(I)V

    .line 249
    const/4 v6, -0x1

    .line 256
    .local v6, "streamType":I
    const/16 v7, 0x8

    const/4 v9, 0x3

    const/4 v10, 0x2

    if-eqz v3, :cond_2a

    .line 258
    const/16 v11, 0x10

    invoke-virtual {v0, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 259
    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v12

    packed-switch v12, :pswitch_data_0

    .line 270
    const/4 v6, -0x1

    goto :goto_1

    .line 267
    :pswitch_0
    const/4 v6, 0x2

    .line 268
    goto :goto_1

    .line 264
    :pswitch_1
    const/4 v6, 0x1

    .line 265
    goto :goto_1

    .line 261
    :pswitch_2
    const/4 v6, 0x0

    .line 262
    nop

    .line 273
    :goto_1
    invoke-virtual {v0, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 274
    const/16 v12, 0xb

    invoke-virtual {v0, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v12

    add-int/2addr v12, v4

    mul-int/2addr v12, v10

    .line 275
    .local v12, "frameSize":I
    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v13

    .line 278
    .local v13, "fscod":I
    if-ne v13, v9, :cond_1

    .line 279
    const/4 v14, 0x3

    .line 280
    .local v14, "numblkscod":I
    sget-object v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->SAMPLE_RATE_BY_FSCOD2:[I

    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v16

    aget v15, v15, v16

    .line 281
    .local v15, "sampleRate":I
    const/16 v16, 0x6

    move/from16 v8, v16

    .local v16, "audioBlocks":I
    goto :goto_2

    .line 283
    .end local v14    # "numblkscod":I
    .end local v15    # "sampleRate":I
    .end local v16    # "audioBlocks":I
    :cond_1
    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v14

    .line 284
    .restart local v14    # "numblkscod":I
    sget-object v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->BLOCKS_PER_SYNCFRAME_BY_NUMBLKSCOD:[I

    aget v16, v15, v14

    .line 285
    .restart local v16    # "audioBlocks":I
    sget-object v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->SAMPLE_RATE_BY_FSCOD:[I

    aget v15, v15, v13

    move/from16 v8, v16

    .line 287
    .end local v16    # "audioBlocks":I
    .local v8, "audioBlocks":I
    .restart local v15    # "sampleRate":I
    :goto_2
    mul-int/lit16 v10, v8, 0x100

    .line 288
    .local v10, "sampleCount":I
    invoke-virtual {v0, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v11

    .line 289
    .local v11, "acmod":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v19

    .line 290
    .local v19, "lfeon":Z
    sget-object v20, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->CHANNEL_COUNT_BY_ACMOD:[I

    aget v20, v20, v11

    add-int v20, v20, v19

    .line 291
    .local v20, "channelCount":I
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 292
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 293
    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 295
    :cond_2
    if-nez v11, :cond_3

    .line 296
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 297
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 298
    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 301
    :cond_3
    if-ne v6, v4, :cond_4

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 302
    const/16 v5, 0x10

    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 304
    :cond_4
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v5

    if-eqz v5, :cond_1f

    .line 305
    const/4 v5, 0x2

    if-le v11, v5, :cond_5

    .line 306
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 308
    :cond_5
    and-int/lit8 v17, v11, 0x1

    if-eqz v17, :cond_6

    if-le v11, v5, :cond_6

    .line 309
    const/4 v5, 0x6

    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto :goto_3

    .line 308
    :cond_6
    const/4 v5, 0x6

    .line 311
    :goto_3
    and-int/lit8 v16, v11, 0x4

    if-eqz v16, :cond_7

    .line 312
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 314
    :cond_7
    if-eqz v19, :cond_8

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v5

    if-eqz v5, :cond_8

    .line 315
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 317
    :cond_8
    if-nez v6, :cond_1f

    .line 318
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v5

    if-eqz v5, :cond_9

    .line 319
    const/4 v5, 0x6

    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto :goto_4

    .line 318
    :cond_9
    const/4 v5, 0x6

    .line 321
    :goto_4
    if-nez v11, :cond_a

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v16

    if-eqz v16, :cond_a

    .line 322
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 324
    :cond_a
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v16

    if-eqz v16, :cond_b

    .line 325
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 327
    :cond_b
    const/4 v5, 0x2

    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v7

    .line 328
    .local v7, "mixdef":I
    if-ne v7, v4, :cond_c

    .line 329
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto/16 :goto_7

    .line 330
    :cond_c
    if-ne v7, v5, :cond_d

    .line 331
    const/16 v5, 0xc

    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto/16 :goto_7

    .line 332
    :cond_d
    if-ne v7, v9, :cond_1a

    .line 333
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v5

    .line 334
    .local v5, "mixdeflen":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v22

    if-eqz v22, :cond_16

    .line 335
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 336
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v22

    if-eqz v22, :cond_e

    .line 337
    const/4 v4, 0x4

    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto :goto_5

    .line 336
    :cond_e
    const/4 v4, 0x4

    .line 339
    :goto_5
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v21

    if-eqz v21, :cond_f

    .line 340
    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 342
    :cond_f
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v21

    if-eqz v21, :cond_10

    .line 343
    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 345
    :cond_10
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v21

    if-eqz v21, :cond_11

    .line 346
    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 348
    :cond_11
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v21

    if-eqz v21, :cond_12

    .line 349
    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 351
    :cond_12
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v21

    if-eqz v21, :cond_13

    .line 352
    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 354
    :cond_13
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v21

    if-eqz v21, :cond_14

    .line 355
    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 357
    :cond_14
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v21

    if-eqz v21, :cond_16

    .line 358
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v21

    if-eqz v21, :cond_15

    .line 359
    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 361
    :cond_15
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v21

    if-eqz v21, :cond_16

    .line 362
    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 366
    :cond_16
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v4

    if-eqz v4, :cond_19

    .line 367
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 368
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v4

    if-eqz v4, :cond_18

    .line 369
    const/4 v4, 0x7

    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 370
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v4

    if-eqz v4, :cond_17

    .line 371
    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto :goto_6

    .line 370
    :cond_17
    const/16 v4, 0x8

    goto :goto_6

    .line 368
    :cond_18
    const/16 v4, 0x8

    goto :goto_6

    .line 366
    :cond_19
    const/16 v4, 0x8

    .line 375
    :goto_6
    add-int/lit8 v18, v5, 0x2

    move/from16 v23, v4

    mul-int/lit8 v4, v18, 0x8

    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 376
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->byteAlign()V

    .line 378
    .end local v5    # "mixdeflen":I
    :cond_1a
    :goto_7
    const/4 v5, 0x2

    if-ge v11, v5, :cond_1c

    .line 379
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v4

    const/16 v5, 0xe

    if-eqz v4, :cond_1b

    .line 380
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 382
    :cond_1b
    if-nez v11, :cond_1c

    .line 383
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v4

    if-eqz v4, :cond_1c

    .line 384
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 388
    :cond_1c
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v4

    if-eqz v4, :cond_1f

    .line 389
    if-nez v14, :cond_1d

    .line 390
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto :goto_9

    .line 392
    :cond_1d
    const/4 v4, 0x0

    .local v4, "blk":I
    :goto_8
    if-ge v4, v8, :cond_1f

    .line 393
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v5

    if-eqz v5, :cond_1e

    .line 394
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 392
    :cond_1e
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    .line 401
    .end local v4    # "blk":I
    .end local v7    # "mixdef":I
    :cond_1f
    :goto_9
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v4

    if-eqz v4, :cond_24

    .line 402
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 403
    const/4 v5, 0x2

    if-ne v11, v5, :cond_20

    .line 404
    const/4 v4, 0x4

    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 406
    :cond_20
    const/4 v2, 0x6

    if-lt v11, v2, :cond_21

    .line 407
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 409
    :cond_21
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v2

    if-eqz v2, :cond_22

    .line 410
    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto :goto_a

    .line 409
    :cond_22
    const/16 v4, 0x8

    .line 412
    :goto_a
    if-nez v11, :cond_23

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v2

    if-eqz v2, :cond_23

    .line 413
    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 415
    :cond_23
    if-ge v13, v9, :cond_24

    .line 416
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBit()V

    .line 419
    :cond_24
    if-nez v6, :cond_25

    if-eq v14, v9, :cond_25

    .line 420
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBit()V

    .line 422
    :cond_25
    const/4 v5, 0x2

    if-ne v6, v5, :cond_28

    if-eq v14, v9, :cond_27

    .line 423
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v2

    if-eqz v2, :cond_26

    goto :goto_b

    :cond_26
    const/4 v5, 0x6

    goto :goto_c

    .line 424
    :cond_27
    :goto_b
    const/4 v5, 0x6

    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto :goto_c

    .line 422
    :cond_28
    const/4 v5, 0x6

    .line 426
    :goto_c
    const-string v2, "audio/eac3"

    .line 427
    .local v2, "mimeType":Ljava/lang/String;
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v4

    if-eqz v4, :cond_29

    .line 428
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    .line 429
    .local v4, "addbsil":I
    const/4 v5, 0x1

    if-ne v4, v5, :cond_29

    const/16 v7, 0x8

    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v7

    if-ne v7, v5, :cond_29

    .line 430
    const-string v2, "audio/eac3-joc"

    .line 433
    .end local v4    # "addbsil":I
    .end local v8    # "audioBlocks":I
    .end local v13    # "fscod":I
    .end local v14    # "numblkscod":I
    :cond_29
    move-object/from16 v22, v2

    move/from16 v23, v6

    move/from16 v27, v10

    move/from16 v26, v12

    move/from16 v25, v15

    move/from16 v24, v20

    goto :goto_f

    .line 434
    .end local v2    # "mimeType":Ljava/lang/String;
    .end local v10    # "sampleCount":I
    .end local v11    # "acmod":I
    .end local v12    # "frameSize":I
    .end local v15    # "sampleRate":I
    .end local v19    # "lfeon":Z
    .end local v20    # "channelCount":I
    :cond_2a
    const-string v2, "audio/ac3"

    .line 435
    .restart local v2    # "mimeType":Ljava/lang/String;
    const/16 v4, 0x20

    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 436
    const/4 v5, 0x2

    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    .line 437
    .local v4, "fscod":I
    if-ne v4, v9, :cond_2b

    .line 440
    const/4 v2, 0x0

    .line 442
    :cond_2b
    const/4 v5, 0x6

    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v5

    .line 443
    .local v5, "frmsizecod":I
    invoke-static {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->getAc3SyncframeSize(II)I

    move-result v12

    .line 444
    .restart local v12    # "frameSize":I
    const/16 v7, 0x8

    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 445
    invoke-virtual {v0, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v11

    .line 446
    .restart local v11    # "acmod":I
    and-int/lit8 v7, v11, 0x1

    if-eqz v7, :cond_2c

    const/4 v7, 0x1

    if-eq v11, v7, :cond_2c

    .line 447
    const/4 v7, 0x2

    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto :goto_d

    .line 446
    :cond_2c
    const/4 v7, 0x2

    .line 449
    :goto_d
    and-int/lit8 v8, v11, 0x4

    if-eqz v8, :cond_2d

    .line 450
    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 452
    :cond_2d
    if-ne v11, v7, :cond_2e

    .line 453
    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 456
    :cond_2e
    sget-object v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->SAMPLE_RATE_BY_FSCOD:[I

    array-length v7, v7

    if-ge v4, v7, :cond_2f

    sget-object v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->SAMPLE_RATE_BY_FSCOD:[I

    aget v7, v7, v4

    goto :goto_e

    :cond_2f
    const/4 v7, -0x1

    :goto_e
    move v15, v7

    .line 457
    .restart local v15    # "sampleRate":I
    const/16 v10, 0x600

    .line 458
    .restart local v10    # "sampleCount":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v19

    .line 459
    .restart local v19    # "lfeon":Z
    sget-object v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->CHANNEL_COUNT_BY_ACMOD:[I

    aget v7, v7, v11

    add-int v20, v7, v19

    move-object/from16 v22, v2

    move/from16 v23, v6

    move/from16 v27, v10

    move/from16 v26, v12

    move/from16 v25, v15

    move/from16 v24, v20

    .line 461
    .end local v2    # "mimeType":Ljava/lang/String;
    .end local v4    # "fscod":I
    .end local v5    # "frmsizecod":I
    .end local v6    # "streamType":I
    .end local v10    # "sampleCount":I
    .end local v12    # "frameSize":I
    .end local v15    # "sampleRate":I
    .local v22, "mimeType":Ljava/lang/String;
    .local v23, "streamType":I
    .local v24, "channelCount":I
    .local v25, "sampleRate":I
    .local v26, "frameSize":I
    .local v27, "sampleCount":I
    :goto_f
    new-instance v21, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util$SyncFrameInfo;

    const/16 v28, 0x0

    invoke-direct/range {v21 .. v28}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util$SyncFrameInfo;-><init>(Ljava/lang/String;IIIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util$1;)V

    return-object v21

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static parseAc3SyncframeSize([B)I
    .locals 4
    .param p0, "data"    # [B

    .line 472
    array-length v0, p0

    const/4 v1, 0x6

    if-ge v0, v1, :cond_0

    .line 473
    const/4 v0, -0x1

    return v0

    .line 476
    :cond_0
    const/4 v0, 0x5

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xf8

    const/4 v2, 0x3

    shr-int/2addr v0, v2

    const/16 v3, 0xa

    if-le v0, v3, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 477
    .local v0, "isEac3":Z
    :goto_0
    if-eqz v0, :cond_2

    .line 478
    const/4 v1, 0x2

    aget-byte v3, p0, v1

    and-int/lit8 v3, v3, 0x7

    shl-int/lit8 v3, v3, 0x8

    .line 479
    .local v3, "frmsiz":I
    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    or-int/2addr v2, v3

    .line 480
    .end local v3    # "frmsiz":I
    .local v2, "frmsiz":I
    add-int/lit8 v3, v2, 0x1

    mul-int/2addr v3, v1

    return v3

    .line 482
    .end local v2    # "frmsiz":I
    :cond_2
    const/4 v2, 0x4

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xc0

    shr-int/lit8 v1, v3, 0x6

    .line 483
    .local v1, "fscod":I
    aget-byte v2, p0, v2

    and-int/lit8 v2, v2, 0x3f

    .line 484
    .local v2, "frmsizecod":I
    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->getAc3SyncframeSize(II)I

    move-result v3

    return v3
.end method

.method public static parseEAc3AnnexFFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 14
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "trackId"    # Ljava/lang/String;
    .param p2, "language"    # Ljava/lang/String;
    .param p3, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 192
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 195
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    and-int/lit16 v0, v0, 0xc0

    shr-int/lit8 v0, v0, 0x6

    .line 196
    .local v0, "fscod":I
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->SAMPLE_RATE_BY_FSCOD:[I

    aget v8, v1, v0

    .line 197
    .local v8, "sampleRate":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    .line 198
    .local v1, "nextByte":I
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->CHANNEL_COUNT_BY_ACMOD:[I

    and-int/lit8 v3, v1, 0xe

    shr-int/lit8 v3, v3, 0x1

    aget v2, v2, v3

    .line 199
    .local v2, "channelCount":I
    and-int/lit8 v3, v1, 0x1

    if-eqz v3, :cond_0

    .line 200
    add-int/lit8 v2, v2, 0x1

    .line 204
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    .line 205
    and-int/lit8 v3, v1, 0x1e

    shr-int/lit8 v13, v3, 0x1

    .line 206
    .local v13, "numDepSub":I
    if-lez v13, :cond_1

    .line 207
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v3

    .line 210
    .local v3, "lowByteChanLoc":I
    and-int/lit8 v4, v3, 0x2

    if-eqz v4, :cond_1

    .line 211
    add-int/lit8 v2, v2, 0x2

    move v7, v2

    goto :goto_0

    .line 214
    .end local v3    # "lowByteChanLoc":I
    :cond_1
    move v7, v2

    .end local v2    # "channelCount":I
    .local v7, "channelCount":I
    :goto_0
    const-string v2, "audio/eac3"

    .line 215
    .local v2, "mimeType":Ljava/lang/String;
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v3

    if-lez v3, :cond_3

    .line 216
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    .line 217
    and-int/lit8 v3, v1, 0x1

    if-eqz v3, :cond_2

    .line 218
    const-string v2, "audio/eac3-joc"

    move-object v3, v2

    goto :goto_1

    .line 217
    :cond_2
    move-object v3, v2

    goto :goto_1

    .line 215
    :cond_3
    move-object v3, v2

    .line 221
    .end local v2    # "mimeType":Ljava/lang/String;
    .local v3, "mimeType":Ljava/lang/String;
    :goto_1
    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v6, -0x1

    move-object v2, p1

    move-object/from16 v12, p2

    move-object/from16 v10, p3

    invoke-static/range {v2 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v4

    return-object v4
.end method

.method public static parseTrueHdSyncframeAudioSampleCount(Ljava/nio/ByteBuffer;I)I
    .locals 3
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;
    .param p1, "offset"    # I

    .line 559
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, 0x7

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0xbb

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 560
    .local v0, "isMlp":Z
    :goto_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    add-int/2addr v1, p1

    if-eqz v0, :cond_1

    const/16 v2, 0x9

    goto :goto_1

    :cond_1
    const/16 v2, 0x8

    :goto_1
    add-int/2addr v1, v2

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    shr-int/lit8 v1, v1, 0x4

    and-int/lit8 v1, v1, 0x7

    const/16 v2, 0x28

    shl-int v1, v2, v1

    return v1
.end method

.method public static parseTrueHdSyncframeAudioSampleCount([B)I
    .locals 5
    .param p0, "syncframe"    # [B

    .line 539
    const/4 v0, 0x4

    aget-byte v1, p0, v0

    const/4 v2, -0x8

    const/4 v3, 0x0

    if-ne v1, v2, :cond_3

    const/4 v1, 0x5

    aget-byte v1, p0, v1

    const/16 v2, 0x72

    if-ne v1, v2, :cond_3

    const/4 v1, 0x6

    aget-byte v1, p0, v1

    const/16 v2, 0x6f

    if-ne v1, v2, :cond_3

    const/4 v1, 0x7

    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xfe

    const/16 v4, 0xba

    if-eq v2, v4, :cond_0

    goto :goto_1

    .line 545
    :cond_0
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    const/16 v4, 0xbb

    if-ne v2, v4, :cond_1

    const/4 v3, 0x1

    .line 546
    .local v3, "isMlp":Z
    :cond_1
    if-eqz v3, :cond_2

    const/16 v2, 0x9

    goto :goto_0

    :cond_2
    const/16 v2, 0x8

    :goto_0
    aget-byte v2, p0, v2

    shr-int/lit8 v0, v2, 0x4

    and-int/2addr v0, v1

    const/16 v1, 0x28

    shl-int v0, v1, v0

    return v0

    .line 543
    .end local v3    # "isMlp":Z
    :cond_3
    :goto_1
    return v3
.end method
