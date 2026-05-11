.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;
.super Ljava/lang/Object;
.source "DefaultTsPayloadReaderFactory.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$Factory;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory$Flags;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR_TAG_CAPTION_SERVICE:I = 0x86

.field public static final FLAG_ALLOW_NON_IDR_KEYFRAMES:I = 0x1

.field public static final FLAG_DETECT_ACCESS_UNITS:I = 0x8

.field public static final FLAG_ENABLE_HDMV_DTS_AUDIO_STREAMS:I = 0x40

.field public static final FLAG_IGNORE_AAC_STREAM:I = 0x2

.field public static final FLAG_IGNORE_H264_STREAM:I = 0x4

.field public static final FLAG_IGNORE_SPLICE_INFO_STREAM:I = 0x10

.field public static final FLAG_OVERRIDE_CAPTION_DESCRIPTORS:I = 0x20


# instance fields
.field private final closedCaptionFormats:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;"
        }
    .end annotation
.end field

.field private final flags:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 103
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;-><init>(I)V

    .line 104
    return-void
.end method

.method public constructor <init>(I)V
    .locals 3
    .param p1, "flags"    # I

    .line 111
    nop

    .line 114
    const/4 v0, 0x0

    const-string v1, "application/cea-608"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createTextSampleFormat(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    .line 113
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 111
    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;-><init>(ILjava/util/List;)V

    .line 115
    return-void
.end method

.method public constructor <init>(ILjava/util/List;)V
    .locals 0
    .param p1, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;)V"
        }
    .end annotation

    .line 127
    .local p2, "closedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;->flags:I

    .line 129
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;->closedCaptionFormats:Ljava/util/List;

    .line 130
    return-void
.end method

