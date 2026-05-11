.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;
.super Ljava/lang/Object;
.source "MatroskaExtractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Track"
.end annotation


# static fields
.field private static final DEFAULT_MAX_CLL:I = 0x3e8

.field private static final DEFAULT_MAX_FALL:I = 0xc8

.field private static final DISPLAY_UNIT_PIXELS:I = 0x0

.field private static final MAX_CHROMATICITY:I = 0xc350


# instance fields
.field public audioBitDepth:I

.field public channelCount:I

.field public codecDelayNs:J

.field public codecId:Ljava/lang/String;

.field public codecPrivate:[B

.field public colorRange:I

.field public colorSpace:I

.field public colorTransfer:I

.field public cryptoData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

.field public defaultSampleDurationNs:I

.field public displayHeight:I

.field public displayUnit:I

.field public displayWidth:I

.field public drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

.field public flagDefault:Z

.field public flagForced:Z

.field public hasColorInfo:Z

.field public hasContentEncryption:Z

.field public height:I

.field private language:Ljava/lang/String;

.field public maxBlockAdditionId:I

.field public maxContentLuminance:I

.field public maxFrameAverageLuminance:I

.field public maxMasteringLuminance:F

.field public minMasteringLuminance:F

.field public nalUnitLengthFieldLength:I

.field public name:Ljava/lang/String;

.field public number:I

.field public output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

.field public primaryBChromaticityX:F

.field public primaryBChromaticityY:F

.field public primaryGChromaticityX:F

.field public primaryGChromaticityY:F

.field public primaryRChromaticityX:F

.field public primaryRChromaticityY:F

.field public projectionData:[B

.field public projectionPosePitch:F

.field public projectionPoseRoll:F

.field public projectionPoseYaw:F

.field public projectionType:I

.field public sampleRate:I

.field public sampleStrippedBytes:[B

.field public seekPreRollNs:J

.field public stereoMode:I

.field public trueHdSampleRechunker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$TrueHdSampleRechunker;

.field public type:I

.field public whitePointChromaticityX:F

.field public whitePointChromaticityY:F

.field public width:I


# direct methods
.method private constructor <init>()V
    .locals 4

    .line 1843
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1871
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->width:I

    .line 1872
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->height:I

    .line 1873
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->displayWidth:I

    .line 1874
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->displayHeight:I

    .line 1875
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->displayUnit:I

    .line 1876
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionType:I

    .line 1877
    const/4 v2, 0x0

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionPoseYaw:F

    .line 1878
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionPosePitch:F

    .line 1879
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionPoseRoll:F

    .line 1880
    const/4 v2, 0x0

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionData:[B

    .line 1881
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->stereoMode:I

    .line 1883
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->hasColorInfo:Z

    .line 1884
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->colorSpace:I

    .line 1886
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->colorTransfer:I

    .line 1888
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->colorRange:I

    .line 1890
    const/16 v1, 0x3e8

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->maxContentLuminance:I

    .line 1891
    const/16 v1, 0xc8

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->maxFrameAverageLuminance:I

    .line 1892
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryRChromaticityX:F

    .line 1893
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryRChromaticityY:F

    .line 1894
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryGChromaticityX:F

    .line 1895
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryGChromaticityY:F

    .line 1896
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryBChromaticityX:F

    .line 1897
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryBChromaticityY:F

    .line 1898
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->whitePointChromaticityX:F

    .line 1899
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->whitePointChromaticityY:F

    .line 1900
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->maxMasteringLuminance:F

    .line 1901
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->minMasteringLuminance:F

    .line 1904
    const/4 v1, 0x1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->channelCount:I

    .line 1905
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->audioBitDepth:I

    .line 1906
    const/16 v0, 0x1f40

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->sampleRate:I

    .line 1907
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecDelayNs:J

    .line 1908
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->seekPreRollNs:J

    .line 1913
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->flagDefault:Z

    .line 1914
    const-string v0, "eng"

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->language:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$1;)V
    .locals 0
    .param p1, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$1;

    .line 1843
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;-><init>()V

    return-void
.end method

.method static synthetic access$202(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;
    .param p1, "x1"    # Ljava/lang/String;

    .line 1843
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->language:Ljava/lang/String;

    return-object p1
.end method

.method private getHdrStaticInfo()[B
    .locals 5

    .line 2186
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryRChromaticityX:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryRChromaticityY:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryGChromaticityX:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryGChromaticityY:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryBChromaticityX:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryBChromaticityY:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->whitePointChromaticityX:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->whitePointChromaticityY:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->maxMasteringLuminance:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->minMasteringLuminance:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    goto :goto_0

    .line 2195
    :cond_0
    const/16 v0, 0x19

    new-array v0, v0, [B

    .line 2196
    .local v0, "hdrStaticInfoData":[B
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 2197
    .local v1, "hdrStaticInfo":Ljava/nio/ByteBuffer;
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 2198
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryRChromaticityX:F

    const v3, 0x47435000    # 50000.0f

    mul-float/2addr v2, v3

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v2, v4

    float-to-int v2, v2

    int-to-short v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 2199
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryRChromaticityY:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    float-to-int v2, v2

    int-to-short v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 2200
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryGChromaticityX:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    float-to-int v2, v2

    int-to-short v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 2201
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryGChromaticityY:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    float-to-int v2, v2

    int-to-short v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 2202
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryBChromaticityX:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    float-to-int v2, v2

    int-to-short v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 2203
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryBChromaticityY:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    float-to-int v2, v2

    int-to-short v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 2204
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->whitePointChromaticityX:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    float-to-int v2, v2

    int-to-short v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 2205
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->whitePointChromaticityY:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    float-to-int v2, v2

    int-to-short v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 2206
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->maxMasteringLuminance:F

    add-float/2addr v2, v4

    float-to-int v2, v2

    int-to-short v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 2207
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->minMasteringLuminance:F

    add-float/2addr v2, v4

    float-to-int v2, v2

    int-to-short v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 2208
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->maxContentLuminance:I

    int-to-short v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 2209
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->maxFrameAverageLuminance:I

    int-to-short v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 2210
    return-object v0

    .line 2192
    .end local v0    # "hdrStaticInfoData":[B
    .end local v1    # "hdrStaticInfo":Ljava/nio/ByteBuffer;
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private static parseFourCcPrivate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Landroid/util/Pair;
    .locals 9
    .param p0, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "[B>;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 2224
    const/16 v0, 0x10

    :try_start_0
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 2225
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLittleEndianUnsignedInt()J

    move-result-wide v0

    .line 2226
    .local v0, "compression":J
    const-wide/32 v2, 0x58564944

    cmp-long v2, v0, v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 2227
    new-instance v2, Landroid/util/Pair;

    const-string/jumbo v4, "video/divx"

    invoke-direct {v2, v4, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2

    .line 2228
    :cond_0
    const-wide/32 v4, 0x33363248

    cmp-long v2, v0, v4

    if-nez v2, :cond_1

    .line 2229
    new-instance v2, Landroid/util/Pair;

    const-string/jumbo v4, "video/3gpp"

    invoke-direct {v2, v4, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2

    .line 2230
    :cond_1
    const-wide/32 v4, 0x31435657

    cmp-long v2, v0, v4

    if-nez v2, :cond_4

    .line 2233
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v2

    add-int/lit8 v2, v2, 0x14

    .line 2234
    .local v2, "startOffset":I
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    .line 2235
    .local v3, "bufferData":[B
    move v4, v2

    .local v4, "offset":I
    :goto_0
    array-length v5, v3

    add-int/lit8 v5, v5, -0x4

    if-ge v4, v5, :cond_3

    .line 2236
    aget-byte v5, v3, v4

    if-nez v5, :cond_2

    add-int/lit8 v5, v4, 0x1

    aget-byte v5, v3, v5

    if-nez v5, :cond_2

    add-int/lit8 v5, v4, 0x2

    aget-byte v5, v3, v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_2

    add-int/lit8 v5, v4, 0x3

    aget-byte v5, v3, v5

    const/16 v6, 0xf

    if-ne v5, v6, :cond_2

    .line 2241
    array-length v5, v3

    invoke-static {v3, v4, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    .line 2242
    .local v5, "initializationData":[B
    new-instance v6, Landroid/util/Pair;

    const-string/jumbo v7, "video/wvc1"

    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    invoke-direct {v6, v7, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v6

    .line 2235
    .end local v5    # "initializationData":[B
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 2245
    .end local v4    # "offset":I
    :cond_3
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v5, "Failed to find FourCC VC1 initialization data"

    invoke-direct {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    .end local p0    # "buffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    throw v4
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2249
    .end local v0    # "compression":J
    .end local v2    # "startOffset":I
    .end local v3    # "bufferData":[B
    .restart local p0    # "buffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    :cond_4
    nop

    .line 2251
    const-string v0, "MatroskaExtractor"

    const-string v1, "Unknown FourCC. Setting mimeType to video/x-unknown"

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 2252
    new-instance v0, Landroid/util/Pair;

    const-string/jumbo v1, "video/x-unknown"

    invoke-direct {v0, v1, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 2247
    :catch_0
    move-exception v0

    .line 2248
    .local v0, "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v2, "Error parsing FourCC private data"

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static parseMsAcmCodecPrivate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Z
    .locals 8
    .param p0, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 2314
    :try_start_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLittleEndianUnsignedShort()I

    move-result v0

    .line 2315
    .local v0, "formatTag":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 2316
    return v1

    .line 2317
    :cond_0
    const v2, 0xfffe

    const/4 v3, 0x0

    if-ne v0, v2, :cond_2

    .line 2318
    const/16 v2, 0x18

    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 2319
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLong()J

    move-result-wide v4

    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->access$400()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->getMostSignificantBits()J

    move-result-wide v6

    cmp-long v2, v4, v6

    if-nez v2, :cond_1

    .line 2320
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLong()J

    move-result-wide v4

    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->access$400()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->getLeastSignificantBits()J

    move-result-wide v6
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    cmp-long v2, v4, v6

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    move v1, v3

    .line 2319
    :goto_0
    return v1

    .line 2322
    :cond_2
    return v3

    .line 2324
    .end local v0    # "formatTag":I
    :catch_0
    move-exception v0

    .line 2325
    .local v0, "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v2, "Error parsing MS/ACM codec private"

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static parseVorbisCodecPrivate([B)Ljava/util/List;
    .locals 9
    .param p0, "codecPrivate"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 2264
    const-string v0, "Error parsing vorbis codec private"

    const/4 v1, 0x0

    :try_start_0
    aget-byte v2, p0, v1

    const/4 v3, 0x2

    if-ne v2, v3, :cond_5

    .line 2267
    const/4 v2, 0x1

    .line 2268
    .local v2, "offset":I
    const/4 v4, 0x0

    .line 2269
    .local v4, "vorbisInfoLength":I
    :goto_0
    aget-byte v5, p0, v2

    const/4 v6, -0x1

    if-ne v5, v6, :cond_0

    .line 2270
    add-int/lit16 v4, v4, 0xff

    .line 2271
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2273
    :cond_0
    add-int/lit8 v5, v2, 0x1

    .end local v2    # "offset":I
    .local v5, "offset":I
    aget-byte v2, p0, v2

    add-int/2addr v4, v2

    .line 2275
    const/4 v2, 0x0

    .line 2276
    .local v2, "vorbisSkipLength":I
    :goto_1
    aget-byte v7, p0, v5

    if-ne v7, v6, :cond_1

    .line 2277
    add-int/lit16 v2, v2, 0xff

    .line 2278
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 2280
    :cond_1
    add-int/lit8 v6, v5, 0x1

    .end local v5    # "offset":I
    .local v6, "offset":I
    aget-byte v5, p0, v5

    add-int/2addr v2, v5

    .line 2282
    aget-byte v5, p0, v6

    const/4 v7, 0x1

    if-ne v5, v7, :cond_4

    .line 2285
    new-array v5, v4, [B

    .line 2286
    .local v5, "vorbisInfo":[B
    invoke-static {p0, v6, v5, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2287
    add-int/2addr v6, v4

    .line 2288
    aget-byte v7, p0, v6

    const/4 v8, 0x3

    if-ne v7, v8, :cond_3

    .line 2291
    add-int/2addr v6, v2

    .line 2292
    aget-byte v7, p0, v6

    const/4 v8, 0x5

    if-ne v7, v8, :cond_2

    .line 2295
    array-length v7, p0

    sub-int/2addr v7, v6

    new-array v7, v7, [B

    .line 2296
    .local v7, "vorbisBooks":[B
    array-length v8, p0

    sub-int/2addr v8, v6

    invoke-static {p0, v6, v7, v1, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2297
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 2298
    .local v1, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2299
    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2300
    return-object v1

    .line 2293
    .end local v1    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .end local v7    # "vorbisBooks":[B
    :cond_2
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    .end local p0    # "codecPrivate":[B
    throw v1

    .line 2289
    .restart local p0    # "codecPrivate":[B
    :cond_3
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    .end local p0    # "codecPrivate":[B
    throw v1

    .line 2283
    .end local v5    # "vorbisInfo":[B
    .restart local p0    # "codecPrivate":[B
    :cond_4
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    .end local p0    # "codecPrivate":[B
    throw v1

    .line 2265
    .end local v2    # "vorbisSkipLength":I
    .end local v4    # "vorbisInfoLength":I
    .end local v6    # "offset":I
    .restart local p0    # "codecPrivate":[B
    :cond_5
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    .end local p0    # "codecPrivate":[B
    throw v1
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2301
    .restart local p0    # "codecPrivate":[B
    :catch_0
    move-exception v1

    .line 2302
    .local v1, "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    invoke-direct {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v2
.end method


# virtual methods
.method public initializeOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;I)V
    .locals 33
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;
    .param p2, "trackId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 1923
    move-object/from16 v0, p0

    const/4 v1, -0x1

    .line 1924
    .local v1, "maxInputSize":I
    const/4 v2, -0x1

    .line 1925
    .local v2, "pcmEncoding":I
    const/4 v3, 0x0

    .line 1926
    .local v3, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecId:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v6, 0x4

    const/4 v7, 0x1

    const/16 v8, 0x8

    const/4 v9, 0x0

    const/4 v10, 0x3

    const/4 v11, 0x2

    const/4 v12, -0x1

    sparse-switch v5, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v5, "A_OPUS"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0xc

    goto/16 :goto_1

    :sswitch_1
    const-string v5, "A_FLAC"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0x16

    goto/16 :goto_1

    :sswitch_2
    const-string v5, "A_EAC3"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0x11

    goto/16 :goto_1

    :sswitch_3
    const-string v5, "V_MPEG2"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v10

    goto/16 :goto_1

    :sswitch_4
    const-string v5, "S_TEXT/UTF8"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0x19

    goto/16 :goto_1

    :sswitch_5
    const-string v5, "V_MPEGH/ISO/HEVC"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v8

    goto/16 :goto_1

    :sswitch_6
    const-string v5, "S_TEXT/ASS"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0x1a

    goto/16 :goto_1

    :sswitch_7
    const-string v5, "A_PCM/INT/LIT"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0x18

    goto/16 :goto_1

    :sswitch_8
    const-string v5, "A_DTS/EXPRESS"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0x14

    goto/16 :goto_1

    :sswitch_9
    const-string v5, "V_THEORA"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0xa

    goto/16 :goto_1

    :sswitch_a
    const-string v5, "S_HDMV/PGS"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0x1c

    goto/16 :goto_1

    :sswitch_b
    const-string v5, "V_VP9"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v7

    goto/16 :goto_1

    :sswitch_c
    const-string v5, "V_VP8"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v9

    goto/16 :goto_1

    :sswitch_d
    const-string v5, "V_AV1"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v11

    goto/16 :goto_1

    :sswitch_e
    const-string v5, "A_DTS"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0x13

    goto/16 :goto_1

    :sswitch_f
    const-string v5, "A_AC3"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0x10

    goto/16 :goto_1

    :sswitch_10
    const-string v5, "A_AAC"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0xd

    goto/16 :goto_1

    :sswitch_11
    const-string v5, "A_DTS/LOSSLESS"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0x15

    goto/16 :goto_1

    :sswitch_12
    const-string v5, "S_VOBSUB"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0x1b

    goto/16 :goto_1

    :sswitch_13
    const-string v5, "V_MPEG4/ISO/AVC"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x7

    goto/16 :goto_1

    :sswitch_14
    const-string v5, "V_MPEG4/ISO/ASP"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x5

    goto/16 :goto_1

    :sswitch_15
    const-string v5, "S_DVBSUB"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0x1d

    goto :goto_1

    :sswitch_16
    const-string v5, "V_MS/VFW/FOURCC"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0x9

    goto :goto_1

    :sswitch_17
    const-string v5, "A_MPEG/L3"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0xf

    goto :goto_1

    :sswitch_18
    const-string v5, "A_MPEG/L2"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0xe

    goto :goto_1

    :sswitch_19
    const-string v5, "A_VORBIS"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0xb

    goto :goto_1

    :sswitch_1a
    const-string v5, "A_TRUEHD"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0x12

    goto :goto_1

    :sswitch_1b
    const-string v5, "A_MS/ACM"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0x17

    goto :goto_1

    :sswitch_1c
    const-string v5, "V_MPEG4/ISO/SP"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v6

    goto :goto_1

    :sswitch_1d
    const-string v5, "V_MPEG4/ISO/AP"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x6

    goto :goto_1

    :goto_0
    move v4, v12

    :goto_1
    const-string v5, ". Setting mimeType to "

    const-string v13, "Unsupported PCM bit depth: "

    const-string v14, "MatroskaExtractor"

    packed-switch v4, :pswitch_data_0

    .line 2061
    move-object/from16 v4, p1

    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v6, "Unrecognized codec identifier."

    invoke-direct {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 2055
    :pswitch_0
    const-string v4, "application/dvbsubs"

    .line 2057
    .local v4, "mimeType":Ljava/lang/String;
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecPrivate:[B

    aget-byte v5, v5, v9

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecPrivate:[B

    aget-byte v8, v8, v7

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecPrivate:[B

    aget-byte v13, v13, v11

    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecPrivate:[B

    aget-byte v14, v14, v10

    new-array v6, v6, [B

    aput-byte v5, v6, v9

    aput-byte v8, v6, v7

    aput-byte v13, v6, v11

    aput-byte v14, v6, v10

    invoke-static {v6}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 2059
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 2052
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_1
    const-string v4, "application/pgs"

    .line 2053
    .restart local v4    # "mimeType":Ljava/lang/String;
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 2048
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_2
    const-string v4, "application/vobsub"

    .line 2049
    .restart local v4    # "mimeType":Ljava/lang/String;
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecPrivate:[B

    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 2050
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 2045
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_3
    const-string/jumbo v4, "text/x-ssa"

    .line 2046
    .restart local v4    # "mimeType":Ljava/lang/String;
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 2042
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_4
    const-string v4, "application/x-subrip"

    .line 2043
    .restart local v4    # "mimeType":Ljava/lang/String;
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 2032
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_5
    const-string v4, "audio/raw"

    .line 2033
    .restart local v4    # "mimeType":Ljava/lang/String;
    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->audioBitDepth:I

    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getPcmEncoding(I)I

    move-result v2

    .line 2034
    if-nez v2, :cond_1

    .line 2035
    const/4 v2, -0x1

    .line 2036
    const-string v4, "audio/x-unknown"

    .line 2037
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->audioBitDepth:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v14, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 2034
    :cond_1
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 2017
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_6
    const-string v4, "audio/raw"

    .line 2018
    .restart local v4    # "mimeType":Ljava/lang/String;
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecPrivate:[B

    invoke-direct {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([B)V

    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->parseMsAcmCodecPrivate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 2019
    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->audioBitDepth:I

    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getPcmEncoding(I)I

    move-result v2

    .line 2020
    if-nez v2, :cond_2

    .line 2021
    const/4 v2, -0x1

    .line 2022
    const-string v4, "audio/x-unknown"

    .line 2023
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->audioBitDepth:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v14, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 2020
    :cond_2
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 2027
    :cond_3
    const-string v4, "audio/x-unknown"

    .line 2028
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Non-PCM MS/ACM is unsupported. Setting mimeType to "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v14, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 2030
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 2013
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_7
    const-string v4, "audio/flac"

    .line 2014
    .restart local v4    # "mimeType":Ljava/lang/String;
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecPrivate:[B

    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 2015
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 2010
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_8
    const-string v4, "audio/vnd.dts.hd"

    .line 2011
    .restart local v4    # "mimeType":Ljava/lang/String;
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 2007
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_9
    const-string v4, "audio/vnd.dts"

    .line 2008
    .restart local v4    # "mimeType":Ljava/lang/String;
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 2002
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_a
    const-string v4, "audio/true-hd"

    .line 2003
    .restart local v4    # "mimeType":Ljava/lang/String;
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$TrueHdSampleRechunker;

    invoke-direct {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$TrueHdSampleRechunker;-><init>()V

    iput-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->trueHdSampleRechunker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$TrueHdSampleRechunker;

    .line 2004
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 1999
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_b
    const-string v4, "audio/eac3"

    .line 2000
    .restart local v4    # "mimeType":Ljava/lang/String;
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 1996
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_c
    const-string v4, "audio/ac3"

    .line 1997
    .restart local v4    # "mimeType":Ljava/lang/String;
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 1992
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_d
    const-string v4, "audio/mpeg"

    .line 1993
    .restart local v4    # "mimeType":Ljava/lang/String;
    const/16 v1, 0x1000

    .line 1994
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 1988
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_e
    const-string v4, "audio/mpeg-L2"

    .line 1989
    .restart local v4    # "mimeType":Ljava/lang/String;
    const/16 v1, 0x1000

    .line 1990
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 1984
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_f
    const-string v4, "audio/mp4a-latm"

    .line 1985
    .restart local v4    # "mimeType":Ljava/lang/String;
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecPrivate:[B

    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 1986
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 1974
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_10
    const-string v4, "audio/opus"

    .line 1975
    .restart local v4    # "mimeType":Ljava/lang/String;
    const/16 v1, 0x1680

    .line 1976
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v10}, Ljava/util/ArrayList;-><init>(I)V

    move-object v3, v5

    .line 1977
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecPrivate:[B

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1978
    nop

    .line 1979
    invoke-static {v8}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    sget-object v6, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    iget-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecDelayNs:J

    invoke-virtual {v5, v6, v7}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v5

    .line 1978
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1980
    nop

    .line 1981
    invoke-static {v8}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    sget-object v6, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    iget-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->seekPreRollNs:J

    invoke-virtual {v5, v6, v7}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v5

    .line 1980
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1982
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 1969
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_11
    const-string v4, "audio/vorbis"

    .line 1970
    .restart local v4    # "mimeType":Ljava/lang/String;
    const/16 v1, 0x2000

    .line 1971
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecPrivate:[B

    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->parseVorbisCodecPrivate([B)Ljava/util/List;

    move-result-object v3

    .line 1972
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 1966
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_12
    const-string/jumbo v4, "video/x-unknown"

    .line 1967
    .restart local v4    # "mimeType":Ljava/lang/String;
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 1959
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_13
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecPrivate:[B

    invoke-direct {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([B)V

    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->parseFourCcPrivate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Landroid/util/Pair;

    move-result-object v4

    .line 1960
    .local v4, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/util/List<[B>;>;"
    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    .line 1961
    .local v5, "mimeType":Ljava/lang/String;
    iget-object v6, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v3, v6

    check-cast v3, Ljava/util/List;

    .line 1962
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v5

    goto/16 :goto_3

    .line 1953
    .end local v4    # "pair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/util/List<[B>;>;"
    .end local v5    # "mimeType":Ljava/lang/String;
    :pswitch_14
    const-string/jumbo v4, "video/hevc"

    .line 1954
    .local v4, "mimeType":Ljava/lang/String;
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecPrivate:[B

    invoke-direct {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([B)V

    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/HevcConfig;->parse(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/HevcConfig;

    move-result-object v5

    .line 1955
    .local v5, "hevcConfig":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/HevcConfig;
    iget-object v3, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/HevcConfig;->initializationData:Ljava/util/List;

    .line 1956
    iget v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/HevcConfig;->nalUnitLengthFieldLength:I

    iput v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->nalUnitLengthFieldLength:I

    .line 1957
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto/16 :goto_3

    .line 1947
    .end local v4    # "mimeType":Ljava/lang/String;
    .end local v5    # "hevcConfig":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/HevcConfig;
    :pswitch_15
    const-string/jumbo v4, "video/avc"

    .line 1948
    .restart local v4    # "mimeType":Ljava/lang/String;
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecPrivate:[B

    invoke-direct {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([B)V

    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;->parse(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;

    move-result-object v5

    .line 1949
    .local v5, "avcConfig":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;
    iget-object v3, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;->initializationData:Ljava/util/List;

    .line 1950
    iget v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;->nalUnitLengthFieldLength:I

    iput v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->nalUnitLengthFieldLength:I

    .line 1951
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto :goto_3

    .line 1942
    .end local v4    # "mimeType":Ljava/lang/String;
    .end local v5    # "avcConfig":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;
    :pswitch_16
    const-string/jumbo v4, "video/mp4v-es"

    .line 1944
    .restart local v4    # "mimeType":Ljava/lang/String;
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecPrivate:[B

    if-nez v5, :cond_4

    const/4 v5, 0x0

    goto :goto_2

    :cond_4
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecPrivate:[B

    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    :goto_2
    move-object v3, v5

    .line 1945
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto :goto_3

    .line 1937
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_17
    const-string/jumbo v4, "video/mpeg2"

    .line 1938
    .restart local v4    # "mimeType":Ljava/lang/String;
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto :goto_3

    .line 1934
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_18
    const-string/jumbo v4, "video/av01"

    .line 1935
    .restart local v4    # "mimeType":Ljava/lang/String;
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto :goto_3

    .line 1931
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_19
    const-string/jumbo v4, "video/x-vnd.on2.vp9"

    .line 1932
    .restart local v4    # "mimeType":Ljava/lang/String;
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    goto :goto_3

    .line 1928
    .end local v4    # "mimeType":Ljava/lang/String;
    :pswitch_1a
    const-string/jumbo v4, "video/x-vnd.on2.vp8"

    .line 1929
    .restart local v4    # "mimeType":Ljava/lang/String;
    move/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move-object v14, v4

    .line 2066
    .end local v1    # "maxInputSize":I
    .end local v2    # "pcmEncoding":I
    .end local v3    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .end local v4    # "mimeType":Ljava/lang/String;
    .local v14, "mimeType":Ljava/lang/String;
    .local v17, "maxInputSize":I
    .local v20, "pcmEncoding":I
    .local v21, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    :goto_3
    const/4 v1, 0x0

    .line 2067
    .local v1, "selectionFlags":I
    iget-boolean v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->flagDefault:Z

    or-int/2addr v1, v2

    .line 2068
    iget-boolean v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->flagForced:Z

    if-eqz v2, :cond_5

    move v9, v11

    :cond_5
    or-int v5, v1, v9

    .line 2071
    .end local v1    # "selectionFlags":I
    .local v5, "selectionFlags":I
    invoke-static {v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->isAudio(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 2072
    const/4 v1, 0x1

    .line 2073
    .local v1, "type":I
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->channelCount:I

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->sampleRate:I

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->language:Ljava/lang/String;

    const/4 v15, 0x0

    const/16 v16, -0x1

    move/from16 v18, v2

    move/from16 v19, v3

    move-object/from16 v22, v4

    move/from16 v23, v5

    move-object/from16 v24, v6

    .end local v5    # "selectionFlags":I
    .local v23, "selectionFlags":I
    invoke-static/range {v13 .. v24}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v2

    move/from16 v9, v20

    .end local v20    # "pcmEncoding":I
    .end local v23    # "selectionFlags":I
    .local v2, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .restart local v5    # "selectionFlags":I
    .local v9, "pcmEncoding":I
    goto/16 :goto_c

    .line 2076
    .end local v1    # "type":I
    .end local v2    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v9    # "pcmEncoding":I
    .restart local v20    # "pcmEncoding":I
    :cond_6
    move/from16 v9, v20

    .end local v20    # "pcmEncoding":I
    .restart local v9    # "pcmEncoding":I
    invoke-static {v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->isVideo(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 2077
    const/4 v1, 0x2

    .line 2078
    .restart local v1    # "type":I
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->displayUnit:I

    if-nez v2, :cond_9

    .line 2079
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->displayWidth:I

    if-ne v2, v12, :cond_7

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->width:I

    goto :goto_4

    :cond_7
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->displayWidth:I

    :goto_4
    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->displayWidth:I

    .line 2080
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->displayHeight:I

    if-ne v2, v12, :cond_8

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->height:I

    goto :goto_5

    :cond_8
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->displayHeight:I

    :goto_5
    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->displayHeight:I

    .line 2082
    :cond_9
    const/high16 v2, -0x40800000    # -1.0f

    .line 2083
    .local v2, "pixelWidthHeightRatio":F
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->displayWidth:I

    if-eq v3, v12, :cond_a

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->displayHeight:I

    if-eq v3, v12, :cond_a

    .line 2084
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->height:I

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->displayWidth:I

    mul-int/2addr v3, v4

    int-to-float v3, v3

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->width:I

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->displayHeight:I

    mul-int/2addr v4, v6

    int-to-float v4, v4

    div-float v2, v3, v4

    move/from16 v23, v2

    goto :goto_6

    .line 2086
    :cond_a
    move/from16 v23, v2

    .end local v2    # "pixelWidthHeightRatio":F
    .local v23, "pixelWidthHeightRatio":F
    :goto_6
    const/4 v2, 0x0

    .line 2087
    .local v2, "colorInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;
    iget-boolean v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->hasColorInfo:Z

    if-eqz v3, :cond_b

    .line 2088
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->getHdrStaticInfo()[B

    move-result-object v3

    .line 2089
    .local v3, "hdrStaticInfo":[B
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->colorSpace:I

    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->colorRange:I

    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->colorTransfer:I

    invoke-direct {v4, v6, v7, v8, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;-><init>(III[B)V

    move-object v2, v4

    move-object/from16 v26, v2

    goto :goto_7

    .line 2087
    .end local v3    # "hdrStaticInfo":[B
    :cond_b
    move-object/from16 v26, v2

    .line 2091
    .end local v2    # "colorInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;
    .local v26, "colorInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;
    :goto_7
    const/4 v2, -0x1

    .line 2093
    .local v2, "rotationDegrees":I
    const-string v3, "htc_video_rotA-000"

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 2094
    const/4 v2, 0x0

    goto :goto_8

    .line 2095
    :cond_c
    const-string v3, "htc_video_rotA-090"

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 2096
    const/16 v2, 0x5a

    goto :goto_8

    .line 2097
    :cond_d
    const-string v3, "htc_video_rotA-180"

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 2098
    const/16 v2, 0xb4

    goto :goto_8

    .line 2099
    :cond_e
    const-string v3, "htc_video_rotA-270"

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 2100
    const/16 v2, 0x10e

    .line 2102
    :cond_f
    :goto_8
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionType:I

    if-nez v3, :cond_14

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionPoseYaw:F

    .line 2103
    const/4 v4, 0x0

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-nez v3, :cond_14

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionPosePitch:F

    .line 2104
    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-nez v3, :cond_14

    .line 2106
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionPoseRoll:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-nez v3, :cond_10

    .line 2107
    const/4 v2, 0x0

    move/from16 v22, v2

    goto :goto_a

    .line 2108
    :cond_10
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionPosePitch:F

    const/high16 v4, 0x42b40000    # 90.0f

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-nez v3, :cond_11

    .line 2109
    const/16 v2, 0x5a

    move/from16 v22, v2

    goto :goto_a

    .line 2110
    :cond_11
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionPosePitch:F

    const/high16 v4, -0x3ccc0000    # -180.0f

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_13

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionPosePitch:F

    .line 2111
    const/high16 v4, 0x43340000    # 180.0f

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-nez v3, :cond_12

    goto :goto_9

    .line 2113
    :cond_12
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionPosePitch:F

    const/high16 v4, -0x3d4c0000    # -90.0f

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-nez v3, :cond_14

    .line 2114
    const/16 v2, 0x10e

    move/from16 v22, v2

    goto :goto_a

    .line 2112
    :cond_13
    :goto_9
    const/16 v2, 0xb4

    move/from16 v22, v2

    goto :goto_a

    .line 2117
    :cond_14
    move/from16 v22, v2

    .end local v2    # "rotationDegrees":I
    .local v22, "rotationDegrees":I
    :goto_a
    nop

    .line 2119
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->width:I

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->height:I

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionData:[B

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->stereoMode:I

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 2118
    const/4 v15, 0x0

    const/16 v16, -0x1

    const/high16 v20, -0x40800000    # -1.0f

    move/from16 v18, v2

    move/from16 v19, v3

    move-object/from16 v24, v4

    move/from16 v25, v6

    move-object/from16 v27, v7

    invoke-static/range {v13 .. v27}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createVideoSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFLjava/util/List;IF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v2

    .line 2134
    .end local v22    # "rotationDegrees":I
    .end local v23    # "pixelWidthHeightRatio":F
    .end local v26    # "colorInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;
    .local v2, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    goto/16 :goto_c

    .end local v1    # "type":I
    .end local v2    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :cond_15
    const-string v1, "application/x-subrip"

    invoke-virtual {v1, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 2135
    const/4 v1, 0x3

    .line 2136
    .restart local v1    # "type":I
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->language:Ljava/lang/String;

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    invoke-static {v2, v14, v5, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createTextSampleFormat(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v2

    .restart local v2    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    goto/16 :goto_c

    .line 2138
    .end local v1    # "type":I
    .end local v2    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :cond_16
    const-string/jumbo v1, "text/x-ssa"

    invoke-virtual {v1, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 2139
    const/4 v1, 0x3

    .line 2140
    .restart local v1    # "type":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v11}, Ljava/util/ArrayList;-><init>(I)V

    .line 2141
    .end local v21    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .local v2, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->access$300()[B

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2142
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecPrivate:[B

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2143
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v22

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->language:Ljava/lang/String;

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    const-wide v30, 0x7fffffffffffffffL

    const/16 v24, 0x0

    const/16 v25, -0x1

    const/16 v28, -0x1

    move-object/from16 v32, v2

    move-object/from16 v27, v3

    move-object/from16 v29, v4

    move/from16 v26, v5

    move-object/from16 v23, v14

    .end local v2    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .end local v5    # "selectionFlags":I
    .end local v14    # "mimeType":Ljava/lang/String;
    .local v23, "mimeType":Ljava/lang/String;
    .local v26, "selectionFlags":I
    .local v32, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    invoke-static/range {v22 .. v32}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createTextSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JLjava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v2

    move-object/from16 v21, v32

    .end local v23    # "mimeType":Ljava/lang/String;
    .end local v26    # "selectionFlags":I
    .local v2, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .restart local v5    # "selectionFlags":I
    .restart local v14    # "mimeType":Ljava/lang/String;
    goto :goto_c

    .line 2146
    .end local v1    # "type":I
    .end local v2    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v32    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .restart local v21    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    :cond_17
    const-string v1, "application/vobsub"

    invoke-virtual {v1, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    .line 2147
    const-string v1, "application/pgs"

    invoke-virtual {v1, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    .line 2148
    const-string v1, "application/dvbsubs"

    invoke-virtual {v1, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    goto :goto_b

    .line 2161
    :cond_18
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v2, "Unexpected MIME type."

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2149
    :cond_19
    :goto_b
    const/4 v10, 0x3

    .line 2150
    .local v10, "type":I
    nop

    .line 2152
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->language:Ljava/lang/String;

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 2151
    const/4 v3, 0x0

    const/4 v4, -0x1

    move-object v2, v14

    move-object/from16 v6, v21

    .end local v14    # "mimeType":Ljava/lang/String;
    .end local v21    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .local v2, "mimeType":Ljava/lang/String;
    .local v6, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    invoke-static/range {v1 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createImageSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v1

    move-object v2, v1

    move v1, v10

    .line 2164
    .end local v6    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .end local v10    # "type":I
    .restart local v1    # "type":I
    .local v2, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .restart local v14    # "mimeType":Ljava/lang/String;
    .restart local v21    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    :goto_c
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->number:I

    move-object/from16 v4, p1

    invoke-interface {v4, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->track(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move-result-object v3

    iput-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 2165
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-interface {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 2166
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7ce7f5de -> :sswitch_1d
        -0x7ce7f3b0 -> :sswitch_1c
        -0x76567dc0 -> :sswitch_1b
        -0x6a615338 -> :sswitch_1a
        -0x672350af -> :sswitch_19
        -0x585f4fce -> :sswitch_18
        -0x585f4fcd -> :sswitch_17
        -0x51dc40b2 -> :sswitch_16
        -0x37a9c464 -> :sswitch_15
        -0x2016c535 -> :sswitch_14
        -0x2016c4e5 -> :sswitch_13
        -0x19552dbd -> :sswitch_12
        -0x1538b2ba -> :sswitch_11
        0x3c02325 -> :sswitch_10
        0x3c02353 -> :sswitch_f
        0x3c030c5 -> :sswitch_e
        0x4e81333 -> :sswitch_d
        0x4e86155 -> :sswitch_c
        0x4e86156 -> :sswitch_b
        0x5e8da3e -> :sswitch_a
        0x1a8350d6 -> :sswitch_9
        0x2056f406 -> :sswitch_8
        0x2b453ce4 -> :sswitch_7
        0x2c0618eb -> :sswitch_6
        0x32fdf009 -> :sswitch_5
        0x54c61e47 -> :sswitch_4
        0x6bd6c624 -> :sswitch_3
        0x7446132a -> :sswitch_2
        0x7446b0a6 -> :sswitch_1
        0x744ad97d -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_16
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public outputPendingSampleMetadata()V
    .locals 1

    .line 2170
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->trueHdSampleRechunker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$TrueHdSampleRechunker;

    if-eqz v0, :cond_0

    .line 2171
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->trueHdSampleRechunker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$TrueHdSampleRechunker;

    invoke-virtual {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$TrueHdSampleRechunker;->outputPendingSampleMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;)V

    .line 2173
    :cond_0
    return-void
.end method

.method public reset()V
    .locals 1

    .line 2177
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->trueHdSampleRechunker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$TrueHdSampleRechunker;

    if-eqz v0, :cond_0

    .line 2178
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->trueHdSampleRechunker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$TrueHdSampleRechunker;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$TrueHdSampleRechunker;->reset()V

    .line 2180
    :cond_0
    return-void
.end method
