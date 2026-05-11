.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;
.super Ljava/lang/Object;
.source "MpegAudioHeader.java"


# static fields
.field private static final BITRATE_V1_L1:[I

.field private static final BITRATE_V1_L2:[I

.field private static final BITRATE_V1_L3:[I

.field private static final BITRATE_V2:[I

.field private static final BITRATE_V2_L1:[I

.field public static final MAX_FRAME_SIZE_BYTES:I = 0x1000

.field private static final MIME_TYPE_BY_LAYER:[Ljava/lang/String;

.field private static final SAMPLES_PER_FRAME_L1:I = 0x180

.field private static final SAMPLES_PER_FRAME_L2:I = 0x480

.field private static final SAMPLES_PER_FRAME_L3_V1:I = 0x480

.field private static final SAMPLES_PER_FRAME_L3_V2:I = 0x240

.field private static final SAMPLING_RATE_V1:[I


# instance fields
.field public bitrate:I

.field public channels:I

.field public frameSize:I

.field public mimeType:Ljava/lang/String;

.field public sampleRate:I

.field public samplesPerFrame:I

.field public version:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 35
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "audio/mpeg-L1"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "audio/mpeg-L2"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "audio/mpeg"

    aput-object v2, v0, v1

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->MIME_TYPE_BY_LAYER:[Ljava/lang/String;

    .line 37
    const v0, 0xbb80

    const/16 v1, 0x7d00

    const v2, 0xac44

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->SAMPLING_RATE_V1:[I

    .line 38
    const/16 v0, 0xe

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->BITRATE_V1_L1:[I

    .line 42
    new-array v1, v0, [I

    fill-array-data v1, :array_1

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->BITRATE_V2_L1:[I

    .line 46
    new-array v1, v0, [I

    fill-array-data v1, :array_2

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->BITRATE_V1_L2:[I

    .line 50
    new-array v1, v0, [I

    fill-array-data v1, :array_3

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->BITRATE_V1_L3:[I

    .line 54
    new-array v0, v0, [I

    fill-array-data v0, :array_4

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->BITRATE_V2:[I

    return-void

    :array_0
    .array-data 4
        0x7d00
        0xfa00
        0x17700
        0x1f400
        0x27100
        0x2ee00
        0x36b00
        0x3e800
        0x46500
        0x4e200
        0x55f00
        0x5dc00
        0x65900
        0x6d600
    .end array-data

    :array_1
    .array-data 4
        0x7d00
        0xbb80
        0xdac0
        0xfa00
        0x13880
        0x17700
        0x1b580
        0x1f400
        0x23280
        0x27100
        0x2af80
        0x2ee00
        0x36b00
        0x3e800
    .end array-data

    :array_2
    .array-data 4
        0x7d00
        0xbb80
        0xdac0
        0xfa00
        0x13880
        0x17700
        0x1b580
        0x1f400
        0x27100
        0x2ee00
        0x36b00
        0x3e800
        0x4e200
        0x5dc00
    .end array-data

    :array_3
    .array-data 4
        0x7d00
        0x9c40
        0xbb80
        0xdac0
        0xfa00
        0x13880
        0x17700
        0x1b580
        0x1f400
        0x27100
        0x2ee00
        0x36b00
        0x3e800
        0x4e200
    .end array-data

    :array_4
    .array-data 4
        0x1f40
        0x3e80
        0x5dc0
        0x7d00
        0x9c40
        0xbb80
        0xdac0
        0xfa00
        0x13880
        0x17700
        0x1b580
        0x1f400
        0x23280
        0x27100
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getFrameSampleCount(I)I
    .locals 7
    .param p0, "header"    # I

    .line 134
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->isMagicPresent(I)Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    .line 135
    return v1

    .line 138
    :cond_0
    ushr-int/lit8 v0, p0, 0x13

    const/4 v2, 0x3

    and-int/2addr v0, v2

    .line 139
    .local v0, "version":I
    const/4 v3, 0x1

    if-ne v0, v3, :cond_1

    .line 140
    return v1

    .line 143
    :cond_1
    ushr-int/lit8 v3, p0, 0x11

    and-int/2addr v3, v2

    .line 144
    .local v3, "layer":I
    if-nez v3, :cond_2

    .line 145
    return v1

    .line 149
    :cond_2
    ushr-int/lit8 v4, p0, 0xc

    const/16 v5, 0xf

    and-int/2addr v4, v5

    .line 150
    .local v4, "bitrateIndex":I
    ushr-int/lit8 v6, p0, 0xa

    and-int/2addr v6, v2

    .line 151
    .local v6, "samplingRateIndex":I
    if-eqz v4, :cond_4

    if-eq v4, v5, :cond_4

    if-ne v6, v2, :cond_3

    goto :goto_0

    .line 155
    :cond_3
    invoke-static {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->getFrameSizeInSamples(II)I

    move-result v1

    return v1

    .line 152
    :cond_4
    :goto_0
    return v1
.end method

.method public static getFrameSize(I)I
    .locals 10
    .param p0, "header"    # I

    .line 69
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->isMagicPresent(I)Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    .line 70
    return v1

    .line 73
    :cond_0
    ushr-int/lit8 v0, p0, 0x13

    const/4 v2, 0x3

    and-int/2addr v0, v2

    .line 74
    .local v0, "version":I
    const/4 v3, 0x1

    if-ne v0, v3, :cond_1

    .line 75
    return v1

    .line 78
    :cond_1
    ushr-int/lit8 v4, p0, 0x11

    and-int/2addr v4, v2

    .line 79
    .local v4, "layer":I
    if-nez v4, :cond_2

    .line 80
    return v1

    .line 83
    :cond_2
    ushr-int/lit8 v5, p0, 0xc

    const/16 v6, 0xf

    and-int/2addr v5, v6

    .line 84
    .local v5, "bitrateIndex":I
    if-eqz v5, :cond_d

    if-ne v5, v6, :cond_3

    goto :goto_5

    .line 89
    :cond_3
    ushr-int/lit8 v6, p0, 0xa

    and-int/2addr v6, v2

    .line 90
    .local v6, "samplingRateIndex":I
    if-ne v6, v2, :cond_4

    .line 91
    return v1

    .line 94
    :cond_4
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->SAMPLING_RATE_V1:[I

    aget v1, v1, v6

    .line 95
    .local v1, "samplingRate":I
    const/4 v7, 0x2

    if-ne v0, v7, :cond_5

    .line 97
    div-int/lit8 v1, v1, 0x2

    goto :goto_0

    .line 98
    :cond_5
    if-nez v0, :cond_6

    .line 100
    div-int/lit8 v1, v1, 0x4

    .line 104
    :cond_6
    :goto_0
    ushr-int/lit8 v8, p0, 0x9

    and-int/2addr v8, v3

    .line 105
    .local v8, "padding":I
    if-ne v4, v2, :cond_8

    .line 107
    if-ne v0, v2, :cond_7

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->BITRATE_V1_L1:[I

    add-int/lit8 v3, v5, -0x1

    aget v2, v2, v3

    goto :goto_1

    :cond_7
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->BITRATE_V2_L1:[I

    add-int/lit8 v3, v5, -0x1

    aget v2, v2, v3

    .line 108
    .local v2, "bitrate":I
    :goto_1
    mul-int/lit8 v3, v2, 0xc

    div-int/2addr v3, v1

    add-int/2addr v3, v8

    mul-int/lit8 v3, v3, 0x4

    return v3

    .line 111
    .end local v2    # "bitrate":I
    :cond_8
    if-ne v0, v2, :cond_a

    .line 112
    if-ne v4, v7, :cond_9

    sget-object v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->BITRATE_V1_L2:[I

    add-int/lit8 v9, v5, -0x1

    aget v7, v7, v9

    goto :goto_2

    :cond_9
    sget-object v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->BITRATE_V1_L3:[I

    add-int/lit8 v9, v5, -0x1

    aget v7, v7, v9

    .local v7, "bitrate":I
    :goto_2
    goto :goto_3

    .line 115
    .end local v7    # "bitrate":I
    :cond_a
    sget-object v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->BITRATE_V2:[I

    add-int/lit8 v9, v5, -0x1

    aget v7, v7, v9

    .line 119
    .restart local v7    # "bitrate":I
    :goto_3
    if-ne v0, v2, :cond_b

    .line 121
    mul-int/lit16 v2, v7, 0x90

    div-int/2addr v2, v1

    add-int/2addr v2, v8

    return v2

    .line 124
    :cond_b
    if-ne v4, v3, :cond_c

    const/16 v2, 0x48

    goto :goto_4

    :cond_c
    const/16 v2, 0x90

    :goto_4
    mul-int/2addr v2, v7

    div-int/2addr v2, v1

    add-int/2addr v2, v8

    return v2

    .line 86
    .end local v1    # "samplingRate":I
    .end local v6    # "samplingRateIndex":I
    .end local v7    # "bitrate":I
    .end local v8    # "padding":I
    :cond_d
    :goto_5
    return v1
.end method

.method private static getFrameSizeInSamples(II)I
    .locals 2
    .param p0, "version"    # I
    .param p1, "layer"    # I

    .line 233
    const/16 v0, 0x480

    packed-switch p1, :pswitch_data_0

    .line 241
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 239
    :pswitch_0
    const/16 v0, 0x180

    return v0

    .line 237
    :pswitch_1
    return v0

    .line 235
    :pswitch_2
    const/4 v1, 0x3

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x240

    :goto_0
    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static isMagicPresent(I)Z
    .locals 2
    .param p0, "header"    # I

    .line 229
    const/high16 v0, -0x200000

    and-int v1, p0, v0

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static populateHeader(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;)Z
    .locals 14
    .param p0, "headerData"    # I
    .param p1, "header"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    .line 167
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->isMagicPresent(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 168
    return v1

    .line 171
    :cond_0
    ushr-int/lit8 v0, p0, 0x13

    const/4 v2, 0x3

    and-int/lit8 v4, v0, 0x3

    .line 172
    .local v4, "version":I
    const/4 v0, 0x1

    if-ne v4, v0, :cond_1

    .line 173
    return v1

    .line 176
    :cond_1
    ushr-int/lit8 v3, p0, 0x11

    and-int/lit8 v11, v3, 0x3

    .line 177
    .local v11, "layer":I
    if-nez v11, :cond_2

    .line 178
    return v1

    .line 181
    :cond_2
    ushr-int/lit8 v3, p0, 0xc

    const/16 v5, 0xf

    and-int/lit8 v12, v3, 0xf

    .line 182
    .local v12, "bitrateIndex":I
    if-eqz v12, :cond_d

    if-ne v12, v5, :cond_3

    move-object v3, p1

    goto/16 :goto_6

    .line 187
    :cond_3
    ushr-int/lit8 v3, p0, 0xa

    and-int/lit8 v13, v3, 0x3

    .line 188
    .local v13, "samplingRateIndex":I
    if-ne v13, v2, :cond_4

    .line 189
    return v1

    .line 192
    :cond_4
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->SAMPLING_RATE_V1:[I

    aget v1, v1, v13

    .line 193
    .local v1, "sampleRate":I
    const/4 v3, 0x2

    if-ne v4, v3, :cond_5

    .line 195
    div-int/lit8 v1, v1, 0x2

    move v7, v1

    goto :goto_0

    .line 196
    :cond_5
    if-nez v4, :cond_6

    .line 198
    div-int/lit8 v1, v1, 0x4

    move v7, v1

    goto :goto_0

    .line 196
    :cond_6
    move v7, v1

    .line 201
    .end local v1    # "sampleRate":I
    .local v7, "sampleRate":I
    :goto_0
    ushr-int/lit8 v1, p0, 0x9

    and-int/2addr v1, v0

    .line 204
    .local v1, "padding":I
    invoke-static {v4, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->getFrameSizeInSamples(II)I

    move-result v10

    .line 205
    .local v10, "samplesPerFrame":I
    if-ne v11, v2, :cond_8

    .line 207
    if-ne v4, v2, :cond_7

    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->BITRATE_V1_L1:[I

    add-int/lit8 v6, v12, -0x1

    aget v5, v5, v6

    goto :goto_1

    :cond_7
    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->BITRATE_V2_L1:[I

    add-int/lit8 v6, v12, -0x1

    aget v5, v5, v6

    .line 208
    .local v5, "bitrate":I
    :goto_1
    mul-int/lit8 v6, v5, 0xc

    div-int/2addr v6, v7

    add-int/2addr v6, v1

    mul-int/lit8 v6, v6, 0x4

    move v9, v5

    .local v6, "frameSize":I
    goto :goto_4

    .line 211
    .end local v5    # "bitrate":I
    .end local v6    # "frameSize":I
    :cond_8
    if-ne v4, v2, :cond_a

    .line 213
    if-ne v11, v3, :cond_9

    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->BITRATE_V1_L2:[I

    add-int/lit8 v6, v12, -0x1

    aget v5, v5, v6

    goto :goto_2

    :cond_9
    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->BITRATE_V1_L3:[I

    add-int/lit8 v6, v12, -0x1

    aget v5, v5, v6

    .line 214
    .restart local v5    # "bitrate":I
    :goto_2
    mul-int/lit16 v6, v5, 0x90

    div-int/2addr v6, v7

    add-int/2addr v6, v1

    move v9, v5

    .restart local v6    # "frameSize":I
    goto :goto_4

    .line 217
    .end local v5    # "bitrate":I
    .end local v6    # "frameSize":I
    :cond_a
    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->BITRATE_V2:[I

    add-int/lit8 v6, v12, -0x1

    aget v5, v5, v6

    .line 218
    .restart local v5    # "bitrate":I
    if-ne v11, v0, :cond_b

    const/16 v6, 0x48

    goto :goto_3

    :cond_b
    const/16 v6, 0x90

    :goto_3
    mul-int/2addr v6, v5

    div-int/2addr v6, v7

    add-int/2addr v6, v1

    move v9, v5

    .line 222
    .end local v5    # "bitrate":I
    .restart local v6    # "frameSize":I
    .local v9, "bitrate":I
    :goto_4
    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->MIME_TYPE_BY_LAYER:[Ljava/lang/String;

    rsub-int/lit8 v8, v11, 0x3

    aget-object v5, v5, v8

    .line 223
    .local v5, "mimeType":Ljava/lang/String;
    shr-int/lit8 v8, p0, 0x6

    and-int/2addr v8, v2

    if-ne v8, v2, :cond_c

    move v8, v0

    goto :goto_5

    :cond_c
    move v8, v3

    .line 224
    .local v8, "channels":I
    :goto_5
    move-object v3, p1

    .end local p1    # "header":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;
    .local v3, "header":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;
    invoke-direct/range {v3 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->setValues(ILjava/lang/String;IIIII)V

    .line 225
    return v0

    .line 182
    .end local v1    # "padding":I
    .end local v3    # "header":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;
    .end local v5    # "mimeType":Ljava/lang/String;
    .end local v6    # "frameSize":I
    .end local v7    # "sampleRate":I
    .end local v8    # "channels":I
    .end local v9    # "bitrate":I
    .end local v10    # "samplesPerFrame":I
    .end local v13    # "samplingRateIndex":I
    .restart local p1    # "header":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;
    :cond_d
    move-object v3, p1

    .line 184
    .end local p1    # "header":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;
    .restart local v3    # "header":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;
    :goto_6
    return v1
.end method

.method private setValues(ILjava/lang/String;IIIII)V
    .locals 0
    .param p1, "version"    # I
    .param p2, "mimeType"    # Ljava/lang/String;
    .param p3, "frameSize"    # I
    .param p4, "sampleRate"    # I
    .param p5, "channels"    # I
    .param p6, "bitrate"    # I
    .param p7, "samplesPerFrame"    # I

    .line 267
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->version:I

    .line 268
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->mimeType:Ljava/lang/String;

    .line 269
    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->frameSize:I

    .line 270
    iput p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->sampleRate:I

    .line 271
    iput p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->channels:I

    .line 272
    iput p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->bitrate:I

    .line 273
    iput p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->samplesPerFrame:I

    .line 274
    return-void
.end method