.method private buildSeiReader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;
    .locals 2
    .param p1, "esInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;

    .line 193
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;

    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;->getClosedCaptionFormats(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method private buildUserDataReader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/UserDataReader;
    .locals 2
    .param p1, "esInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;

    .line 206
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/UserDataReader;

    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;->getClosedCaptionFormats(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/UserDataReader;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method private getClosedCaptionFormats(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;)Ljava/util/List;
    .locals 23
    .param p1, "esInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;",
            ")",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;"
        }
    .end annotation

    .line 219
    move-object/from16 v0, p0

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;->isSet(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 220
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;->closedCaptionFormats:Ljava/util/List;

    return-object v1

    .line 222
    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    move-object/from16 v2, p1

    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;->descriptorBytes:[B

    invoke-direct {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([B)V

    .line 223
    .local v1, "scratchDescriptorData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;->closedCaptionFormats:Ljava/util/List;

    .line 224
    .local v3, "closedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    :goto_0
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v4

    if-lez v4, :cond_7

    .line 225
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v4

    .line 226
    .local v4, "descriptorTag":I
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v5

    .line 227
    .local v5, "descriptorLength":I
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v6

    add-int/2addr v6, v5

    .line 228
    .local v6, "nextDescriptorPosition":I
    const/16 v7, 0x86

    if-ne v4, v7, :cond_6

    .line 230
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 231
    .end local v3    # "closedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    .local v7, "closedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v3

    and-int/lit8 v3, v3, 0x1f

    .line 232
    .local v3, "numberOfServices":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1
    if-ge v8, v3, :cond_5

    .line 233
    const/4 v9, 0x3

    invoke-virtual {v1, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readString(I)Ljava/lang/String;

    move-result-object v15

    .line 234
    .local v15, "language":Ljava/lang/String;
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v9

    .line 235
    .local v9, "captionTypeByte":I
    and-int/lit16 v10, v9, 0x80

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-eqz v10, :cond_1

    move v10, v12

    goto :goto_2

    :cond_1
    move v10, v11

    :goto_2
    move/from16 v21, v10

    .line 238
    .local v21, "isDigital":Z
    if-eqz v21, :cond_2

    .line 239
    const-string v10, "application/cea-708"

    .line 240
    .local v10, "mimeType":Ljava/lang/String;
    and-int/lit8 v13, v9, 0x3f

    move/from16 v16, v13

    .local v13, "accessibilityChannel":I
    goto :goto_3

    .line 242
    .end local v10    # "mimeType":Ljava/lang/String;
    .end local v13    # "accessibilityChannel":I
    :cond_2
    const-string v10, "application/cea-608"

    .line 243
    .restart local v10    # "mimeType":Ljava/lang/String;
    const/4 v13, 0x1

    move/from16 v16, v13

    .line 247
    .local v16, "accessibilityChannel":I
    :goto_3
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v13

    int-to-byte v13, v13

    .line 249
    .local v13, "flags":B
    invoke-virtual {v1, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 251
    const/4 v14, 0x0

    .line 253
    .local v14, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    if-eqz v21, :cond_4

    .line 254
    and-int/lit8 v17, v13, 0x40

    if-eqz v17, :cond_3

    move v11, v12

    .line 255
    .local v11, "isWideAspectRatio":Z
    :cond_3
    invoke-static {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708InitializationData;->buildData(Z)Ljava/util/List;

    move-result-object v14

    move-object/from16 v20, v14

    goto :goto_4

    .line 253
    .end local v11    # "isWideAspectRatio":Z
    :cond_4
    move-object/from16 v20, v14

    .line 258
    .end local v14    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .local v20, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    :goto_4
    nop

    .line 259
    move-object v11, v10

    .end local v10    # "mimeType":Ljava/lang/String;
    .local v11, "mimeType":Ljava/lang/String;
    const/4 v10, 0x0

    const/4 v12, 0x0

    move v14, v13

    .end local v13    # "flags":B
    .local v14, "flags":B
    const/4 v13, -0x1

    move/from16 v17, v14

    .end local v14    # "flags":B
    .local v17, "flags":B
    const/4 v14, 0x0

    move/from16 v18, v17

    .end local v17    # "flags":B
    .local v18, "flags":B
    const/16 v17, 0x0

    move/from16 v22, v18

    .end local v18    # "flags":B
    .local v22, "flags":B
    const-wide v18, 0x7fffffffffffffffL

    invoke-static/range {v10 .. v20}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createTextSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JLjava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v10

    .line 258
    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 232
    .end local v9    # "captionTypeByte":I
    .end local v11    # "mimeType":Ljava/lang/String;
    .end local v15    # "language":Ljava/lang/String;
    .end local v16    # "accessibilityChannel":I
    .end local v20    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .end local v21    # "isDigital":Z
    .end local v22    # "flags":B
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_5
    move-object v3, v7

    .line 274
    .end local v7    # "closedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    .end local v8    # "i":I
    .local v3, "closedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    :cond_6
    invoke-virtual {v1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 275
    .end local v4    # "descriptorTag":I
    .end local v5    # "descriptorLength":I
    .end local v6    # "nextDescriptorPosition":I
    goto/16 :goto_0

    .line 277
    :cond_7
    return-object v3
.end method

.method private isSet(I)Z
    .locals 1
    .param p1, "flag"    # I

    .line 281
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;->flags:I

    and-int/2addr v0, p1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public createInitialPayloadReaders()Landroid/util/SparseArray;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;",
            ">;"
        }
    .end annotation

    .line 134
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    return-object v0
.end method

.method public createPayloadReader(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;
    .locals 5
    .param p1, "streamType"    # I
    .param p2, "esInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;

    .line 140
    const/4 v0, 0x2

    const/4 v1, 0x0

    sparse-switch p1, :sswitch_data_0

    .line 179
    return-object v1

    .line 154
    :sswitch_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac4Reader;

    iget-object v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;->language:Ljava/lang/String;

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac4Reader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/ElementaryStreamReader;)V

    return-object v0

    .line 171
    :sswitch_1
    const/16 v0, 0x10

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;->isSet(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 172
    goto :goto_0

    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;

    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SpliceInfoSectionReader;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SpliceInfoSectionReader;-><init>()V

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionPayloadReader;)V

    .line 171
    :goto_0
    return-object v1

    .line 156
    :sswitch_2
    const/16 v0, 0x40

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;->isSet(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 157
    return-object v1

    .line 161
    :cond_1
    :sswitch_3
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DtsReader;

    iget-object v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;->language:Ljava/lang/String;

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DtsReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/ElementaryStreamReader;)V

    return-object v0

    .line 152
    :sswitch_4
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac3Reader;

    iget-object v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;->language:Ljava/lang/String;

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac3Reader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/ElementaryStreamReader;)V

    return-object v0

    .line 176
    :sswitch_5
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DvbSubtitleReader;

    iget-object v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;->dvbSubtitleInfos:Ljava/util/List;

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DvbSubtitleReader;-><init>(Ljava/util/List;)V

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/ElementaryStreamReader;)V

    return-object v0

    .line 169
    :sswitch_6
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;

    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;->buildSeiReader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;)V

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/ElementaryStreamReader;)V

    return-object v0

    .line 165
    :sswitch_7
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;->isSet(I)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 166
    :cond_2
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;

    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;

    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;->buildSeiReader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;

    move-result-object v2

    .line 167
    const/4 v3, 0x1

    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;->isSet(I)Z

    move-result v3

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;->isSet(I)Z

    move-result v4

    invoke-direct {v0, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;ZZ)V

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/ElementaryStreamReader;)V

    .line 165
    :goto_1
    return-object v1

    .line 174
    :sswitch_8
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Id3Reader;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Id3Reader;-><init>()V

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/ElementaryStreamReader;)V

    return-object v0

    .line 148
    :sswitch_9
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;->isSet(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 149
    goto :goto_2

    :cond_3
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;

    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/LatmReader;

    iget-object v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;->language:Ljava/lang/String;

    invoke-direct {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/LatmReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/ElementaryStreamReader;)V

    .line 148
    :goto_2
    return-object v1

    .line 145
    :sswitch_a
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;->isSet(I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 146
    goto :goto_3

    :cond_4
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;

    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;

    const/4 v2, 0x0

    iget-object v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;->language:Ljava/lang/String;

    invoke-direct {v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsReader;-><init>(ZLjava/lang/String;)V

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/ElementaryStreamReader;)V

    .line 145
    :goto_3
    return-object v1

    .line 143
    :sswitch_b
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/MpegAudioReader;

    iget-object v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;->language:Ljava/lang/String;

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/MpegAudioReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/ElementaryStreamReader;)V

    return-object v0

    .line 163
    :sswitch_c
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H262Reader;

    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;->buildUserDataReader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/UserDataReader;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H262Reader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/UserDataReader;)V

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PesReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/ElementaryStreamReader;)V

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_c
        0x3 -> :sswitch_b
        0x4 -> :sswitch_b
        0xf -> :sswitch_a
        0x11 -> :sswitch_9
        0x15 -> :sswitch_8
        0x1b -> :sswitch_7
        0x24 -> :sswitch_6
        0x59 -> :sswitch_5
        0x81 -> :sswitch_4
        0x82 -> :sswitch_2
        0x86 -> :sswitch_1
        0x87 -> :sswitch_4
        0x8a -> :sswitch_3
        0xac -> :sswitch_0
    .end sparse-switch
.end method
