.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util;
.super Ljava/lang/Object;
.source "Ac4Util.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util$SyncFrameInfo;
    }
.end annotation


# static fields
.field public static final AC40_SYNCWORD:I = 0xac40

.field public static final AC41_SYNCWORD:I = 0xac41

.field private static final CHANNEL_COUNT_2:I = 0x2

.field public static final HEADER_SIZE_FOR_PARSER:I = 0x10

.field private static final SAMPLE_COUNT:[I

.field public static final SAMPLE_HEADER_SIZE:I = 0x7


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 75
    const/16 v0, 0xe

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util;->SAMPLE_COUNT:[I

    return-void

    :array_0
    .array-data 4
        0x7d2
        0x7d0
        0x780
        0x641
        0x640
        0x3e9
        0x3e8
        0x3c0
        0x320
        0x320
        0x1e0
        0x190
        0x190
        0x800
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAc4SampleHeader(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V
    .locals 3
    .param p0, "size"    # I
    .param p1, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 226
    const/4 v0, 0x7

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 227
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v1, 0x0

    const/16 v2, -0x54

    aput-byte v2, v0, v1

    .line 228
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v1, 0x1

    const/16 v2, 0x40

    aput-byte v2, v0, v1

    .line 229
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v1, 0x2

    const/4 v2, -0x1

    aput-byte v2, v0, v1

    .line 230
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v1, 0x3

    aput-byte v2, v0, v1

    .line 231
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x4

    aput-byte v1, v0, v2

    .line 232
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x5

    aput-byte v1, v0, v2

    .line 233
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    and-int/lit16 v1, p0, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x6

    aput-byte v1, v0, v2

    .line 234
    return-void
.end method

.method public static parseAc4AnnexEFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 12
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "trackId"    # Ljava/lang/String;
    .param p2, "language"    # Ljava/lang/String;
    .param p3, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 105
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 106
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    and-int/lit8 v1, v1, 0x20

    shr-int/lit8 v1, v1, 0x5

    if-ne v1, v0, :cond_0

    const v0, 0xbb80

    goto :goto_0

    :cond_0
    const v0, 0xac44

    :goto_0
    move v7, v0

    .line 107
    .local v7, "sampleRate":I
    const/4 v8, 0x0

    const/4 v10, 0x0

    const-string v2, "audio/ac4"

    const/4 v3, 0x0

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v6, 0x2

    move-object v1, p1

    move-object v11, p2

    move-object v9, p3

    .end local p1    # "trackId":Ljava/lang/String;
    .end local p2    # "language":Ljava/lang/String;
    .end local p3    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .local v1, "trackId":Ljava/lang/String;
    .local v9, "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .local v11, "language":Ljava/lang/String;
    invoke-static/range {v1 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object p1

    return-object p1
.end method

.method public static parseAc4SyncframeAudioSampleCount(Ljava/nio/ByteBuffer;)I
    .locals 3
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;

    .line 216
    const/16 v0, 0x10

    new-array v0, v0, [B

    .line 217
    .local v0, "bufferBytes":[B
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    .line 218
    .local v1, "position":I
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 219
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 220
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-direct {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;-><init>([B)V

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util;->parseAc4SyncframeInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util$SyncFrameInfo;

    move-result-object v2

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util$SyncFrameInfo;->sampleCount:I

    return v2
.end method

.method public static parseAc4SyncframeInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util$SyncFrameInfo;
    .locals 12
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    .line 129
    const/4 v0, 0x0

    .line 130
    .local v0, "headerSize":I
    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v2

    .line 131
    .local v2, "syncWord":I
    const/4 v3, 0x2

    add-int/2addr v0, v3

    .line 132
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    .line 133
    .local v1, "frameSize":I
    add-int/2addr v0, v3

    .line 134
    const v4, 0xffff

    if-ne v1, v4, :cond_0

    .line 135
    const/16 v4, 0x18

    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    .line 136
    add-int/lit8 v0, v0, 0x3

    .line 138
    :cond_0
    add-int/2addr v1, v0

    .line 139
    const v4, 0xac41

    if-ne v2, v4, :cond_1

    .line 140
    add-int/lit8 v1, v1, 0x2

    move v8, v1

    goto :goto_0

    .line 139
    :cond_1
    move v8, v1

    .line 142
    .end local v1    # "frameSize":I
    .local v8, "frameSize":I
    :goto_0
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    .line 143
    .local v1, "bitstreamVersion":I
    const/4 v4, 0x3

    if-ne v1, v4, :cond_2

    .line 144
    invoke-static {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util;->readVariableBits(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;I)I

    move-result v5

    add-int/2addr v1, v5

    move v5, v1

    goto :goto_1

    .line 143
    :cond_2
    move v5, v1

    .line 146
    .end local v1    # "bitstreamVersion":I
    .local v5, "bitstreamVersion":I
    :goto_1
    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    .line 147
    .local v1, "sequenceCounter":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 148
    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v6

    if-lez v6, :cond_3

    .line 149
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 152
    :cond_3
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v3

    const v6, 0xbb80

    const v7, 0xac44

    if-eqz v3, :cond_4

    move v3, v6

    goto :goto_2

    :cond_4
    move v3, v7

    .line 153
    .local v3, "sampleRate":I
    :goto_2
    const/4 v9, 0x4

    invoke-virtual {p0, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v11

    .line 154
    .local v11, "frameRateIndex":I
    const/4 v9, 0x0

    .line 155
    .local v9, "sampleCount":I
    if-ne v3, v7, :cond_5

    const/16 v7, 0xd

    if-ne v11, v7, :cond_5

    .line 156
    sget-object v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util;->SAMPLE_COUNT:[I

    aget v9, v4, v11

    goto :goto_3

    .line 157
    :cond_5
    if-ne v3, v6, :cond_9

    sget-object v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util;->SAMPLE_COUNT:[I

    array-length v6, v6

    if-ge v11, v6, :cond_9

    .line 158
    sget-object v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util;->SAMPLE_COUNT:[I

    aget v9, v6, v11

    .line 159
    rem-int/lit8 v6, v1, 0x5

    const/16 v7, 0xb

    const/16 v10, 0x8

    packed-switch v6, :pswitch_data_0

    goto :goto_3

    .line 172
    :pswitch_0
    if-eq v11, v4, :cond_6

    if-eq v11, v10, :cond_6

    if-ne v11, v7, :cond_9

    .line 173
    :cond_6
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 167
    :pswitch_1
    if-eq v11, v10, :cond_7

    if-ne v11, v7, :cond_9

    .line 168
    :cond_7
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 162
    :pswitch_2
    if-eq v11, v4, :cond_8

    if-ne v11, v10, :cond_9

    .line 163
    :cond_8
    add-int/lit8 v9, v9, 0x1

    .line 180
    :cond_9
    :goto_3
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util$SyncFrameInfo;

    const/4 v6, 0x2

    const/4 v10, 0x0

    move v7, v3

    .end local v3    # "sampleRate":I
    .local v7, "sampleRate":I
    invoke-direct/range {v4 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util$SyncFrameInfo;-><init>(IIIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util$1;)V

    return-object v4

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method

.method public static parseAc4SyncframeSize([BI)I
    .locals 4
    .param p0, "data"    # [B
    .param p1, "syncword"    # I

    .line 191
    array-length v0, p0

    const/4 v1, 0x7

    if-ge v0, v1, :cond_0

    .line 192
    const/4 v0, -0x1

    return v0

    .line 194
    :cond_0
    const/4 v0, 0x2

    .line 195
    .local v0, "headerSize":I
    const/4 v1, 0x2

    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    const/4 v3, 0x3

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v2, v3

    .line 196
    .local v2, "frameSize":I
    add-int/2addr v0, v1

    .line 197
    const v1, 0xffff

    if-ne v2, v1, :cond_1

    .line 198
    const/4 v1, 0x4

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    const/4 v3, 0x5

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v1, v3

    const/4 v3, 0x6

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    or-int v2, v1, v3

    .line 199
    add-int/lit8 v0, v0, 0x3

    .line 201
    :cond_1
    const v1, 0xac41

    if-ne p1, v1, :cond_2

    .line 202
    add-int/lit8 v0, v0, 0x2

    .line 204
    :cond_2
    add-int/2addr v2, v0

    .line 205
    return v2
.end method

.method private static readVariableBits(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;I)I
    .locals 2
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    .param p1, "bitsPerRead"    # I

    .line 237
    const/4 v0, 0x0

    .line 239
    .local v0, "value":I
    :goto_0
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    add-int/2addr v0, v1

    .line 240
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v1

    if-nez v1, :cond_0

    .line 241
    nop

    .line 246
    return v0

    .line 243
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 244
    shl-int/2addr v0, p1

    goto :goto_0
.end method
