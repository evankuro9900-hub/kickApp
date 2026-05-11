.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;
.super Ljava/lang/Object;
.source "AtomParsers.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StszSampleSizeBox;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$Stz2SampleSizeBox;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$SampleSizeBox;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    }
.end annotation


# static fields
.field private static final MAX_GAPLESS_TRIM_SIZE_SAMPLES:I = 0x4

.field private static final TAG:Ljava/lang/String; = "AtomParsers"

.field private static final TYPE_clcp:I = 0x636c6370

.field private static final TYPE_mdta:I = 0x6d647461

.field private static final TYPE_meta:I = 0x6d657461

.field private static final TYPE_sbtl:I = 0x7362746c

.field private static final TYPE_soun:I = 0x736f756e

.field private static final TYPE_subt:I = 0x73756274

.field private static final TYPE_text:I = 0x74657874

.field private static final TYPE_vide:I = 0x76696465

.field private static final opusMagic:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 81
    const-string v0, "OpusHead"

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getUtf8Bytes(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->opusMagic:[B

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1413
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1415
    return-void
.end method

.method private static canApplyEditWithGaplessInfo([JJJJ)Z
    .locals 7
    .param p0, "timestamps"    # [J
    .param p1, "duration"    # J
    .param p3, "editStartTime"    # J
    .param p5, "editEndTime"    # J

    .line 1403
    array-length v0, p0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 1404
    .local v0, "lastIndex":I
    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-static {v2, v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(III)I

    move-result v4

    .line 1405
    .local v4, "latestDelayIndex":I
    array-length v5, p0

    sub-int/2addr v5, v2

    .line 1406
    invoke-static {v5, v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(III)I

    move-result v2

    .line 1407
    .local v2, "earliestPaddingIndex":I
    aget-wide v5, p0, v3

    cmp-long v5, v5, p3

    if-gtz v5, :cond_0

    aget-wide v5, p0, v4

    cmp-long v5, p3, v5

    if-gez v5, :cond_0

    aget-wide v5, p0, v2

    cmp-long v5, v5, p5

    if-gez v5, :cond_0

    cmp-long v5, p5, p1

    if-gtz v5, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    return v1
.end method

.method private static findEsdsPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)I
    .locals 4
    .param p0, "parent"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "position"    # I
    .param p2, "size"    # I

    .line 1211
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 1212
    .local v0, "childAtomPosition":I
    :goto_0
    sub-int v1, v0, p1

    if-ge v1, p2, :cond_2

    .line 1213
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1214
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 1215
    .local v1, "childAtomSize":I
    if-lez v1, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    const-string v3, "childAtomSize should be positive"

    invoke-static {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 1216
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 1217
    .local v2, "childType":I
    const v3, 0x65736473

    if-ne v2, v3, :cond_1

    .line 1218
    return v0

    .line 1220
    :cond_1
    add-int/2addr v0, v1

    .line 1221
    .end local v1    # "childAtomSize":I
    .end local v2    # "childType":I
    goto :goto_0

    .line 1222
    :cond_2
    const/4 v1, -0x1

    return v1
.end method

.method private static getTrackTypeForHdlr(I)I
    .locals 1
    .param p0, "hdlr"    # I

    .line 701
    const v0, 0x736f756e

    if-ne p0, v0, :cond_0

    .line 702
    const/4 v0, 0x1

    return v0

    .line 703
    :cond_0
    const v0, 0x76696465

    if-ne p0, v0, :cond_1

    .line 704
    const/4 v0, 0x2

    return v0

    .line 705
    :cond_1
    const v0, 0x74657874

    if-eq p0, v0, :cond_4

    const v0, 0x7362746c

    if-eq p0, v0, :cond_4

    const v0, 0x73756274

    if-eq p0, v0, :cond_4

    const v0, 0x636c6370

    if-ne p0, v0, :cond_2

    goto :goto_0

    .line 707
    :cond_2
    const v0, 0x6d657461

    if-ne p0, v0, :cond_3

    .line 708
    const/4 v0, 0x4

    return v0

    .line 710
    :cond_3
    const/4 v0, -0x1

    return v0

    .line 706
    :cond_4
    :goto_0
    const/4 v0, 0x3

    return v0
.end method

.method private static parseAudioSampleEntry(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIIILjava/lang/String;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;I)V
    .locals 26
    .param p0, "parent"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "atomType"    # I
    .param p2, "position"    # I
    .param p3, "size"    # I
    .param p4, "trackId"    # I
    .param p5, "language"    # Ljava/lang/String;
    .param p6, "isQuickTime"    # Z
    .param p7, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .param p8, "out"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;
    .param p9, "entryIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 1036
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v13, p5

    move-object/from16 v3, p7

    move-object/from16 v15, p8

    add-int/lit8 v4, v1, 0x8

    const/16 v5, 0x8

    add-int/2addr v4, v5

    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1038
    const/4 v4, 0x0

    .line 1039
    .local v4, "quickTimeSoundDescriptionVersion":I
    const/4 v6, 0x6

    if-eqz p6, :cond_0

    .line 1040
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v4

    .line 1041
    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    move v14, v4

    goto :goto_0

    .line 1043
    :cond_0
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    move v14, v4

    .line 1048
    .end local v4    # "quickTimeSoundDescriptionVersion":I
    .local v14, "quickTimeSoundDescriptionVersion":I
    :goto_0
    const/4 v4, -0x1

    .line 1050
    .local v4, "pcmEncoding":I
    const/4 v5, 0x2

    const/16 v7, 0x10

    const/4 v8, 0x1

    if-eqz v14, :cond_3

    if-ne v14, v8, :cond_1

    goto :goto_1

    .line 1058
    :cond_1
    if-ne v14, v5, :cond_2

    .line 1059
    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1061
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readDouble()D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    long-to-int v6, v6

    .line 1062
    .local v6, "sampleRate":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v7

    .line 1066
    .local v7, "channelCount":I
    const/16 v9, 0x14

    invoke-virtual {v0, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    goto :goto_2

    .line 1069
    .end local v6    # "sampleRate":I
    .end local v7    # "channelCount":I
    :cond_2
    return-void

    .line 1051
    :cond_3
    :goto_1
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v9

    .line 1052
    .local v9, "channelCount":I
    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1053
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedFixedPoint1616()I

    move-result v6

    .line 1055
    .restart local v6    # "sampleRate":I
    if-ne v14, v8, :cond_4

    .line 1056
    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1072
    :cond_4
    move v7, v9

    .end local v9    # "channelCount":I
    .restart local v7    # "channelCount":I
    :goto_2
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v9

    .line 1073
    .local v9, "childPosition":I
    const v10, 0x656e6361

    const/16 v16, 0x0

    move/from16 v11, p1

    if-ne v11, v10, :cond_7

    .line 1074
    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseSampleEntryEncryptionData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)Landroid/util/Pair;

    move-result-object v10

    .line 1076
    .local v10, "sampleEntryEncryptionData":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;>;"
    if-eqz v10, :cond_6

    .line 1077
    iget-object v12, v10, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 1078
    .end local p1    # "atomType":I
    .local v11, "atomType":I
    if-nez v3, :cond_5

    move-object/from16 v12, v16

    goto :goto_3

    .line 1079
    :cond_5
    iget-object v12, v10, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    iget-object v12, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;->schemeType:Ljava/lang/String;

    invoke-virtual {v3, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->copyWithSchemeType(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    move-result-object v12

    :goto_3
    nop

    .line 1080
    .end local p7    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .local v12, "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    iget-object v3, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->trackEncryptionBoxes:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    iget-object v5, v10, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    aput-object v5, v3, p9

    goto :goto_4

    .line 1076
    .end local v11    # "atomType":I
    .end local v12    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .restart local p1    # "atomType":I
    .restart local p7    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    :cond_6
    move-object v12, v3

    .line 1082
    .end local p1    # "atomType":I
    .end local p7    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .restart local v11    # "atomType":I
    .restart local v12    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    :goto_4
    invoke-virtual {v0, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    move v3, v11

    move-object v11, v12

    goto :goto_5

    .line 1073
    .end local v10    # "sampleEntryEncryptionData":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;>;"
    .end local v11    # "atomType":I
    .end local v12    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .restart local p1    # "atomType":I
    .restart local p7    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    :cond_7
    move/from16 v25, v11

    move-object v11, v3

    move/from16 v3, v25

    .line 1090
    .end local p1    # "atomType":I
    .end local p7    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .local v3, "atomType":I
    .local v11, "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    :goto_5
    const/4 v5, 0x0

    .line 1091
    .local v5, "mimeType":Ljava/lang/String;
    const v10, 0x61632d33

    const v12, 0x616c6163

    if-ne v3, v10, :cond_8

    .line 1092
    const-string v5, "audio/ac3"

    move/from16 v18, v4

    goto/16 :goto_8

    .line 1093
    :cond_8
    const v10, 0x65632d33

    if-ne v3, v10, :cond_9

    .line 1094
    const-string v5, "audio/eac3"

    move/from16 v18, v4

    goto/16 :goto_8

    .line 1095
    :cond_9
    const v10, 0x61632d34

    if-ne v3, v10, :cond_a

    .line 1096
    const-string v5, "audio/ac4"

    move/from16 v18, v4

    goto/16 :goto_8

    .line 1097
    :cond_a
    const v10, 0x64747363

    if-ne v3, v10, :cond_b

    .line 1098
    const-string v5, "audio/vnd.dts"

    move/from16 v18, v4

    goto/16 :goto_8

    .line 1099
    :cond_b
    const v10, 0x64747368

    if-eq v3, v10, :cond_19

    const v10, 0x6474736c

    if-ne v3, v10, :cond_c

    goto/16 :goto_7

    .line 1101
    :cond_c
    const v10, 0x64747365

    if-ne v3, v10, :cond_d

    .line 1102
    const-string v5, "audio/vnd.dts.hd;profile=lbr"

    move/from16 v18, v4

    goto/16 :goto_8

    .line 1103
    :cond_d
    const v10, 0x73616d72

    if-ne v3, v10, :cond_e

    .line 1104
    const-string v5, "audio/3gpp"

    move/from16 v18, v4

    goto/16 :goto_8

    .line 1105
    :cond_e
    const v10, 0x73617762

    if-ne v3, v10, :cond_f

    .line 1106
    const-string v5, "audio/amr-wb"

    move/from16 v18, v4

    goto/16 :goto_8

    .line 1107
    :cond_f
    const v10, 0x6c70636d

    if-eq v3, v10, :cond_18

    const v10, 0x736f7774

    if-ne v3, v10, :cond_10

    goto :goto_6

    .line 1110
    :cond_10
    const v10, 0x74776f73

    if-ne v3, v10, :cond_11

    .line 1111
    const-string v5, "audio/raw"

    .line 1112
    const/high16 v4, 0x10000000

    move/from16 v18, v4

    goto :goto_8

    .line 1113
    :cond_11
    const v10, 0x2e6d7033

    if-ne v3, v10, :cond_12

    .line 1114
    const-string v5, "audio/mpeg"

    move/from16 v18, v4

    goto :goto_8

    .line 1115
    :cond_12
    if-ne v3, v12, :cond_13

    .line 1116
    const-string v5, "audio/alac"

    move/from16 v18, v4

    goto :goto_8

    .line 1117
    :cond_13
    const v10, 0x616c6177

    if-ne v3, v10, :cond_14

    .line 1118
    const-string v5, "audio/g711-alaw"

    move/from16 v18, v4

    goto :goto_8

    .line 1119
    :cond_14
    const v10, 0x756c6177

    if-ne v3, v10, :cond_15

    .line 1120
    const-string v5, "audio/g711-mlaw"

    move/from16 v18, v4

    goto :goto_8

    .line 1121
    :cond_15
    const v10, 0x4f707573

    if-ne v3, v10, :cond_16

    .line 1122
    const-string v5, "audio/opus"

    move/from16 v18, v4

    goto :goto_8

    .line 1123
    :cond_16
    const v10, 0x664c6143

    if-ne v3, v10, :cond_17

    .line 1124
    const-string v5, "audio/flac"

    move/from16 v18, v4

    goto :goto_8

    .line 1123
    :cond_17
    move/from16 v18, v4

    goto :goto_8

    .line 1108
    :cond_18
    :goto_6
    const-string v5, "audio/raw"

    .line 1109
    const/4 v4, 0x2

    move/from16 v18, v4

    goto :goto_8

    .line 1100
    :cond_19
    :goto_7
    const-string v5, "audio/vnd.dts.hd"

    move/from16 v18, v4

    .line 1127
    .end local v4    # "pcmEncoding":I
    .local v18, "pcmEncoding":I
    :goto_8
    const/4 v4, 0x0

    move-object/from16 v19, v4

    move-object v4, v5

    move v5, v9

    move v9, v6

    .line 1128
    .end local v6    # "sampleRate":I
    .local v4, "mimeType":Ljava/lang/String;
    .local v5, "childPosition":I
    .local v9, "sampleRate":I
    .local v19, "initializationData":[B
    :goto_9
    sub-int v6, v5, v1

    if-ge v6, v2, :cond_27

    .line 1129
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1130
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v6

    .line 1131
    .local v6, "childAtomSize":I
    const/4 v10, 0x0

    if-lez v6, :cond_1a

    goto :goto_a

    :cond_1a
    move v8, v10

    :goto_a
    const-string v12, "childAtomSize should be positive"

    invoke-static {v8, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 1132
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v8

    .line 1133
    .local v8, "childAtomType":I
    const v12, 0x65736473

    if-eq v8, v12, :cond_23

    if-eqz p6, :cond_1b

    const v12, 0x77617665

    if-ne v8, v12, :cond_1b

    move/from16 v21, v3

    move/from16 v22, v5

    move v2, v6

    move/from16 v17, v14

    const v1, 0x616c6163

    const/16 v20, 0x2

    const/16 v23, 0x1

    move v14, v8

    move v8, v7

    goto/16 :goto_c

    .line 1150
    :cond_1b
    const v12, 0x64616333

    if-ne v8, v12, :cond_1c

    .line 1151
    add-int/lit8 v10, v5, 0x8

    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1152
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10, v13, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->parseAc3AnnexFFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v10

    iput-object v10, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move/from16 v21, v3

    move/from16 v22, v5

    move v2, v6

    move/from16 v17, v14

    const v1, 0x616c6163

    const/16 v20, 0x2

    const/16 v23, 0x1

    move v14, v8

    move v8, v7

    goto/16 :goto_b

    .line 1154
    :cond_1c
    const v12, 0x64656333

    if-ne v8, v12, :cond_1d

    .line 1155
    add-int/lit8 v10, v5, 0x8

    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1156
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10, v13, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->parseEAc3AnnexFFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v10

    iput-object v10, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move/from16 v21, v3

    move/from16 v22, v5

    move v2, v6

    move/from16 v17, v14

    const v1, 0x616c6163

    const/16 v20, 0x2

    const/16 v23, 0x1

    move v14, v8

    move v8, v7

    goto/16 :goto_b

    .line 1158
    :cond_1d
    const v12, 0x64616334

    if-ne v8, v12, :cond_1e

    .line 1159
    add-int/lit8 v10, v5, 0x8

    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1160
    nop

    .line 1161
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10, v13, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util;->parseAc4AnnexEFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v10

    iput-object v10, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move/from16 v21, v3

    move/from16 v22, v5

    move v2, v6

    move/from16 v17, v14

    const v1, 0x616c6163

    const/16 v20, 0x2

    const/16 v23, 0x1

    move v14, v8

    move v8, v7

    goto/16 :goto_b

    .line 1162
    :cond_1e
    const v12, 0x64647473

    if-ne v8, v12, :cond_1f

    .line 1163
    move v10, v3

    .end local v3    # "atomType":I
    .local v10, "atomType":I
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    move v12, v10

    .end local v10    # "atomType":I
    .local v12, "atomType":I
    const/4 v10, 0x0

    move/from16 v21, v12

    .end local v12    # "atomType":I
    .local v21, "atomType":I
    const/4 v12, 0x0

    move/from16 v22, v5

    .end local v5    # "childPosition":I
    .local v22, "childPosition":I
    const/4 v5, 0x0

    move/from16 v23, v6

    .end local v6    # "childAtomSize":I
    .local v23, "childAtomSize":I
    const/4 v6, -0x1

    move/from16 v24, v8

    move v8, v7

    .end local v7    # "channelCount":I
    .local v8, "channelCount":I
    .local v24, "childAtomType":I
    const/4 v7, -0x1

    move/from16 v17, v14

    move/from16 v2, v23

    move/from16 v14, v24

    const v1, 0x616c6163

    const/16 v20, 0x2

    const/16 v23, 0x1

    .end local v23    # "childAtomSize":I
    .end local v24    # "childAtomType":I
    .local v2, "childAtomSize":I
    .local v14, "childAtomType":I
    .local v17, "quickTimeSoundDescriptionVersion":I
    invoke-static/range {v3 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v3

    iput-object v3, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    goto/16 :goto_b

    .line 1166
    .end local v2    # "childAtomSize":I
    .end local v17    # "quickTimeSoundDescriptionVersion":I
    .end local v21    # "atomType":I
    .end local v22    # "childPosition":I
    .restart local v3    # "atomType":I
    .restart local v5    # "childPosition":I
    .restart local v6    # "childAtomSize":I
    .restart local v7    # "channelCount":I
    .local v8, "childAtomType":I
    .local v14, "quickTimeSoundDescriptionVersion":I
    :cond_1f
    move/from16 v21, v3

    move/from16 v22, v5

    move v2, v6

    move/from16 v17, v14

    const v1, 0x616c6163

    const/16 v20, 0x2

    const/16 v23, 0x1

    move v14, v8

    move v8, v7

    .end local v3    # "atomType":I
    .end local v5    # "childPosition":I
    .end local v6    # "childAtomSize":I
    .end local v7    # "channelCount":I
    .restart local v2    # "childAtomSize":I
    .local v8, "channelCount":I
    .local v14, "childAtomType":I
    .restart local v17    # "quickTimeSoundDescriptionVersion":I
    .restart local v21    # "atomType":I
    .restart local v22    # "childPosition":I
    const v3, 0x644f7073

    if-ne v14, v3, :cond_20

    .line 1169
    add-int/lit8 v6, v2, -0x8

    .line 1170
    .local v6, "childAtomBodySize":I
    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->opusMagic:[B

    array-length v3, v3

    add-int/2addr v3, v6

    new-array v3, v3, [B

    .line 1171
    .end local v19    # "initializationData":[B
    .local v3, "initializationData":[B
    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->opusMagic:[B

    sget-object v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->opusMagic:[B

    array-length v7, v7

    invoke-static {v5, v10, v3, v10, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1172
    add-int/lit8 v5, v22, 0x8

    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1173
    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->opusMagic:[B

    array-length v5, v5

    invoke-virtual {v0, v3, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 1174
    .end local v6    # "childAtomBodySize":I
    move-object/from16 v19, v3

    move v7, v8

    move/from16 v3, v22

    goto/16 :goto_f

    .end local v3    # "initializationData":[B
    .restart local v19    # "initializationData":[B
    :cond_20
    const v3, 0x64664c61

    if-ne v14, v3, :cond_21

    .line 1175
    add-int/lit8 v6, v2, -0xc

    .line 1176
    .restart local v6    # "childAtomBodySize":I
    add-int/lit8 v3, v6, 0x4

    new-array v3, v3, [B

    .line 1177
    .end local v19    # "initializationData":[B
    .restart local v3    # "initializationData":[B
    const/16 v5, 0x66

    aput-byte v5, v3, v10

    .line 1178
    const/16 v5, 0x4c

    aput-byte v5, v3, v23

    .line 1179
    const/16 v5, 0x61

    aput-byte v5, v3, v20

    .line 1180
    const/4 v5, 0x3

    const/16 v7, 0x43

    aput-byte v7, v3, v5

    .line 1181
    add-int/lit8 v5, v22, 0xc

    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1182
    const/4 v5, 0x4

    invoke-virtual {v0, v3, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 1183
    .end local v6    # "childAtomBodySize":I
    move-object/from16 v19, v3

    move v7, v8

    move/from16 v3, v22

    goto/16 :goto_f

    .end local v3    # "initializationData":[B
    .restart local v19    # "initializationData":[B
    :cond_21
    if-ne v14, v1, :cond_22

    .line 1184
    add-int/lit8 v6, v2, -0xc

    .line 1185
    .restart local v6    # "childAtomBodySize":I
    new-array v3, v6, [B

    .line 1186
    .end local v19    # "initializationData":[B
    .restart local v3    # "initializationData":[B
    add-int/lit8 v5, v22, 0xc

    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1187
    invoke-virtual {v0, v3, v10, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 1190
    nop

    .line 1191
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/CodecSpecificDataUtil;->parseAlacAudioSpecificConfig([B)Landroid/util/Pair;

    move-result-object v5

    .line 1192
    .local v5, "audioSpecificConfig":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    iget-object v7, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 1193
    .end local v9    # "sampleRate":I
    .local v7, "sampleRate":I
    iget-object v9, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v8

    move-object/from16 v19, v3

    move v9, v7

    move v7, v8

    move/from16 v3, v22

    goto :goto_f

    .line 1195
    .end local v2    # "childAtomSize":I
    .end local v17    # "quickTimeSoundDescriptionVersion":I
    .end local v21    # "atomType":I
    .end local v22    # "childPosition":I
    .local v3, "atomType":I
    .local v5, "childPosition":I
    .local v6, "childAtomSize":I
    .local v7, "channelCount":I
    .local v8, "childAtomType":I
    .restart local v9    # "sampleRate":I
    .local v14, "quickTimeSoundDescriptionVersion":I
    .restart local v19    # "initializationData":[B
    :cond_22
    :goto_b
    move v7, v8

    move/from16 v3, v22

    .end local v3    # "atomType":I
    .end local v5    # "childPosition":I
    .end local v6    # "childAtomSize":I
    .end local v7    # "channelCount":I
    .restart local v2    # "childAtomSize":I
    .local v8, "channelCount":I
    .local v14, "childAtomType":I
    .restart local v17    # "quickTimeSoundDescriptionVersion":I
    .restart local v21    # "atomType":I
    .restart local v22    # "childPosition":I
    goto :goto_f

    .line 1133
    .end local v2    # "childAtomSize":I
    .end local v17    # "quickTimeSoundDescriptionVersion":I
    .end local v21    # "atomType":I
    .end local v22    # "childPosition":I
    .restart local v3    # "atomType":I
    .restart local v5    # "childPosition":I
    .restart local v6    # "childAtomSize":I
    .restart local v7    # "channelCount":I
    .local v8, "childAtomType":I
    .local v14, "quickTimeSoundDescriptionVersion":I
    :cond_23
    move/from16 v21, v3

    move/from16 v22, v5

    move v2, v6

    move/from16 v17, v14

    const v1, 0x616c6163

    const/16 v20, 0x2

    const/16 v23, 0x1

    move v14, v8

    move v8, v7

    .line 1134
    .end local v3    # "atomType":I
    .end local v5    # "childPosition":I
    .end local v6    # "childAtomSize":I
    .end local v7    # "channelCount":I
    .restart local v2    # "childAtomSize":I
    .local v8, "channelCount":I
    .local v14, "childAtomType":I
    .restart local v17    # "quickTimeSoundDescriptionVersion":I
    .restart local v21    # "atomType":I
    .restart local v22    # "childPosition":I
    :goto_c
    const v3, 0x65736473

    if-ne v14, v3, :cond_24

    move/from16 v3, v22

    move v5, v3

    goto :goto_d

    .line 1135
    :cond_24
    move/from16 v3, v22

    .end local v22    # "childPosition":I
    .local v3, "childPosition":I
    invoke-static {v0, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->findEsdsPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)I

    move-result v5

    :goto_d
    nop

    .line 1136
    .local v5, "esdsAtomPosition":I
    const/4 v6, -0x1

    if-eq v5, v6, :cond_26

    .line 1137
    nop

    .line 1138
    invoke-static {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseEsdsFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Landroid/util/Pair;

    move-result-object v6

    .line 1139
    .local v6, "mimeTypeAndInitializationData":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;[B>;"
    iget-object v7, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v4, v7

    check-cast v4, Ljava/lang/String;

    .line 1140
    iget-object v7, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object/from16 v19, v7

    check-cast v19, [B

    .line 1141
    const-string v7, "audio/mp4a-latm"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_25

    .line 1144
    nop

    .line 1145
    invoke-static/range {v19 .. v19}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/CodecSpecificDataUtil;->parseAacAudioSpecificConfig([B)Landroid/util/Pair;

    move-result-object v7

    .line 1146
    .local v7, "audioSpecificConfig":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    iget-object v10, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 1147
    iget-object v10, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v8

    move v7, v8

    goto :goto_e

    .line 1141
    .end local v7    # "audioSpecificConfig":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    :cond_25
    move v7, v8

    goto :goto_e

    .line 1136
    .end local v6    # "mimeTypeAndInitializationData":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;[B>;"
    :cond_26
    move v7, v8

    .line 1150
    .end local v5    # "esdsAtomPosition":I
    .end local v8    # "channelCount":I
    .local v7, "channelCount":I
    :goto_e
    nop

    .line 1195
    :goto_f
    add-int v5, v3, v2

    .line 1196
    .end local v2    # "childAtomSize":I
    .end local v3    # "childPosition":I
    .end local v14    # "childAtomType":I
    .local v5, "childPosition":I
    move/from16 v2, p3

    move-object/from16 v13, p5

    move v12, v1

    move/from16 v14, v17

    move/from16 v3, v21

    move/from16 v8, v23

    move/from16 v1, p2

    goto/16 :goto_9

    .line 1198
    .end local v17    # "quickTimeSoundDescriptionVersion":I
    .end local v21    # "atomType":I
    .local v3, "atomType":I
    .local v14, "quickTimeSoundDescriptionVersion":I
    :cond_27
    move/from16 v21, v3

    move v3, v5

    move v8, v7

    move/from16 v17, v14

    .end local v5    # "childPosition":I
    .end local v7    # "channelCount":I
    .end local v14    # "quickTimeSoundDescriptionVersion":I
    .local v3, "childPosition":I
    .restart local v8    # "channelCount":I
    .restart local v17    # "quickTimeSoundDescriptionVersion":I
    .restart local v21    # "atomType":I
    iget-object v1, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-nez v1, :cond_29

    if-eqz v4, :cond_29

    .line 1199
    move/from16 v22, v3

    .end local v3    # "childPosition":I
    .restart local v22    # "childPosition":I
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    .line 1201
    if-nez v19, :cond_28

    goto :goto_10

    :cond_28
    invoke-static/range {v19 .. v19}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v16

    .line 1199
    :goto_10
    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v7, -0x1

    const/4 v13, 0x0

    move-object/from16 v14, p5

    move-object v12, v11

    move-object/from16 v11, v16

    move/from16 v10, v18

    .end local v11    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .end local v18    # "pcmEncoding":I
    .local v10, "pcmEncoding":I
    .local v12, "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    invoke-static/range {v3 .. v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v1

    move-object v11, v12

    .end local v12    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .restart local v11    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    iput-object v1, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    goto :goto_11

    .line 1198
    .end local v10    # "pcmEncoding":I
    .end local v22    # "childPosition":I
    .restart local v3    # "childPosition":I
    .restart local v18    # "pcmEncoding":I
    :cond_29
    move/from16 v22, v3

    move/from16 v10, v18

    .line 1204
    .end local v3    # "childPosition":I
    .end local v18    # "pcmEncoding":I
    .restart local v10    # "pcmEncoding":I
    .restart local v22    # "childPosition":I
    :goto_11
    return-void
.end method

.method static parseCommonEncryptionSinfFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)Landroid/util/Pair;
    .locals 9
    .param p0, "parent"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "position"    # I
    .param p2, "size"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;",
            "II)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;",
            ">;"
        }
    .end annotation

    .line 1296
    add-int/lit8 v0, p1, 0x8

    .line 1297
    .local v0, "childPosition":I
    const/4 v1, -0x1

    .line 1298
    .local v1, "schemeInformationBoxPosition":I
    const/4 v2, 0x0

    .line 1299
    .local v2, "schemeInformationBoxSize":I
    const/4 v3, 0x0

    .line 1300
    .local v3, "schemeType":Ljava/lang/String;
    const/4 v4, 0x0

    .line 1301
    .local v4, "dataFormat":Ljava/lang/Integer;
    :goto_0
    sub-int v5, v0, p1

    if-ge v5, p2, :cond_3

    .line 1302
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1303
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v5

    .line 1304
    .local v5, "childAtomSize":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v6

    .line 1305
    .local v6, "childAtomType":I
    const v7, 0x66726d61

    if-ne v6, v7, :cond_0

    .line 1306
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_1

    .line 1307
    :cond_0
    const v7, 0x7363686d

    if-ne v6, v7, :cond_1

    .line 1308
    const/4 v7, 0x4

    invoke-virtual {p0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1310
    invoke-virtual {p0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    .line 1311
    :cond_1
    const v7, 0x73636869

    if-ne v6, v7, :cond_2

    .line 1312
    move v1, v0

    .line 1313
    move v2, v5

    .line 1315
    :cond_2
    :goto_1
    add-int/2addr v0, v5

    .line 1316
    .end local v5    # "childAtomSize":I
    .end local v6    # "childAtomType":I
    goto :goto_0

    .line 1318
    :cond_3
    const-string v5, "cenc"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "cbc1"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 1319
    const-string v5, "cens"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "cbcs"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_2

    .line 1328
    :cond_4
    const/4 v5, 0x0

    return-object v5

    .line 1320
    :cond_5
    :goto_2
    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_6

    move v7, v5

    goto :goto_3

    :cond_6
    move v7, v6

    :goto_3
    const-string v8, "frma atom is mandatory"

    invoke-static {v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 1321
    const/4 v7, -0x1

    if-eq v1, v7, :cond_7

    move v7, v5

    goto :goto_4

    :cond_7
    move v7, v6

    :goto_4
    const-string v8, "schi atom is mandatory"

    invoke-static {v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 1323
    invoke-static {p0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseSchiFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    move-result-object v7

    .line 1325
    .local v7, "encryptionBox":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;
    if-eqz v7, :cond_8

    goto :goto_5

    :cond_8
    move v5, v6

    :goto_5
    const-string/jumbo v6, "tenc atom is mandatory"

    invoke-static {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 1326
    invoke-static {v4, v7}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v5

    return-object v5
.end method

.method private static parseEdts(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;)Landroid/util/Pair;
    .locals 11
    .param p0, "edtsAtom"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;",
            ")",
            "Landroid/util/Pair<",
            "[J[J>;"
        }
    .end annotation

    .line 1002
    if-eqz p0, :cond_5

    const v0, 0x656c7374

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v0

    move-object v1, v0

    .local v1, "elst":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    if-nez v0, :cond_0

    goto :goto_3

    .line 1005
    :cond_0
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 1006
    .local v0, "elstData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1007
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 1008
    .local v2, "fullAtom":I
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomVersion(I)I

    move-result v3

    .line 1009
    .local v3, "version":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v4

    .line 1010
    .local v4, "entryCount":I
    new-array v5, v4, [J

    .line 1011
    .local v5, "editListDurations":[J
    new-array v6, v4, [J

    .line 1012
    .local v6, "editListMediaTimes":[J
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    if-ge v7, v4, :cond_4

    .line 1013
    nop

    .line 1014
    const/4 v8, 0x1

    if-ne v3, v8, :cond_1

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedLongToLong()J

    move-result-wide v9

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v9

    :goto_1
    aput-wide v9, v5, v7

    .line 1015
    if-ne v3, v8, :cond_2

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLong()J

    move-result-wide v9

    goto :goto_2

    :cond_2
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v9

    int-to-long v9, v9

    :goto_2
    aput-wide v9, v6, v7

    .line 1016
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readShort()S

    move-result v9

    .line 1017
    .local v9, "mediaRateInteger":I
    if-ne v9, v8, :cond_3

    .line 1021
    const/4 v8, 0x2

    invoke-virtual {v0, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1012
    .end local v9    # "mediaRateInteger":I
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 1019
    .restart local v9    # "mediaRateInteger":I
    :cond_3
    new-instance v8, Ljava/lang/IllegalArgumentException;

    const-string v10, "Unsupported media rate."

    invoke-direct {v8, v10}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v8

    .line 1023
    .end local v7    # "i":I
    .end local v9    # "mediaRateInteger":I
    :cond_4
    invoke-static {v5, v6}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v7

    return-object v7

    .line 1003
    .end local v0    # "elstData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .end local v1    # "elst":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .end local v2    # "fullAtom":I
    .end local v3    # "version":I
    .end local v4    # "entryCount":I
    .end local v5    # "editListDurations":[J
    .end local v6    # "editListMediaTimes":[J
    :cond_5
    :goto_3
    const/4 v0, 0x0

    invoke-static {v0, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0
.end method

.method private static parseEsdsFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Landroid/util/Pair;
    .locals 6
    .param p0, "parent"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "position"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;",
            "I)",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "[B>;"
        }
    .end annotation

    .line 1229
    add-int/lit8 v0, p1, 0x8

    add-int/lit8 v0, v0, 0x4

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1231
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1232
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseExpandableClassSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I

    .line 1233
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1235
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v2

    .line 1236
    .local v2, "flags":I
    and-int/lit16 v3, v2, 0x80

    if-eqz v3, :cond_0

    .line 1237
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1239
    :cond_0
    and-int/lit8 v3, v2, 0x40

    if-eqz v3, :cond_1

    .line 1240
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v3

    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1242
    :cond_1
    and-int/lit8 v3, v2, 0x20

    if-eqz v3, :cond_2

    .line 1243
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1247
    :cond_2
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1248
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseExpandableClassSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I

    .line 1251
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    .line 1252
    .local v1, "objectTypeIndication":I
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->getMimeTypeFromMp4ObjectType(I)Ljava/lang/String;

    move-result-object v3

    .line 1253
    .local v3, "mimeType":Ljava/lang/String;
    const-string v4, "audio/mpeg"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 1254
    const-string v4, "audio/vnd.dts"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 1255
    const-string v4, "audio/vnd.dts.hd"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_0

    .line 1259
    :cond_3
    const/16 v4, 0xc

    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1262
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1263
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseExpandableClassSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I

    move-result v0

    .line 1264
    .local v0, "initializationDataSize":I
    new-array v4, v0, [B

    .line 1265
    .local v4, "initializationData":[B
    const/4 v5, 0x0

    invoke-virtual {p0, v4, v5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 1266
    invoke-static {v3, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v5

    return-object v5

    .line 1256
    .end local v0    # "initializationDataSize":I
    .end local v4    # "initializationData":[B
    :cond_4
    :goto_0
    const/4 v0, 0x0

    invoke-static {v3, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0
.end method

.method private static parseExpandableClassSize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I
    .locals 4
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 1391
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 1392
    .local v0, "currentByte":I
    and-int/lit8 v1, v0, 0x7f

    .line 1393
    .local v1, "size":I
    :goto_0
    and-int/lit16 v2, v0, 0x80

    const/16 v3, 0x80

    if-ne v2, v3, :cond_0

    .line 1394
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 1395
    shl-int/lit8 v2, v1, 0x7

    and-int/lit8 v3, v0, 0x7f

    or-int v1, v2, v3

    goto :goto_0

    .line 1397
    :cond_0
    return v1
.end method

.method private static parseHdlr(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I
    .locals 1
    .param p0, "hdlr"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 695
    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 696
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    return v0
.end method

.method private static parseIlst(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 2
    .param p0, "ilst"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "limit"    # I

    .line 604
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 605
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 606
    .local v0, "entries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;>;"
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v1

    if-ge v1, p1, :cond_1

    .line 607
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/MetadataUtil;->parseIlstElement(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    move-result-object v1

    .line 608
    .local v1, "entry":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;
    if-eqz v1, :cond_0

    .line 609
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 611
    .end local v1    # "entry":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;
    :cond_0
    goto :goto_0

    .line 612
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;-><init>(Ljava/util/List;)V

    :goto_1
    return-object v1
.end method

.method private static parseMdhd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Landroid/util/Pair;
    .locals 7
    .param p0, "mdhd"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 722
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 723
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 724
    .local v1, "fullAtom":I
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomVersion(I)I

    move-result v2

    .line 725
    .local v2, "version":I
    if-nez v2, :cond_0

    move v3, v0

    goto :goto_0

    :cond_0
    const/16 v3, 0x10

    :goto_0
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 726
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v3

    .line 727
    .local v3, "timescale":J
    if-nez v2, :cond_1

    const/4 v0, 0x4

    :cond_1
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 728
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v0

    .line 729
    .local v0, "languageCode":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    shr-int/lit8 v6, v0, 0xa

    and-int/lit8 v6, v6, 0x1f

    add-int/lit8 v6, v6, 0x60

    int-to-char v6, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    shr-int/lit8 v6, v0, 0x5

    and-int/lit8 v6, v6, 0x1f

    add-int/lit8 v6, v6, 0x60

    int-to-char v6, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    and-int/lit8 v6, v0, 0x1f

    add-int/lit8 v6, v6, 0x60

    int-to-char v6, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 734
    .local v5, "language":Ljava/lang/String;
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static {v6, v5}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v6

    return-object v6
.end method

.method public static parseMdtaFromMeta(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 15
    .param p0, "meta"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    .line 540
    const v0, 0x68646c72    # 4.3148E24f

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v0

    .line 541
    .local v0, "hdlrAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    const v1, 0x6b657973

    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v1

    .line 542
    .local v1, "keysAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    const v2, 0x696c7374

    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v2

    .line 543
    .local v2, "ilstAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    const/4 v3, 0x0

    if-eqz v0, :cond_6

    if-eqz v1, :cond_6

    if-eqz v2, :cond_6

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 546
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseHdlr(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I

    move-result v4

    const v5, 0x6d647461

    if-eq v4, v5, :cond_0

    goto/16 :goto_4

    .line 552
    :cond_0
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 553
    .local v4, "keys":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    const/16 v5, 0xc

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 554
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v5

    .line 555
    .local v5, "entryCount":I
    new-array v6, v5, [Ljava/lang/String;

    .line 556
    .local v6, "keyNames":[Ljava/lang/String;
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    if-ge v7, v5, :cond_1

    .line 557
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v8

    .line 558
    .local v8, "entrySize":I
    const/4 v9, 0x4

    invoke-virtual {v4, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 559
    add-int/lit8 v9, v8, -0x8

    .line 560
    .local v9, "keySize":I
    invoke-virtual {v4, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readString(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v6, v7

    .line 556
    .end local v8    # "entrySize":I
    .end local v9    # "keySize":I
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 564
    .end local v7    # "i":I
    :cond_1
    iget-object v7, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 565
    .local v7, "ilst":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    const/16 v8, 0x8

    invoke-virtual {v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 566
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 567
    .local v9, "entries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;>;"
    :goto_1
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v10

    if-le v10, v8, :cond_4

    .line 568
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v10

    .line 569
    .local v10, "atomPosition":I
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v11

    .line 570
    .local v11, "atomSize":I
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v12

    add-int/lit8 v12, v12, -0x1

    .line 571
    .local v12, "keyIndex":I
    if-ltz v12, :cond_3

    array-length v13, v6

    if-ge v12, v13, :cond_3

    .line 572
    aget-object v13, v6, v12

    .line 573
    .local v13, "key":Ljava/lang/String;
    add-int v14, v10, v11

    .line 574
    invoke-static {v7, v14, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/MetadataUtil;->parseMdtaMetadataEntryFromIlst(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/MdtaMetadataEntry;

    move-result-object v14

    .line 575
    .local v14, "entry":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;
    if-eqz v14, :cond_2

    .line 576
    invoke-virtual {v9, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 578
    .end local v13    # "key":Ljava/lang/String;
    .end local v14    # "entry":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;
    :cond_2
    goto :goto_2

    .line 579
    :cond_3
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Skipped metadata with unknown key index: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v14, "AtomParsers"

    invoke-static {v14, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 581
    :goto_2
    add-int v13, v10, v11

    invoke-virtual {v7, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 582
    .end local v10    # "atomPosition":I
    .end local v11    # "atomSize":I
    .end local v12    # "keyIndex":I
    goto :goto_1

    .line 583
    :cond_4
    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_3

    :cond_5
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    invoke-direct {v3, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;-><init>(Ljava/util/List;)V

    :goto_3
    return-object v3

    .line 548
    .end local v4    # "keys":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .end local v5    # "entryCount":I
    .end local v6    # "keyNames":[Ljava/lang/String;
    .end local v7    # "ilst":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .end local v9    # "entries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;>;"
    :cond_6
    :goto_4
    return-object v3
.end method

.method private static parseMvhd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J
    .locals 5
    .param p0, "mvhd"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 622
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 623
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 624
    .local v1, "fullAtom":I
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomVersion(I)I

    move-result v2

    .line 625
    .local v2, "version":I
    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x10

    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 626
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v3

    return-wide v3
.end method

.method private static parsePaspFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)F
    .locals 4
    .param p0, "parent"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "position"    # I

    .line 1027
    add-int/lit8 v0, p1, 0x8

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1028
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v0

    .line 1029
    .local v0, "hSpacing":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v1

    .line 1030
    .local v1, "vSpacing":I
    int-to-float v2, v0

    int-to-float v3, v1

    div-float/2addr v2, v3

    return v2
.end method

.method private static parseProjFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)[B
    .locals 5
    .param p0, "parent"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "position"    # I
    .param p2, "size"    # I

    .line 1374
    add-int/lit8 v0, p1, 0x8

    .line 1375
    .local v0, "childPosition":I
    :goto_0
    sub-int v1, v0, p1

    if-ge v1, p2, :cond_1

    .line 1376
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1377
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 1378
    .local v1, "childAtomSize":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 1379
    .local v2, "childAtomType":I
    const v3, 0x70726f6a

    if-ne v2, v3, :cond_0

    .line 1380
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    add-int v4, v0, v1

    invoke-static {v3, v0, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    return-object v3

    .line 1382
    :cond_0
    add-int/2addr v0, v1

    .line 1383
    .end local v1    # "childAtomSize":I
    .end local v2    # "childAtomType":I
    goto :goto_0

    .line 1384
    :cond_1
    const/4 v1, 0x0

    return-object v1
.end method

.method private static parseSampleEntryEncryptionData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)Landroid/util/Pair;
    .locals 4
    .param p0, "parent"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "position"    # I
    .param p2, "size"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;",
            "II)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;",
            ">;"
        }
    .end annotation

    .line 1276
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 1277
    .local v0, "childPosition":I
    :goto_0
    sub-int v1, v0, p1

    if-ge v1, p2, :cond_2

    .line 1278
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1279
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 1280
    .local v1, "childAtomSize":I
    if-lez v1, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    const-string v3, "childAtomSize should be positive"

    invoke-static {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 1281
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 1282
    .local v2, "childAtomType":I
    const v3, 0x73696e66

    if-ne v2, v3, :cond_1

    .line 1283
    invoke-static {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseCommonEncryptionSinfFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)Landroid/util/Pair;

    move-result-object v3

    .line 1285
    .local v3, "result":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;>;"
    if-eqz v3, :cond_1

    .line 1286
    return-object v3

    .line 1289
    .end local v3    # "result":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;>;"
    :cond_1
    add-int/2addr v0, v1

    .line 1290
    .end local v1    # "childAtomSize":I
    .end local v2    # "childAtomType":I
    goto :goto_0

    .line 1291
    :cond_2
    const/4 v1, 0x0

    return-object v1
.end method

.method private static parseSchiFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;
    .locals 19
    .param p0, "parent"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "position"    # I
    .param p2, "size"    # I
    .param p3, "schemeType"    # Ljava/lang/String;

    .line 1334
    move-object/from16 v0, p0

    add-int/lit8 v1, p1, 0x8

    .line 1335
    .local v1, "childPosition":I
    :goto_0
    sub-int v2, v1, p1

    move/from16 v3, p2

    if-ge v2, v3, :cond_4

    .line 1336
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1337
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 1338
    .local v2, "childAtomSize":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v4

    .line 1339
    .local v4, "childAtomType":I
    const v5, 0x74656e63

    if-ne v4, v5, :cond_3

    .line 1340
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v5

    .line 1341
    .local v5, "fullAtom":I
    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomVersion(I)I

    move-result v6

    .line 1342
    .local v6, "version":I
    const/4 v7, 0x1

    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1343
    const/4 v8, 0x0

    .line 1344
    .local v8, "defaultCryptByteBlock":I
    const/4 v9, 0x0

    .line 1345
    .local v9, "defaultSkipByteBlock":I
    if-nez v6, :cond_0

    .line 1346
    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    move/from16 v16, v8

    move/from16 v17, v9

    goto :goto_1

    .line 1348
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v10

    .line 1349
    .local v10, "patternByte":I
    and-int/lit16 v11, v10, 0xf0

    shr-int/lit8 v8, v11, 0x4

    .line 1350
    and-int/lit8 v9, v10, 0xf

    move/from16 v16, v8

    move/from16 v17, v9

    .line 1352
    .end local v8    # "defaultCryptByteBlock":I
    .end local v9    # "defaultSkipByteBlock":I
    .end local v10    # "patternByte":I
    .local v16, "defaultCryptByteBlock":I
    .local v17, "defaultSkipByteBlock":I
    :goto_1
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v8

    const/4 v9, 0x0

    if-ne v8, v7, :cond_1

    move v12, v7

    goto :goto_2

    :cond_1
    move v12, v9

    .line 1353
    .local v12, "defaultIsProtected":Z
    :goto_2
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v14

    .line 1354
    .local v14, "defaultPerSampleIvSize":I
    const/16 v7, 0x10

    new-array v15, v7, [B

    .line 1355
    .local v15, "defaultKeyId":[B
    array-length v7, v15

    invoke-virtual {v0, v15, v9, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 1356
    const/4 v7, 0x0

    .line 1357
    .local v7, "constantIv":[B
    if-eqz v12, :cond_2

    if-nez v14, :cond_2

    .line 1358
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v8

    .line 1359
    .local v8, "constantIvSize":I
    new-array v7, v8, [B

    .line 1360
    invoke-virtual {v0, v7, v9, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    move-object/from16 v18, v7

    goto :goto_3

    .line 1362
    .end local v8    # "constantIvSize":I
    :cond_2
    move-object/from16 v18, v7

    .end local v7    # "constantIv":[B
    .local v18, "constantIv":[B
    :goto_3
    new-instance v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    move-object/from16 v13, p3

    invoke-direct/range {v11 .. v18}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;-><init>(ZLjava/lang/String;I[BII[B)V

    return-object v11

    .line 1365
    .end local v5    # "fullAtom":I
    .end local v6    # "version":I
    .end local v12    # "defaultIsProtected":Z
    .end local v14    # "defaultPerSampleIvSize":I
    .end local v15    # "defaultKeyId":[B
    .end local v16    # "defaultCryptByteBlock":I
    .end local v17    # "defaultSkipByteBlock":I
    .end local v18    # "constantIv":[B
    :cond_3
    add-int/2addr v1, v2

    .line 1366
    .end local v2    # "childAtomSize":I
    .end local v4    # "childAtomType":I
    goto :goto_0

    .line 1367
    :cond_4
    const/4 v2, 0x0

    return-object v2
.end method

.method public static parseStbl(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;
    .locals 71
    .param p0, "track"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    .param p1, "stblAtom"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .param p2, "gaplessInfoHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 147
    move-object/from16 v9, p1

    const v0, 0x7374737a

    invoke-virtual {v9, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v11

    .line 148
    .local v11, "stszAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    if-eqz v11, :cond_0

    .line 149
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StszSampleSizeBox;

    invoke-direct {v0, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StszSampleSizeBox;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;)V

    move-object v12, v0

    .local v0, "sampleSizeBox":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$SampleSizeBox;
    goto :goto_0

    .line 151
    .end local v0    # "sampleSizeBox":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$SampleSizeBox;
    :cond_0
    const v0, 0x73747a32

    invoke-virtual {v9, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v0

    .line 152
    .local v0, "stz2Atom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    if-eqz v0, :cond_30

    .line 155
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$Stz2SampleSizeBox;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$Stz2SampleSizeBox;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;)V

    move-object v12, v1

    .line 158
    .end local v0    # "stz2Atom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .local v12, "sampleSizeBox":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$SampleSizeBox;
    :goto_0
    invoke-interface {v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$SampleSizeBox;->getSampleCount()I

    move-result v13

    .line 159
    .local v13, "sampleCount":I
    const/4 v0, 0x0

    if-nez v13, :cond_1

    .line 160
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    new-array v2, v0, [J

    new-array v3, v0, [I

    new-array v5, v0, [J

    new-array v6, v0, [I

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v4, 0x0

    move-object v0, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;[J[II[J[IJ)V

    return-object v0

    .line 171
    :cond_1
    move-object/from16 v1, p0

    const/4 v2, 0x0

    .line 172
    .local v2, "chunkOffsetsAreLongs":Z
    const v3, 0x7374636f

    invoke-virtual {v9, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v3

    .line 173
    .local v3, "chunkOffsetsAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    if-nez v3, :cond_2

    .line 174
    const/4 v2, 0x1

    .line 175
    const v4, 0x636f3634

    invoke-virtual {v9, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v3

    move v14, v2

    move-object v15, v3

    goto :goto_1

    .line 173
    :cond_2
    move v14, v2

    move-object v15, v3

    .line 177
    .end local v2    # "chunkOffsetsAreLongs":Z
    .end local v3    # "chunkOffsetsAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .local v14, "chunkOffsetsAreLongs":Z
    .local v15, "chunkOffsetsAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    :goto_1
    iget-object v2, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 179
    .local v2, "chunkOffsets":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    const v3, 0x73747363

    invoke-virtual {v9, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v3

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 181
    .local v3, "stsc":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    const v4, 0x73747473

    invoke-virtual {v9, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v4

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 183
    .local v4, "stts":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    const v5, 0x73747373

    invoke-virtual {v9, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v5

    .line 184
    .local v5, "stssAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    const/4 v6, 0x0

    if-eqz v5, :cond_3

    iget-object v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    goto :goto_2

    :cond_3
    move-object v7, v6

    .line 186
    .local v7, "stss":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    :goto_2
    const v8, 0x63747473

    invoke-virtual {v9, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v8

    .line 187
    .local v8, "cttsAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    if-eqz v8, :cond_4

    iget-object v6, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 190
    .local v6, "ctts":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    :cond_4
    move/from16 v16, v0

    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;

    invoke-direct {v0, v3, v2, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Z)V

    .line 193
    .local v0, "chunkIterator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    move-object/from16 v17, v2

    .end local v2    # "chunkOffsets":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .local v17, "chunkOffsets":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    const/16 v2, 0xc

    invoke-virtual {v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 194
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v18

    const/4 v2, 0x1

    add-int/lit8 v18, v18, -0x1

    .line 195
    .local v18, "remainingTimestampDeltaChanges":I
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v20

    .line 196
    .local v20, "remainingSamplesAtTimestampDelta":I
    move/from16 v21, v2

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v2

    .line 199
    .local v2, "timestampDeltaInTimeUnits":I
    const/16 v22, 0x0

    .line 200
    .local v22, "remainingSamplesAtTimestampOffset":I
    const/16 v23, 0x0

    .line 201
    .local v23, "remainingTimestampOffsetChanges":I
    const/16 v24, 0x0

    .line 202
    .local v24, "timestampOffset":I
    if-eqz v6, :cond_5

    .line 203
    move-object/from16 v25, v3

    const/16 v3, 0xc

    .end local v3    # "stsc":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .local v25, "stsc":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    invoke-virtual {v6, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 204
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v23

    goto :goto_3

    .line 202
    .end local v25    # "stsc":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .restart local v3    # "stsc":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    :cond_5
    move-object/from16 v25, v3

    .line 207
    .end local v3    # "stsc":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .restart local v25    # "stsc":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    :goto_3
    const/4 v3, -0x1

    .line 208
    .local v3, "nextSynchronizationSampleIndex":I
    const/16 v26, 0x0

    .line 209
    .local v26, "remainingSynchronizationSamples":I
    if-eqz v7, :cond_7

    .line 210
    move/from16 v27, v3

    const/16 v3, 0xc

    .end local v3    # "nextSynchronizationSampleIndex":I
    .local v27, "nextSynchronizationSampleIndex":I
    invoke-virtual {v7, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 211
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v26

    .line 212
    if-lez v26, :cond_6

    .line 213
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    move-object/from16 v19, v7

    .end local v27    # "nextSynchronizationSampleIndex":I
    .restart local v3    # "nextSynchronizationSampleIndex":I
    goto :goto_4

    .line 216
    .end local v3    # "nextSynchronizationSampleIndex":I
    .restart local v27    # "nextSynchronizationSampleIndex":I
    :cond_6
    const/4 v7, 0x0

    move-object/from16 v19, v7

    move/from16 v3, v27

    goto :goto_4

    .line 209
    .end local v27    # "nextSynchronizationSampleIndex":I
    .restart local v3    # "nextSynchronizationSampleIndex":I
    :cond_7
    move/from16 v27, v3

    .end local v3    # "nextSynchronizationSampleIndex":I
    .restart local v27    # "nextSynchronizationSampleIndex":I
    move-object/from16 v19, v7

    .line 221
    .end local v7    # "stss":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .end local v27    # "nextSynchronizationSampleIndex":I
    .restart local v3    # "nextSynchronizationSampleIndex":I
    .local v19, "stss":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    :goto_4
    nop

    .line 222
    invoke-interface {v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$SampleSizeBox;->isFixedSampleSize()Z

    move-result v7

    if-eqz v7, :cond_8

    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 223
    move/from16 v27, v3

    .end local v3    # "nextSynchronizationSampleIndex":I
    .restart local v27    # "nextSynchronizationSampleIndex":I
    const-string v3, "audio/raw"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    if-nez v18, :cond_9

    if-nez v23, :cond_9

    if-nez v26, :cond_9

    move/from16 v3, v21

    goto :goto_5

    .line 222
    .end local v27    # "nextSynchronizationSampleIndex":I
    .restart local v3    # "nextSynchronizationSampleIndex":I
    :cond_8
    move/from16 v27, v3

    .line 223
    .end local v3    # "nextSynchronizationSampleIndex":I
    .restart local v27    # "nextSynchronizationSampleIndex":I
    :cond_9
    move/from16 v3, v16

    :goto_5
    move/from16 v28, v3

    .line 230
    .local v28, "isFixedSampleSizeRawAudio":Z
    const/4 v3, 0x0

    .line 233
    .local v3, "maximumSize":I
    const-wide/16 v29, 0x0

    .line 236
    .local v29, "timestampTimeUnits":J
    if-nez v28, :cond_18

    .line 237
    new-array v7, v13, [J

    .line 238
    .local v7, "offsets":[J
    move/from16 v31, v3

    .end local v3    # "maximumSize":I
    .local v31, "maximumSize":I
    new-array v3, v13, [I

    .line 239
    .local v3, "sizes":[I
    move-object/from16 v32, v4

    .end local v4    # "stts":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .local v32, "stts":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    new-array v4, v13, [J

    .line 240
    .local v4, "timestamps":[J
    move-object/from16 v33, v5

    .end local v5    # "stssAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .local v33, "stssAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    new-array v5, v13, [I

    .line 241
    .local v5, "flags":[I
    const-wide/16 v34, 0x0

    .line 242
    .local v34, "offset":J
    const/16 v36, 0x0

    .line 244
    .local v36, "remainingSamplesInChunk":I
    const/16 v37, 0x0

    move/from16 v38, v14

    move-object/from16 v39, v15

    move/from16 v9, v18

    move/from16 v14, v24

    move/from16 v15, v26

    move/from16 v18, v36

    move/from16 v10, v37

    move-object/from16 v36, v11

    move-object/from16 v37, v12

    move/from16 v11, v20

    move/from16 v12, v22

    move-wide/from16 v69, v34

    move-object/from16 v34, v6

    move-object/from16 v35, v8

    move/from16 v8, v27

    move/from16 v6, v31

    move-wide/from16 v26, v69

    .end local v20    # "remainingSamplesAtTimestampDelta":I
    .end local v22    # "remainingSamplesAtTimestampOffset":I
    .end local v24    # "timestampOffset":I
    .end local v27    # "nextSynchronizationSampleIndex":I
    .end local v31    # "maximumSize":I
    .local v6, "maximumSize":I
    .local v8, "nextSynchronizationSampleIndex":I
    .local v9, "remainingTimestampDeltaChanges":I
    .local v10, "i":I
    .local v11, "remainingSamplesAtTimestampDelta":I
    .local v12, "remainingSamplesAtTimestampOffset":I
    .local v14, "timestampOffset":I
    .local v15, "remainingSynchronizationSamples":I
    .local v18, "remainingSamplesInChunk":I
    .local v26, "offset":J
    .local v34, "ctts":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .local v35, "cttsAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .local v36, "stszAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .local v37, "sampleSizeBox":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$SampleSizeBox;
    .local v38, "chunkOffsetsAreLongs":Z
    .local v39, "chunkOffsetsAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    :goto_6
    move/from16 v20, v12

    .end local v12    # "remainingSamplesAtTimestampOffset":I
    .local v20, "remainingSamplesAtTimestampOffset":I
    const-string v12, "AtomParsers"

    if-ge v10, v13, :cond_12

    .line 246
    const/16 v22, 0x1

    .line 247
    .local v22, "chunkDataComplete":Z
    :goto_7
    if-nez v18, :cond_a

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->moveNext()Z

    move-result v24

    move/from16 v22, v24

    if-eqz v24, :cond_a

    .line 248
    move/from16 v40, v13

    move/from16 v24, v14

    .end local v13    # "sampleCount":I
    .end local v14    # "timestampOffset":I
    .restart local v24    # "timestampOffset":I
    .local v40, "sampleCount":I
    iget-wide v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->offset:J

    .line 249
    .end local v26    # "offset":J
    .local v13, "offset":J
    move-wide/from16 v26, v13

    .end local v13    # "offset":J
    .restart local v26    # "offset":J
    iget v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->numSamples:I

    move/from16 v18, v13

    move/from16 v14, v24

    move/from16 v13, v40

    .end local v18    # "remainingSamplesInChunk":I
    .local v13, "remainingSamplesInChunk":I
    goto :goto_7

    .line 247
    .end local v24    # "timestampOffset":I
    .end local v40    # "sampleCount":I
    .local v13, "sampleCount":I
    .restart local v14    # "timestampOffset":I
    .restart local v18    # "remainingSamplesInChunk":I
    :cond_a
    move/from16 v40, v13

    move/from16 v24, v14

    .line 251
    .end local v13    # "sampleCount":I
    .end local v14    # "timestampOffset":I
    .restart local v24    # "timestampOffset":I
    .restart local v40    # "sampleCount":I
    if-nez v22, :cond_b

    .line 252
    const-string v13, "Unexpected end of chunk data"

    invoke-static {v12, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    move v13, v10

    .line 254
    .end local v40    # "sampleCount":I
    .restart local v13    # "sampleCount":I
    invoke-static {v7, v13}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v7

    .line 255
    invoke-static {v3, v13}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v3

    .line 256
    invoke-static {v4, v13}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v4

    .line 257
    invoke-static {v5, v13}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v5

    .line 258
    move/from16 v10, v18

    goto/16 :goto_a

    .line 262
    .end local v13    # "sampleCount":I
    .restart local v40    # "sampleCount":I
    :cond_b
    move/from16 v12, v20

    move/from16 v14, v24

    if-eqz v34, :cond_d

    .line 263
    .end local v20    # "remainingSamplesAtTimestampOffset":I
    .end local v24    # "timestampOffset":I
    .restart local v12    # "remainingSamplesAtTimestampOffset":I
    .restart local v14    # "timestampOffset":I
    :goto_8
    if-nez v12, :cond_c

    if-lez v23, :cond_c

    .line 264
    invoke-virtual/range {v34 .. v34}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v12

    .line 270
    invoke-virtual/range {v34 .. v34}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v14

    .line 271
    add-int/lit8 v23, v23, -0x1

    goto :goto_8

    .line 273
    :cond_c
    add-int/lit8 v12, v12, -0x1

    .line 276
    :cond_d
    aput-wide v26, v7, v10

    .line 277
    invoke-interface/range {v37 .. v37}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$SampleSizeBox;->readNextSampleSize()I

    move-result v13

    aput v13, v3, v10

    .line 278
    aget v13, v3, v10

    if-le v13, v6, :cond_e

    .line 279
    aget v6, v3, v10

    .line 281
    :cond_e
    move-object v13, v3

    move-object/from16 v41, v4

    .end local v3    # "sizes":[I
    .end local v4    # "timestamps":[J
    .local v13, "sizes":[I
    .local v41, "timestamps":[J
    int-to-long v3, v14

    add-long v3, v29, v3

    aput-wide v3, v41, v10

    .line 284
    if-nez v19, :cond_f

    move/from16 v3, v21

    goto :goto_9

    :cond_f
    move/from16 v3, v16

    :goto_9
    aput v3, v5, v10

    .line 285
    if-ne v10, v8, :cond_10

    .line 286
    aput v21, v5, v10

    .line 287
    add-int/lit8 v15, v15, -0x1

    .line 288
    if-lez v15, :cond_10

    .line 289
    invoke-virtual/range {v19 .. v19}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v3

    add-int/lit8 v8, v3, -0x1

    .line 294
    :cond_10
    int-to-long v3, v2

    add-long v29, v29, v3

    .line 295
    add-int/lit8 v11, v11, -0x1

    .line 296
    if-nez v11, :cond_11

    if-lez v9, :cond_11

    .line 297
    invoke-virtual/range {v32 .. v32}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v3

    .line 304
    .end local v11    # "remainingSamplesAtTimestampDelta":I
    .local v3, "remainingSamplesAtTimestampDelta":I
    invoke-virtual/range {v32 .. v32}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 305
    add-int/lit8 v9, v9, -0x1

    move v11, v3

    .line 308
    .end local v3    # "remainingSamplesAtTimestampDelta":I
    .restart local v11    # "remainingSamplesAtTimestampDelta":I
    :cond_11
    aget v3, v13, v10

    int-to-long v3, v3

    add-long v26, v26, v3

    .line 309
    nop

    .end local v22    # "chunkDataComplete":Z
    add-int/lit8 v18, v18, -0x1

    .line 244
    add-int/lit8 v10, v10, 0x1

    move-object v3, v13

    move/from16 v13, v40

    move-object/from16 v4, v41

    goto/16 :goto_6

    .end local v12    # "remainingSamplesAtTimestampOffset":I
    .end local v40    # "sampleCount":I
    .end local v41    # "timestamps":[J
    .local v3, "sizes":[I
    .restart local v4    # "timestamps":[J
    .local v13, "sampleCount":I
    .restart local v20    # "remainingSamplesAtTimestampOffset":I
    :cond_12
    move-object/from16 v41, v4

    move/from16 v40, v13

    move/from16 v24, v14

    move-object v13, v3

    .end local v3    # "sizes":[I
    .end local v4    # "timestamps":[J
    .end local v14    # "timestampOffset":I
    .local v13, "sizes":[I
    .restart local v24    # "timestampOffset":I
    .restart local v40    # "sampleCount":I
    .restart local v41    # "timestamps":[J
    move/from16 v13, v40

    move/from16 v10, v18

    .line 311
    .end local v18    # "remainingSamplesInChunk":I
    .end local v40    # "sampleCount":I
    .end local v41    # "timestamps":[J
    .restart local v3    # "sizes":[I
    .restart local v4    # "timestamps":[J
    .local v10, "remainingSamplesInChunk":I
    .local v13, "sampleCount":I
    :goto_a
    move/from16 v18, v2

    move-object/from16 v22, v3

    move/from16 v14, v24

    .end local v2    # "timestampDeltaInTimeUnits":I
    .end local v3    # "sizes":[I
    .end local v24    # "timestampOffset":I
    .restart local v14    # "timestampOffset":I
    .local v18, "timestampDeltaInTimeUnits":I
    .local v22, "sizes":[I
    int-to-long v2, v14

    add-long v2, v29, v2

    .line 315
    .local v2, "duration":J
    const/16 v24, 0x1

    .line 316
    .local v24, "isCttsValid":Z
    :goto_b
    if-lez v23, :cond_14

    .line 317
    invoke-virtual/range {v34 .. v34}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v31

    if-eqz v31, :cond_13

    .line 318
    const/16 v24, 0x0

    .line 319
    goto :goto_c

    .line 321
    :cond_13
    invoke-virtual/range {v34 .. v34}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    .line 322
    add-int/lit8 v23, v23, -0x1

    goto :goto_b

    .line 324
    :cond_14
    :goto_c
    if-nez v15, :cond_16

    if-nez v11, :cond_16

    if-nez v10, :cond_16

    if-nez v9, :cond_16

    if-nez v20, :cond_16

    if-nez v24, :cond_15

    goto :goto_d

    :cond_15
    move-wide/from16 v40, v2

    move/from16 v31, v20

    goto :goto_f

    .line 330
    :cond_16
    :goto_d
    move-wide/from16 v40, v2

    .end local v2    # "duration":J
    .local v40, "duration":J
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Inconsistent stbl box for track "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->id:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": remainingSynchronizationSamples "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", remainingSamplesAtTimestampDelta "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", remainingSamplesInChunk "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", remainingTimestampDeltaChanges "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", remainingSamplesAtTimestampOffset "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v3, v20

    .end local v20    # "remainingSamplesAtTimestampOffset":I
    .local v3, "remainingSamplesAtTimestampOffset":I
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 344
    if-nez v24, :cond_17

    const-string v20, ", ctts invalid"

    goto :goto_e

    :cond_17
    const-string v20, ""

    :goto_e
    move/from16 v31, v3

    move-object/from16 v3, v20

    .end local v3    # "remainingSamplesAtTimestampOffset":I
    .local v31, "remainingSamplesAtTimestampOffset":I
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 330
    invoke-static {v12, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    .end local v10    # "remainingSamplesInChunk":I
    .end local v24    # "isCttsValid":Z
    .end local v26    # "offset":J
    :goto_f
    move-object v2, v5

    move-object v5, v4

    move v4, v6

    move-object v6, v2

    move/from16 v27, v8

    move/from16 v20, v11

    move/from16 v24, v14

    move/from16 v26, v15

    move-object/from16 v3, v22

    move/from16 v22, v31

    move-wide/from16 v41, v40

    move-object v2, v7

    goto :goto_11

    .line 347
    .end local v7    # "offsets":[J
    .end local v9    # "remainingTimestampDeltaChanges":I
    .end local v31    # "remainingSamplesAtTimestampOffset":I
    .end local v32    # "stts":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .end local v33    # "stssAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .end local v34    # "ctts":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .end local v35    # "cttsAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .end local v36    # "stszAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .end local v37    # "sampleSizeBox":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$SampleSizeBox;
    .end local v38    # "chunkOffsetsAreLongs":Z
    .end local v39    # "chunkOffsetsAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .end local v40    # "duration":J
    .local v2, "timestampDeltaInTimeUnits":I
    .local v3, "maximumSize":I
    .local v4, "stts":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .local v5, "stssAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .local v6, "ctts":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .local v8, "cttsAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .local v11, "stszAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .local v12, "sampleSizeBox":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$SampleSizeBox;
    .local v14, "chunkOffsetsAreLongs":Z
    .local v15, "chunkOffsetsAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .local v18, "remainingTimestampDeltaChanges":I
    .local v20, "remainingSamplesAtTimestampDelta":I
    .local v22, "remainingSamplesAtTimestampOffset":I
    .local v24, "timestampOffset":I
    .local v26, "remainingSynchronizationSamples":I
    .restart local v27    # "nextSynchronizationSampleIndex":I
    :cond_18
    move/from16 v31, v3

    move-object/from16 v32, v4

    move-object/from16 v33, v5

    move-object/from16 v34, v6

    move-object/from16 v35, v8

    move-object/from16 v36, v11

    move-object/from16 v37, v12

    move/from16 v40, v13

    move/from16 v38, v14

    move-object/from16 v39, v15

    .end local v3    # "maximumSize":I
    .end local v4    # "stts":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .end local v5    # "stssAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .end local v6    # "ctts":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .end local v8    # "cttsAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .end local v11    # "stszAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .end local v12    # "sampleSizeBox":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$SampleSizeBox;
    .end local v13    # "sampleCount":I
    .end local v14    # "chunkOffsetsAreLongs":Z
    .end local v15    # "chunkOffsetsAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .local v31, "maximumSize":I
    .restart local v32    # "stts":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .restart local v33    # "stssAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .restart local v34    # "ctts":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .restart local v35    # "cttsAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .restart local v36    # "stszAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .restart local v37    # "sampleSizeBox":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$SampleSizeBox;
    .restart local v38    # "chunkOffsetsAreLongs":Z
    .restart local v39    # "chunkOffsetsAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .local v40, "sampleCount":I
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->length:I

    new-array v3, v3, [J

    .line 348
    .local v3, "chunkOffsetsBytes":[J
    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->length:I

    new-array v4, v4, [I

    .line 349
    .local v4, "chunkSampleCounts":[I
    :goto_10
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->moveNext()Z

    move-result v5

    if-eqz v5, :cond_19

    .line 350
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->index:I

    iget-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->offset:J

    aput-wide v6, v3, v5

    .line 351
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->index:I

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;->numSamples:I

    aput v6, v4, v5

    goto :goto_10

    .line 353
    :cond_19
    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    .line 354
    invoke-static {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getPcmFrameSize(II)I

    move-result v5

    .line 355
    .local v5, "fixedSampleSize":I
    int-to-long v6, v2

    invoke-static {v5, v3, v4, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FixedSampleSizeRechunker;->rechunk(I[J[IJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FixedSampleSizeRechunker$Results;

    move-result-object v6

    .line 357
    .local v6, "rechunkedResults":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FixedSampleSizeRechunker$Results;
    iget-object v7, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FixedSampleSizeRechunker$Results;->offsets:[J

    .line 358
    .restart local v7    # "offsets":[J
    iget-object v8, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FixedSampleSizeRechunker$Results;->sizes:[I

    .line 359
    .local v8, "sizes":[I
    iget v9, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FixedSampleSizeRechunker$Results;->maximumSize:I

    .line 360
    .end local v31    # "maximumSize":I
    .local v9, "maximumSize":I
    iget-object v10, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FixedSampleSizeRechunker$Results;->timestamps:[J

    .line 361
    .local v10, "timestamps":[J
    iget-object v11, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FixedSampleSizeRechunker$Results;->flags:[I

    .line 362
    .local v11, "flags":[I
    iget-wide v12, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FixedSampleSizeRechunker$Results;->duration:J

    move-object v3, v8

    move v4, v9

    move-object v5, v10

    move-object v6, v11

    move-wide/from16 v41, v12

    move/from16 v9, v18

    move/from16 v13, v40

    move/from16 v18, v2

    move-object v2, v7

    .line 364
    .end local v7    # "offsets":[J
    .end local v8    # "sizes":[I
    .end local v10    # "timestamps":[J
    .end local v11    # "flags":[I
    .end local v40    # "sampleCount":I
    .local v2, "offsets":[J
    .local v3, "sizes":[I
    .local v4, "maximumSize":I
    .local v5, "timestamps":[J
    .local v6, "flags":[I
    .local v9, "remainingTimestampDeltaChanges":I
    .restart local v13    # "sampleCount":I
    .local v18, "timestampDeltaInTimeUnits":I
    .local v41, "duration":J
    :goto_11
    const-wide/32 v43, 0xf4240

    iget-wide v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    move-wide/from16 v45, v7

    invoke-static/range {v41 .. v46}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v7

    .line 366
    .local v7, "durationUs":J
    iget-object v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    const-wide/32 v11, 0xf4240

    if-nez v10, :cond_1a

    .line 367
    iget-wide v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    invoke-static {v5, v11, v12, v14, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestampsInPlace([JJJ)V

    .line 368
    move-object v10, v0

    .end local v0    # "chunkIterator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    .local v10, "chunkIterator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;[J[II[J[IJ)V

    move-wide v14, v7

    .end local v7    # "durationUs":J
    .local v14, "durationUs":J
    return-object v0

    .line 379
    .end local v10    # "chunkIterator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    .end local v14    # "durationUs":J
    .restart local v0    # "chunkIterator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    .restart local v7    # "durationUs":J
    :cond_1a
    move-object v10, v0

    move-wide v14, v7

    .end local v0    # "chunkIterator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    .end local v7    # "durationUs":J
    .restart local v10    # "chunkIterator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    .restart local v14    # "durationUs":J
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    array-length v0, v0

    move/from16 v7, v21

    const-wide/16 v48, 0x0

    if-ne v0, v7, :cond_1e

    iget v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->type:I

    if-ne v0, v7, :cond_1e

    array-length v0, v5

    const/4 v7, 0x2

    if-lt v0, v7, :cond_1e

    .line 382
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListMediaTimes:[J

    aget-wide v44, v0, v16

    .line 383
    .local v44, "editStartTime":J
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    aget-wide v50, v0, v16

    iget-wide v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    iget-wide v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->movieTimescale:J

    move-wide/from16 v52, v7

    move-wide/from16 v54, v11

    invoke-static/range {v50 .. v55}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v7

    add-long v46, v44, v7

    .line 385
    .local v46, "editEndTime":J
    move-wide/from16 v42, v41

    move-object/from16 v41, v5

    .end local v5    # "timestamps":[J
    .local v41, "timestamps":[J
    .local v42, "duration":J
    invoke-static/range {v41 .. v47}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->canApplyEditWithGaplessInfo([JJJJ)Z

    move-result v0

    move-wide/from16 v41, v42

    .end local v42    # "duration":J
    .restart local v5    # "timestamps":[J
    .local v41, "duration":J
    if-eqz v0, :cond_1e

    .line 386
    sub-long v50, v41, v46

    .line 387
    .local v50, "paddingTimeUnits":J
    aget-wide v7, v5, v16

    sub-long v58, v44, v7

    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    int-to-long v7, v0

    iget-wide v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    move-wide/from16 v60, v7

    move-wide/from16 v62, v11

    invoke-static/range {v58 .. v63}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v11

    .line 389
    .local v11, "encoderDelay":J
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    int-to-long v7, v0

    move-object v0, v2

    move-object/from16 v31, v3

    .end local v2    # "offsets":[J
    .end local v3    # "sizes":[I
    .local v0, "offsets":[J
    .local v31, "sizes":[I
    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    move-wide/from16 v54, v2

    move-wide/from16 v52, v7

    invoke-static/range {v50 .. v55}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v2

    .line 391
    .local v2, "encoderPadding":J
    cmp-long v7, v11, v48

    if-nez v7, :cond_1c

    cmp-long v7, v2, v48

    if-eqz v7, :cond_1b

    goto :goto_12

    :cond_1b
    move-object v2, v0

    move-object/from16 v3, v31

    goto :goto_13

    :cond_1c
    :goto_12
    const-wide/32 v7, 0x7fffffff

    cmp-long v40, v11, v7

    if-gtz v40, :cond_1d

    cmp-long v7, v2, v7

    if-gtz v7, :cond_1d

    .line 393
    long-to-int v7, v11

    move-object/from16 v8, p2

    iput v7, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;->encoderDelay:I

    .line 394
    long-to-int v7, v2

    iput v7, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;->encoderPadding:I

    .line 395
    move-wide/from16 v52, v2

    .end local v2    # "encoderPadding":J
    .local v52, "encoderPadding":J
    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    move-object/from16 v40, v6

    const-wide/32 v6, 0xf4240

    .end local v6    # "flags":[I
    .local v40, "flags":[I
    invoke-static {v5, v6, v7, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestampsInPlace([JJJ)V

    .line 396
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    aget-wide v54, v2, v16

    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->movieTimescale:J

    .line 397
    const-wide/32 v56, 0xf4240

    move-wide/from16 v58, v2

    invoke-static/range {v54 .. v59}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v2

    .line 399
    .local v2, "editedDurationUs":J
    move-wide v7, v2

    move-object v2, v0

    .end local v0    # "offsets":[J
    .local v2, "offsets":[J
    .local v7, "editedDurationUs":J
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    move-object/from16 v3, v31

    move-object/from16 v6, v40

    .end local v31    # "sizes":[I
    .end local v40    # "flags":[I
    .restart local v3    # "sizes":[I
    .restart local v6    # "flags":[I
    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;[J[II[J[IJ)V

    return-object v0

    .line 391
    .end local v3    # "sizes":[I
    .end local v7    # "editedDurationUs":J
    .end local v52    # "encoderPadding":J
    .restart local v0    # "offsets":[J
    .local v2, "encoderPadding":J
    .restart local v31    # "sizes":[I
    :cond_1d
    move-wide/from16 v52, v2

    move-object/from16 v3, v31

    move-object v2, v0

    .line 405
    .end local v0    # "offsets":[J
    .end local v11    # "encoderDelay":J
    .end local v31    # "sizes":[I
    .end local v44    # "editStartTime":J
    .end local v46    # "editEndTime":J
    .end local v50    # "paddingTimeUnits":J
    .local v2, "offsets":[J
    .restart local v3    # "sizes":[I
    :cond_1e
    :goto_13
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    array-length v0, v0

    const/4 v7, 0x1

    if-ne v0, v7, :cond_20

    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    aget-wide v7, v0, v16

    cmp-long v0, v7, v48

    if-nez v0, :cond_20

    .line 409
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListMediaTimes:[J

    aget-wide v11, v0, v16

    .line 410
    .local v11, "editStartTime":J
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_14
    array-length v7, v5

    if-ge v0, v7, :cond_1f

    .line 411
    aget-wide v7, v5, v0

    sub-long v43, v7, v11

    iget-wide v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    .line 412
    const-wide/32 v45, 0xf4240

    move-wide/from16 v47, v7

    invoke-static/range {v43 .. v48}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v7

    aput-wide v7, v5, v0

    .line 410
    add-int/lit8 v0, v0, 0x1

    goto :goto_14

    .line 415
    .end local v0    # "i":I
    :cond_1f
    sub-long v43, v41, v11

    iget-wide v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    .line 416
    const-wide/32 v45, 0xf4240

    move-wide/from16 v47, v7

    invoke-static/range {v43 .. v48}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v7

    .line 417
    .end local v14    # "durationUs":J
    .local v7, "durationUs":J
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;[J[II[J[IJ)V

    move-object/from16 v31, v3

    move-object v3, v1

    move-object/from16 v1, v31

    move/from16 v31, v4

    move-object v4, v5

    move-object v5, v0

    move-object v0, v2

    move-object v2, v6

    .end local v3    # "sizes":[I
    .end local v5    # "timestamps":[J
    .end local v6    # "flags":[I
    .local v0, "offsets":[J
    .local v1, "sizes":[I
    .local v2, "flags":[I
    .local v4, "timestamps":[J
    .local v31, "maximumSize":I
    return-object v5

    .line 405
    .end local v0    # "offsets":[J
    .end local v1    # "sizes":[I
    .end local v7    # "durationUs":J
    .end local v11    # "editStartTime":J
    .end local v31    # "maximumSize":I
    .local v2, "offsets":[J
    .restart local v3    # "sizes":[I
    .local v4, "maximumSize":I
    .restart local v5    # "timestamps":[J
    .restart local v6    # "flags":[I
    .restart local v14    # "durationUs":J
    :cond_20
    move-object v0, v3

    move-object v3, v1

    move-object v1, v0

    move-object v0, v2

    move/from16 v31, v4

    move-object v4, v5

    move-object v2, v6

    .line 422
    .end local v3    # "sizes":[I
    .end local v5    # "timestamps":[J
    .end local v6    # "flags":[I
    .restart local v0    # "offsets":[J
    .restart local v1    # "sizes":[I
    .local v2, "flags":[I
    .local v4, "timestamps":[J
    .restart local v31    # "maximumSize":I
    iget v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->type:I

    const/4 v7, 0x1

    if-ne v5, v7, :cond_21

    const/4 v5, 0x1

    goto :goto_15

    :cond_21
    move/from16 v5, v16

    :goto_15
    move v11, v5

    .line 425
    .local v11, "omitClippedSample":Z
    const/4 v5, 0x0

    .line 426
    .local v5, "editedSampleCount":I
    const/4 v6, 0x0

    .line 427
    .local v6, "nextSampleIndex":I
    const/4 v7, 0x0

    .line 428
    .local v7, "copyMetadata":Z
    iget-object v8, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    array-length v8, v8

    new-array v12, v8, [I

    .line 429
    .local v12, "startIndices":[I
    iget-object v8, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    array-length v8, v8

    new-array v8, v8, [I

    .line 430
    .local v8, "endIndices":[I
    const/16 v40, 0x0

    move/from16 v69, v40

    move/from16 v40, v7

    move/from16 v7, v69

    .local v7, "i":I
    .local v40, "copyMetadata":Z
    :goto_16
    move-object/from16 v43, v8

    .end local v8    # "endIndices":[I
    .local v43, "endIndices":[I
    iget-object v8, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    array-length v8, v8

    if-ge v7, v8, :cond_26

    .line 431
    iget-object v8, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListMediaTimes:[J

    move/from16 v44, v7

    .end local v7    # "i":I
    .local v44, "i":I
    aget-wide v7, v8, v44

    .line 432
    .local v7, "editMediaTime":J
    const-wide/16 v45, -0x1

    cmp-long v45, v7, v45

    if-eqz v45, :cond_25

    .line 433
    move/from16 v45, v9

    .end local v9    # "remainingTimestampDeltaChanges":I
    .local v45, "remainingTimestampDeltaChanges":I
    iget-object v9, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    aget-wide v50, v9, v44

    move-object/from16 v46, v10

    .end local v10    # "chunkIterator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    .local v46, "chunkIterator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    iget-wide v9, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    move-wide/from16 v52, v9

    iget-wide v9, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->movieTimescale:J

    .line 434
    move-wide/from16 v54, v9

    invoke-static/range {v50 .. v55}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v9

    .line 436
    .local v9, "editDuration":J
    nop

    .line 437
    move-wide/from16 v50, v9

    const/4 v9, 0x1

    .end local v9    # "editDuration":J
    .local v50, "editDuration":J
    invoke-static {v4, v7, v8, v9, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->binarySearchFloor([JJZZ)I

    move-result v10

    aput v10, v12, v44

    .line 439
    add-long v9, v7, v50

    .line 440
    move-wide/from16 v52, v7

    move/from16 v7, v16

    .end local v7    # "editMediaTime":J
    .local v52, "editMediaTime":J
    invoke-static {v4, v9, v10, v11, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->binarySearchCeil([JJZZ)I

    move-result v8

    aput v8, v43, v44

    .line 445
    :goto_17
    aget v8, v12, v44

    aget v9, v43, v44

    if-ge v8, v9, :cond_22

    aget v8, v12, v44

    aget v8, v2, v8

    const/16 v21, 0x1

    and-int/lit8 v8, v8, 0x1

    if-nez v8, :cond_23

    .line 451
    aget v8, v12, v44

    add-int/lit8 v8, v8, 0x1

    aput v8, v12, v44

    goto :goto_17

    .line 445
    :cond_22
    const/16 v21, 0x1

    .line 453
    :cond_23
    aget v8, v43, v44

    aget v9, v12, v44

    sub-int/2addr v8, v9

    add-int/2addr v5, v8

    .line 454
    aget v8, v12, v44

    if-eq v6, v8, :cond_24

    move/from16 v8, v21

    goto :goto_18

    :cond_24
    move v8, v7

    :goto_18
    or-int v8, v40, v8

    .line 455
    .end local v40    # "copyMetadata":Z
    .local v8, "copyMetadata":Z
    aget v6, v43, v44

    move/from16 v40, v8

    goto :goto_19

    .line 432
    .end local v8    # "copyMetadata":Z
    .end local v45    # "remainingTimestampDeltaChanges":I
    .end local v46    # "chunkIterator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    .end local v50    # "editDuration":J
    .end local v52    # "editMediaTime":J
    .restart local v7    # "editMediaTime":J
    .local v9, "remainingTimestampDeltaChanges":I
    .restart local v10    # "chunkIterator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    .restart local v40    # "copyMetadata":Z
    :cond_25
    move-wide/from16 v52, v7

    move/from16 v45, v9

    move-object/from16 v46, v10

    move/from16 v7, v16

    const/16 v21, 0x1

    .line 430
    .end local v7    # "editMediaTime":J
    .end local v9    # "remainingTimestampDeltaChanges":I
    .end local v10    # "chunkIterator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    .restart local v45    # "remainingTimestampDeltaChanges":I
    .restart local v46    # "chunkIterator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    :goto_19
    add-int/lit8 v8, v44, 0x1

    move/from16 v16, v7

    move v7, v8

    move-object/from16 v8, v43

    move/from16 v9, v45

    move-object/from16 v10, v46

    .end local v44    # "i":I
    .local v8, "i":I
    goto/16 :goto_16

    .end local v8    # "i":I
    .end local v45    # "remainingTimestampDeltaChanges":I
    .end local v46    # "chunkIterator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    .local v7, "i":I
    .restart local v9    # "remainingTimestampDeltaChanges":I
    .restart local v10    # "chunkIterator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    :cond_26
    move/from16 v44, v7

    move/from16 v45, v9

    move-object/from16 v46, v10

    move/from16 v7, v16

    const/16 v21, 0x1

    .line 458
    .end local v7    # "i":I
    .end local v9    # "remainingTimestampDeltaChanges":I
    .end local v10    # "chunkIterator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    .restart local v45    # "remainingTimestampDeltaChanges":I
    .restart local v46    # "chunkIterator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    if-eq v5, v13, :cond_27

    goto :goto_1a

    :cond_27
    move/from16 v21, v7

    :goto_1a
    or-int v9, v40, v21

    .line 461
    .end local v40    # "copyMetadata":Z
    .local v9, "copyMetadata":Z
    if-eqz v9, :cond_28

    new-array v8, v5, [J

    goto :goto_1b

    :cond_28
    move-object v8, v0

    .line 462
    .local v8, "editedOffsets":[J
    :goto_1b
    if-eqz v9, :cond_29

    new-array v10, v5, [I

    goto :goto_1c

    :cond_29
    move-object v10, v1

    .line 463
    .local v10, "editedSizes":[I
    :goto_1c
    if-eqz v9, :cond_2a

    goto :goto_1d

    :cond_2a
    move/from16 v7, v31

    .line 464
    .local v7, "editedMaximumSize":I
    :goto_1d
    if-eqz v9, :cond_2b

    move-object/from16 v16, v4

    .end local v4    # "timestamps":[J
    .local v16, "timestamps":[J
    new-array v4, v5, [I

    goto :goto_1e

    .end local v16    # "timestamps":[J
    .restart local v4    # "timestamps":[J
    :cond_2b
    move-object/from16 v16, v4

    .end local v4    # "timestamps":[J
    .restart local v16    # "timestamps":[J
    move-object v4, v2

    .line 465
    .local v4, "editedFlags":[I
    :goto_1e
    move/from16 v21, v6

    move v6, v5

    .end local v5    # "editedSampleCount":I
    .local v6, "editedSampleCount":I
    .local v21, "nextSampleIndex":I
    new-array v5, v6, [J

    .line 466
    .local v5, "editedTimestamps":[J
    const-wide/16 v50, 0x0

    .line 467
    .local v50, "pts":J
    const/16 v40, 0x0

    .line 468
    .local v40, "sampleIndex":I
    const/16 v44, 0x0

    move/from16 v69, v44

    move-object/from16 v44, v5

    move/from16 v5, v69

    move/from16 v69, v40

    move/from16 v40, v9

    move/from16 v9, v69

    .local v5, "i":I
    .local v9, "sampleIndex":I
    .local v40, "copyMetadata":Z
    .local v44, "editedTimestamps":[J
    :goto_1f
    move/from16 v47, v6

    .end local v6    # "editedSampleCount":I
    .local v47, "editedSampleCount":I
    iget-object v6, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    array-length v6, v6

    if-ge v5, v6, :cond_2f

    .line 469
    iget-object v6, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListMediaTimes:[J

    aget-wide v56, v6, v5

    .line 470
    .local v56, "editMediaTime":J
    aget v6, v12, v5

    .line 471
    .local v6, "startIndex":I
    move/from16 v58, v5

    .end local v5    # "i":I
    .local v58, "i":I
    aget v5, v43, v58

    .line 472
    .local v5, "endIndex":I
    if-eqz v40, :cond_2c

    .line 473
    move/from16 v59, v7

    .end local v7    # "editedMaximumSize":I
    .local v59, "editedMaximumSize":I
    sub-int v7, v5, v6

    .line 474
    .local v7, "count":I
    invoke-static {v0, v6, v8, v9, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 475
    invoke-static {v1, v6, v10, v9, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 476
    invoke-static {v2, v6, v4, v9, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_20

    .line 472
    .end local v59    # "editedMaximumSize":I
    .local v7, "editedMaximumSize":I
    :cond_2c
    move/from16 v59, v7

    .line 478
    .end local v7    # "editedMaximumSize":I
    .restart local v59    # "editedMaximumSize":I
    :goto_20
    move v7, v6

    move/from16 v69, v59

    move/from16 v59, v9

    move/from16 v9, v69

    .local v7, "j":I
    .local v9, "editedMaximumSize":I
    .local v59, "sampleIndex":I
    :goto_21
    if-ge v7, v5, :cond_2e

    .line 479
    const-wide/32 v52, 0xf4240

    move-object/from16 v60, v0

    move-object/from16 v61, v1

    .end local v0    # "offsets":[J
    .end local v1    # "sizes":[I
    .local v60, "offsets":[J
    .local v61, "sizes":[I
    iget-wide v0, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->movieTimescale:J

    move-wide/from16 v54, v0

    invoke-static/range {v50 .. v55}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v0

    .line 480
    .local v0, "ptsUs":J
    aget-wide v52, v16, v7

    move-wide/from16 v54, v0

    .end local v0    # "ptsUs":J
    .local v54, "ptsUs":J
    sub-long v0, v52, v56

    .line 482
    move-object/from16 v62, v4

    move/from16 v52, v5

    move-wide/from16 v4, v48

    .end local v4    # "editedFlags":[I
    .end local v5    # "endIndex":I
    .local v52, "endIndex":I
    .local v62, "editedFlags":[I
    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v63

    iget-wide v0, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    .line 481
    const-wide/32 v65, 0xf4240

    move-wide/from16 v67, v0

    invoke-static/range {v63 .. v68}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v0

    .line 483
    .local v0, "timeInSegmentUs":J
    add-long v48, v54, v0

    aput-wide v48, v44, v59

    .line 484
    if-eqz v40, :cond_2d

    aget v4, v10, v59

    if-le v4, v9, :cond_2d

    .line 485
    aget v9, v61, v7

    .line 487
    :cond_2d
    nop

    .end local v0    # "timeInSegmentUs":J
    .end local v54    # "ptsUs":J
    add-int/lit8 v59, v59, 0x1

    .line 478
    add-int/lit8 v7, v7, 0x1

    move/from16 v5, v52

    move-object/from16 v0, v60

    move-object/from16 v1, v61

    move-object/from16 v4, v62

    const-wide/16 v48, 0x0

    goto :goto_21

    .end local v52    # "endIndex":I
    .end local v60    # "offsets":[J
    .end local v61    # "sizes":[I
    .end local v62    # "editedFlags":[I
    .local v0, "offsets":[J
    .restart local v1    # "sizes":[I
    .restart local v4    # "editedFlags":[I
    .restart local v5    # "endIndex":I
    :cond_2e
    move-object/from16 v60, v0

    move-object/from16 v61, v1

    move-object/from16 v62, v4

    move/from16 v52, v5

    .line 489
    .end local v0    # "offsets":[J
    .end local v1    # "sizes":[I
    .end local v4    # "editedFlags":[I
    .end local v5    # "endIndex":I
    .end local v7    # "j":I
    .restart local v52    # "endIndex":I
    .restart local v60    # "offsets":[J
    .restart local v61    # "sizes":[I
    .restart local v62    # "editedFlags":[I
    iget-object v0, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    aget-wide v4, v0, v58

    add-long v50, v50, v4

    .line 468
    .end local v6    # "startIndex":I
    .end local v52    # "endIndex":I
    .end local v56    # "editMediaTime":J
    add-int/lit8 v5, v58, 0x1

    move v7, v9

    move/from16 v6, v47

    move/from16 v9, v59

    move-object/from16 v0, v60

    move-object/from16 v4, v62

    const-wide/16 v48, 0x0

    .end local v58    # "i":I
    .local v5, "i":I
    goto/16 :goto_1f

    .end local v59    # "sampleIndex":I
    .end local v60    # "offsets":[J
    .end local v61    # "sizes":[I
    .end local v62    # "editedFlags":[I
    .restart local v0    # "offsets":[J
    .restart local v1    # "sizes":[I
    .restart local v4    # "editedFlags":[I
    .local v7, "editedMaximumSize":I
    .local v9, "sampleIndex":I
    :cond_2f
    move-object/from16 v60, v0

    move-object/from16 v61, v1

    move-object/from16 v62, v4

    move/from16 v58, v5

    move/from16 v59, v7

    .line 491
    .end local v0    # "offsets":[J
    .end local v1    # "sizes":[I
    .end local v4    # "editedFlags":[I
    .end local v5    # "i":I
    .end local v7    # "editedMaximumSize":I
    .local v59, "editedMaximumSize":I
    .restart local v60    # "offsets":[J
    .restart local v61    # "sizes":[I
    .restart local v62    # "editedFlags":[I
    iget-wide v0, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->movieTimescale:J

    .line 492
    const-wide/32 v52, 0xf4240

    move-wide/from16 v54, v0

    invoke-static/range {v50 .. v55}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v0

    .line 493
    .local v0, "editedDurationUs":J
    move-object v6, v2

    move-object v2, v8

    move-wide v7, v0

    .end local v0    # "editedDurationUs":J
    .end local v8    # "editedOffsets":[J
    .local v2, "editedOffsets":[J
    .local v6, "flags":[I
    .local v7, "editedDurationUs":J
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    move-object v1, v3

    move-object v3, v10

    move-object/from16 v5, v44

    move/from16 v4, v59

    move-object v10, v6

    move-object/from16 v6, v62

    .end local v44    # "editedTimestamps":[J
    .end local v59    # "editedMaximumSize":I
    .end local v62    # "editedFlags":[I
    .local v3, "editedSizes":[I
    .local v4, "editedMaximumSize":I
    .local v5, "editedTimestamps":[J
    .local v6, "editedFlags":[I
    .local v10, "flags":[I
    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;[J[II[J[IJ)V

    .end local v6    # "editedFlags":[I
    .restart local v62    # "editedFlags":[I
    return-object v0

    .line 153
    .end local v2    # "editedOffsets":[J
    .end local v3    # "editedSizes":[I
    .end local v4    # "editedMaximumSize":I
    .end local v5    # "editedTimestamps":[J
    .end local v7    # "editedDurationUs":J
    .end local v9    # "sampleIndex":I
    .end local v10    # "flags":[I
    .end local v12    # "startIndices":[I
    .end local v13    # "sampleCount":I
    .end local v14    # "durationUs":J
    .end local v16    # "timestamps":[J
    .end local v17    # "chunkOffsets":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .end local v18    # "timestampDeltaInTimeUnits":I
    .end local v19    # "stss":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .end local v20    # "remainingSamplesAtTimestampDelta":I
    .end local v21    # "nextSampleIndex":I
    .end local v22    # "remainingSamplesAtTimestampOffset":I
    .end local v23    # "remainingTimestampOffsetChanges":I
    .end local v24    # "timestampOffset":I
    .end local v25    # "stsc":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .end local v26    # "remainingSynchronizationSamples":I
    .end local v27    # "nextSynchronizationSampleIndex":I
    .end local v28    # "isFixedSampleSizeRawAudio":Z
    .end local v29    # "timestampTimeUnits":J
    .end local v31    # "maximumSize":I
    .end local v32    # "stts":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .end local v33    # "stssAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .end local v34    # "ctts":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .end local v35    # "cttsAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .end local v36    # "stszAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .end local v37    # "sampleSizeBox":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$SampleSizeBox;
    .end local v38    # "chunkOffsetsAreLongs":Z
    .end local v39    # "chunkOffsetsAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .end local v40    # "copyMetadata":Z
    .end local v41    # "duration":J
    .end local v43    # "endIndices":[I
    .end local v45    # "remainingTimestampDeltaChanges":I
    .end local v46    # "chunkIterator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$ChunkIterator;
    .end local v47    # "editedSampleCount":I
    .end local v50    # "pts":J
    .end local v60    # "offsets":[J
    .end local v61    # "sizes":[I
    .end local v62    # "editedFlags":[I
    .local v0, "stz2Atom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .local v11, "stszAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    :cond_30
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v2, "Track has no sample table size information"

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static parseStsd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;
    .locals 11
    .param p0, "stsd"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "trackId"    # I
    .param p2, "rotationDegrees"    # I
    .param p3, "language"    # Ljava/lang/String;
    .param p4, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .param p5, "isQuickTime"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 750
    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 751
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v10

    .line 752
    .local v10, "numberOfEntries":I
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;

    invoke-direct {v6, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;-><init>(I)V

    .line 753
    .local v6, "out":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;
    const/4 v1, 0x0

    move v8, v1

    .local v8, "i":I
    :goto_0
    if-ge v8, v10, :cond_8

    .line 754
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v2

    .line 755
    .local v2, "childStartPosition":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v3

    .line 756
    .local v3, "childAtomSize":I
    if-lez v3, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_1
    const-string v4, "childAtomSize should be positive"

    invoke-static {v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 757
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 758
    .local v1, "childAtomType":I
    const v4, 0x61766331

    if-eq v1, v4, :cond_6

    const v4, 0x61766333

    if-eq v1, v4, :cond_6

    const v4, 0x656e6376

    if-eq v1, v4, :cond_6

    const v4, 0x6d703476

    if-eq v1, v4, :cond_6

    const v4, 0x68766331

    if-eq v1, v4, :cond_6

    const v4, 0x68657631

    if-eq v1, v4, :cond_6

    const v4, 0x73323633

    if-eq v1, v4, :cond_6

    const v4, 0x76703038

    if-eq v1, v4, :cond_6

    const v4, 0x76703039

    if-eq v1, v4, :cond_6

    const v4, 0x61763031

    if-eq v1, v4, :cond_6

    const v4, 0x64766176

    if-eq v1, v4, :cond_6

    const v4, 0x64766131

    if-eq v1, v4, :cond_6

    const v4, 0x64766865

    if-eq v1, v4, :cond_6

    const v4, 0x64766831

    if-ne v1, v4, :cond_1

    goto/16 :goto_4

    .line 774
    :cond_1
    const v4, 0x6d703461

    if-eq v1, v4, :cond_5

    const v4, 0x656e6361

    if-eq v1, v4, :cond_5

    const v4, 0x61632d33

    if-eq v1, v4, :cond_5

    const v4, 0x65632d33

    if-eq v1, v4, :cond_5

    const v4, 0x61632d34

    if-eq v1, v4, :cond_5

    const v4, 0x64747363

    if-eq v1, v4, :cond_5

    const v4, 0x64747365

    if-eq v1, v4, :cond_5

    const v4, 0x64747368

    if-eq v1, v4, :cond_5

    const v4, 0x6474736c

    if-eq v1, v4, :cond_5

    const v4, 0x73616d72

    if-eq v1, v4, :cond_5

    const v4, 0x73617762

    if-eq v1, v4, :cond_5

    const v4, 0x6c70636d

    if-eq v1, v4, :cond_5

    const v4, 0x736f7774

    if-eq v1, v4, :cond_5

    const v4, 0x74776f73

    if-eq v1, v4, :cond_5

    const v4, 0x2e6d7033

    if-eq v1, v4, :cond_5

    const v4, 0x616c6163

    if-eq v1, v4, :cond_5

    const v4, 0x616c6177

    if-eq v1, v4, :cond_5

    const v4, 0x756c6177

    if-eq v1, v4, :cond_5

    const v4, 0x4f707573

    if-eq v1, v4, :cond_5

    const v4, 0x664c6143

    if-ne v1, v4, :cond_2

    goto :goto_3

    .line 796
    :cond_2
    const v4, 0x54544d4c

    if-eq v1, v4, :cond_4

    const v4, 0x74783367

    if-eq v1, v4, :cond_4

    const v4, 0x77767474

    if-eq v1, v4, :cond_4

    const v4, 0x73747070

    if-eq v1, v4, :cond_4

    const v4, 0x63363038

    if-ne v1, v4, :cond_3

    goto :goto_2

    .line 801
    :cond_3
    const v4, 0x63616d6d

    if-ne v1, v4, :cond_7

    .line 802
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "application/x-camera-motion"

    const/4 v7, -0x1

    const/4 v9, 0x0

    invoke-static {v4, v5, v9, v7, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v4

    iput-object v4, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    goto :goto_5

    .line 799
    :cond_4
    :goto_2
    move-object v0, p0

    move v4, p1

    move-object v5, p3

    invoke-static/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseTextSampleEntry(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;)V

    goto :goto_5

    .line 794
    :cond_5
    :goto_3
    move-object v0, p0

    move v4, p1

    move-object v5, p3

    move-object v7, p4

    move v9, v8

    move-object v8, v6

    move/from16 v6, p5

    .end local v6    # "out":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;
    .local v8, "out":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;
    .local v9, "i":I
    invoke-static/range {v0 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseAudioSampleEntry(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIIILjava/lang/String;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;I)V

    move-object v6, v8

    move v8, v9

    .end local v9    # "i":I
    .restart local v6    # "out":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;
    .local v8, "i":I
    goto :goto_5

    .line 772
    :cond_6
    :goto_4
    move-object v0, p0

    move v4, p1

    move v5, p2

    move-object v7, v6

    move-object v6, p4

    .end local v6    # "out":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;
    .local v7, "out":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;
    invoke-static/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseVideoSampleEntry(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;I)V

    move-object v6, v7

    .line 805
    .end local v7    # "out":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;
    .restart local v6    # "out":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;
    :cond_7
    :goto_5
    add-int v4, v2, v3

    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 753
    .end local v1    # "childAtomType":I
    .end local v2    # "childStartPosition":I
    .end local v3    # "childAtomSize":I
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    .line 807
    .end local v8    # "i":I
    :cond_8
    return-object v6
.end method

.method private static parseTextSampleEntry(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;)V
    .locals 19
    .param p0, "parent"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "atomType"    # I
    .param p2, "position"    # I
    .param p3, "atomSize"    # I
    .param p4, "trackId"    # I
    .param p5, "language"    # Ljava/lang/String;
    .param p6, "out"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 812
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p6

    add-int/lit8 v3, p2, 0x8

    add-int/lit8 v3, v3, 0x8

    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 815
    const/4 v3, 0x0

    .line 816
    .local v3, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    const-wide v4, 0x7fffffffffffffffL

    .line 819
    .local v4, "subsampleOffsetUs":J
    const v6, 0x54544d4c

    if-ne v1, v6, :cond_0

    .line 820
    const-string v6, "application/ttml+xml"

    move-object/from16 v18, v3

    move-wide/from16 v16, v4

    move-object v9, v6

    .local v6, "mimeType":Ljava/lang/String;
    goto :goto_0

    .line 821
    .end local v6    # "mimeType":Ljava/lang/String;
    :cond_0
    const v6, 0x74783367

    if-ne v1, v6, :cond_1

    .line 822
    const-string v6, "application/x-quicktime-tx3g"

    .line 823
    .restart local v6    # "mimeType":Ljava/lang/String;
    add-int/lit8 v7, p3, -0x8

    add-int/lit8 v7, v7, -0x8

    .line 824
    .local v7, "sampleDescriptionLength":I
    new-array v8, v7, [B

    .line 825
    .local v8, "sampleDescriptionData":[B
    const/4 v9, 0x0

    invoke-virtual {v0, v8, v9, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 826
    invoke-static {v8}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 827
    .end local v7    # "sampleDescriptionLength":I
    .end local v8    # "sampleDescriptionData":[B
    move-object/from16 v18, v3

    move-wide/from16 v16, v4

    move-object v9, v6

    goto :goto_0

    .end local v6    # "mimeType":Ljava/lang/String;
    :cond_1
    const v6, 0x77767474

    if-ne v1, v6, :cond_2

    .line 828
    const-string v6, "application/x-mp4-vtt"

    move-object/from16 v18, v3

    move-wide/from16 v16, v4

    move-object v9, v6

    .restart local v6    # "mimeType":Ljava/lang/String;
    goto :goto_0

    .line 829
    .end local v6    # "mimeType":Ljava/lang/String;
    :cond_2
    const v6, 0x73747070

    if-ne v1, v6, :cond_3

    .line 830
    const-string v6, "application/ttml+xml"

    .line 831
    .restart local v6    # "mimeType":Ljava/lang/String;
    const-wide/16 v4, 0x0

    move-object/from16 v18, v3

    move-wide/from16 v16, v4

    move-object v9, v6

    goto :goto_0

    .line 832
    .end local v6    # "mimeType":Ljava/lang/String;
    :cond_3
    const v6, 0x63363038

    if-ne v1, v6, :cond_4

    .line 834
    const-string v6, "application/x-mp4-cea-608"

    .line 835
    .restart local v6    # "mimeType":Ljava/lang/String;
    const/4 v7, 0x1

    iput v7, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->requiredSampleTransformation:I

    move-object/from16 v18, v3

    move-wide/from16 v16, v4

    move-object v9, v6

    .line 841
    .end local v3    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .end local v4    # "subsampleOffsetUs":J
    .end local v6    # "mimeType":Ljava/lang/String;
    .local v9, "mimeType":Ljava/lang/String;
    .local v16, "subsampleOffsetUs":J
    .local v18, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    :goto_0
    nop

    .line 843
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    .line 842
    const/4 v10, 0x0

    const/4 v11, -0x1

    const/4 v12, 0x0

    const/4 v14, -0x1

    const/4 v15, 0x0

    move-object/from16 v13, p5

    invoke-static/range {v8 .. v18}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createTextSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JLjava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v3

    iput-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 853
    return-void

    .line 838
    .end local v9    # "mimeType":Ljava/lang/String;
    .end local v16    # "subsampleOffsetUs":J
    .end local v18    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .restart local v3    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .restart local v4    # "subsampleOffsetUs":J
    :cond_4
    new-instance v6, Ljava/lang/IllegalStateException;

    invoke-direct {v6}, Ljava/lang/IllegalStateException;-><init>()V

    throw v6
.end method

.method private static parseTkhd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;
    .locals 15
    .param p0, "tkhd"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 635
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 636
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 637
    .local v1, "fullAtom":I
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomVersion(I)I

    move-result v2

    .line 639
    .local v2, "version":I
    const/16 v3, 0x10

    if-nez v2, :cond_0

    move v4, v0

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 640
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v4

    .line 642
    .local v4, "trackId":I
    const/4 v5, 0x4

    invoke-virtual {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 643
    const/4 v6, 0x1

    .line 644
    .local v6, "durationUnknown":Z
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v7

    .line 645
    .local v7, "durationPosition":I
    if-nez v2, :cond_1

    move v0, v5

    .line 646
    .local v0, "durationByteCount":I
    :cond_1
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1
    if-ge v8, v0, :cond_3

    .line 647
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    add-int v10, v7, v8

    aget-byte v9, v9, v10

    const/4 v10, -0x1

    if-eq v9, v10, :cond_2

    .line 648
    const/4 v6, 0x0

    .line 649
    goto :goto_2

    .line 646
    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 653
    .end local v8    # "i":I
    :cond_3
    :goto_2
    if-eqz v6, :cond_4

    .line 654
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 655
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .local v8, "duration":J
    goto :goto_4

    .line 657
    .end local v8    # "duration":J
    :cond_4
    if-nez v2, :cond_5

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v8

    goto :goto_3

    :cond_5
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedLongToLong()J

    move-result-wide v8

    .line 658
    .restart local v8    # "duration":J
    :goto_3
    const-wide/16 v10, 0x0

    cmp-long v10, v8, v10

    if-nez v10, :cond_6

    .line 661
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .line 665
    :cond_6
    :goto_4
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 666
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v3

    .line 667
    .local v3, "a00":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v10

    .line 668
    .local v10, "a01":I
    invoke-virtual {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 669
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v5

    .line 670
    .local v5, "a10":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v11

    .line 673
    .local v11, "a11":I
    const/high16 v12, 0x10000

    .line 674
    .local v12, "fixedOne":I
    if-nez v3, :cond_7

    if-ne v10, v12, :cond_7

    neg-int v13, v12

    if-ne v5, v13, :cond_7

    if-nez v11, :cond_7

    .line 675
    const/16 v13, 0x5a

    .local v13, "rotationDegrees":I
    goto :goto_5

    .line 676
    .end local v13    # "rotationDegrees":I
    :cond_7
    if-nez v3, :cond_8

    neg-int v13, v12

    if-ne v10, v13, :cond_8

    if-ne v5, v12, :cond_8

    if-nez v11, :cond_8

    .line 677
    const/16 v13, 0x10e

    .restart local v13    # "rotationDegrees":I
    goto :goto_5

    .line 678
    .end local v13    # "rotationDegrees":I
    :cond_8
    neg-int v13, v12

    if-ne v3, v13, :cond_9

    if-nez v10, :cond_9

    if-nez v5, :cond_9

    neg-int v13, v12

    if-ne v11, v13, :cond_9

    .line 679
    const/16 v13, 0xb4

    .restart local v13    # "rotationDegrees":I
    goto :goto_5

    .line 682
    .end local v13    # "rotationDegrees":I
    :cond_9
    const/4 v13, 0x0

    .line 685
    .restart local v13    # "rotationDegrees":I
    :goto_5
    new-instance v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;

    invoke-direct {v14, v4, v8, v9, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;-><init>(IJI)V

    return-object v14
.end method

.method public static parseTrak(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ZZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    .locals 28
    .param p0, "trak"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .param p1, "mvhd"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .param p2, "duration"    # J
    .param p4, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .param p5, "ignoreEditLists"    # Z
    .param p6, "isQuickTime"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 98
    move-object/from16 v0, p0

    const v1, 0x6d646961

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getContainerAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    move-result-object v1

    .line 99
    .local v1, "mdia":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    const v2, 0x68646c72    # 4.3148E24f

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v2

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseHdlr(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I

    move-result v2

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->getTrackTypeForHdlr(I)I

    move-result v5

    .line 100
    .local v5, "trackType":I
    const/4 v2, -0x1

    const/4 v3, 0x0

    if-ne v5, v2, :cond_0

    .line 101
    return-object v3

    .line 104
    :cond_0
    const v2, 0x746b6864

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v2

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseTkhd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;

    move-result-object v2

    .line 105
    .local v2, "tkhdData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, p2, v6

    if-nez v4, :cond_1

    .line 106
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;)J

    move-result-wide v8

    move-wide v10, v8

    .end local p2    # "duration":J
    .local v8, "duration":J
    goto :goto_0

    .line 105
    .end local v8    # "duration":J
    .restart local p2    # "duration":J
    :cond_1
    move-wide/from16 v10, p2

    .line 108
    .end local p2    # "duration":J
    .local v10, "duration":J
    :goto_0
    move-object/from16 v4, p1

    iget-object v8, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseMvhd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J

    move-result-wide v14

    .line 110
    .local v14, "movieTimescale":J
    cmp-long v6, v10, v6

    if-nez v6, :cond_2

    .line 111
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    move-wide/from16 v18, v10

    move-wide v10, v6

    .local v6, "durationUs":J
    goto :goto_1

    .line 113
    .end local v6    # "durationUs":J
    :cond_2
    const-wide/32 v12, 0xf4240

    invoke-static/range {v10 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v6

    move-wide/from16 v18, v10

    move-wide v10, v6

    .line 115
    .local v10, "durationUs":J
    .local v18, "duration":J
    :goto_1
    const v6, 0x6d696e66

    invoke-virtual {v1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getContainerAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    move-result-object v6

    .line 116
    const v7, 0x7374626c

    invoke-virtual {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getContainerAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    move-result-object v6

    .line 118
    .local v6, "stbl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    const v7, 0x6d646864

    invoke-virtual {v1, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v7

    iget-object v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseMdhd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Landroid/util/Pair;

    move-result-object v7

    .line 119
    .local v7, "mdhdData":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;"
    const v8, 0x73747364

    invoke-virtual {v6, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v8

    iget-object v8, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;)I

    move-result v21

    .line 120
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;)I

    move-result v22

    iget-object v9, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object/from16 v23, v9

    check-cast v23, Ljava/lang/String;

    .line 119
    move-object/from16 v24, p4

    move/from16 v25, p6

    move-object/from16 v20, v8

    invoke-static/range {v20 .. v25}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseStsd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;

    move-result-object v8

    .line 121
    .local v8, "stsdData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;
    const/4 v9, 0x0

    .line 122
    .local v9, "editListDurations":[J
    const/4 v12, 0x0

    .line 123
    .local v12, "editListMediaTimes":[J
    if-nez p5, :cond_3

    .line 124
    const v13, 0x65647473

    invoke-virtual {v0, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getContainerAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    move-result-object v13

    invoke-static {v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseEdts(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;)Landroid/util/Pair;

    move-result-object v13

    .line 125
    .local v13, "edtsData":Landroid/util/Pair;, "Landroid/util/Pair<[J[J>;"
    iget-object v3, v13, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v9, v3

    check-cast v9, [J

    .line 126
    iget-object v3, v13, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v12, v3

    check-cast v12, [J

    move-object/from16 v17, v12

    goto :goto_2

    .line 123
    .end local v13    # "edtsData":Landroid/util/Pair;, "Landroid/util/Pair<[J[J>;"
    :cond_3
    move-object/from16 v17, v12

    .line 128
    .end local v12    # "editListMediaTimes":[J
    .local v17, "editListMediaTimes":[J
    :goto_2
    iget-object v3, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-nez v3, :cond_4

    move-object/from16 v20, v6

    move-object/from16 v21, v7

    move-object/from16 v22, v8

    move-object/from16 v16, v9

    const/4 v3, 0x0

    goto :goto_3

    .line 129
    :cond_4
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$TkhdData;)I

    move-result v4

    iget-object v12, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Long;

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    move-object/from16 v16, v7

    move-wide/from16 v26, v12

    move-object v13, v6

    move-wide/from16 v6, v26

    .end local v6    # "stbl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .end local v7    # "mdhdData":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;"
    .local v13, "stbl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .local v16, "mdhdData":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;"
    iget-object v12, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-object/from16 v20, v13

    .end local v13    # "stbl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .local v20, "stbl":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    iget v13, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->requiredSampleTransformation:I

    move-wide/from16 v21, v14

    .end local v14    # "movieTimescale":J
    .local v21, "movieTimescale":J
    iget-object v14, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->trackEncryptionBoxes:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    iget v15, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->nalUnitLengthFieldLength:I

    move-wide/from16 v26, v21

    move-object/from16 v22, v8

    move-object/from16 v21, v16

    move-object/from16 v16, v9

    move-wide/from16 v8, v26

    .end local v9    # "editListDurations":[J
    .local v8, "movieTimescale":J
    .local v16, "editListDurations":[J
    .local v21, "mdhdData":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;"
    .local v22, "stsdData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;
    invoke-direct/range {v3 .. v17}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;-><init>(IIJJJLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;I[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;I[J[J)V

    move-wide v14, v8

    .line 128
    .end local v8    # "movieTimescale":J
    .restart local v14    # "movieTimescale":J
    :goto_3
    return-object v3
.end method

.method public static parseUdta(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 7
    .param p0, "udtaAtom"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .param p1, "isQuickTime"    # Z

    .line 512
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 515
    return-object v0

    .line 517
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 518
    .local v1, "udtaData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 519
    :goto_0
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v3

    if-lt v3, v2, :cond_2

    .line 520
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v3

    .line 521
    .local v3, "atomPosition":I
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v4

    .line 522
    .local v4, "atomSize":I
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v5

    .line 523
    .local v5, "atomType":I
    const v6, 0x6d657461

    if-ne v5, v6, :cond_1

    .line 524
    invoke-virtual {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 525
    add-int v0, v3, v4

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseUdtaMeta(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v0

    return-object v0

    .line 527
    :cond_1
    add-int v6, v3, v4

    invoke-virtual {v1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 528
    .end local v3    # "atomPosition":I
    .end local v4    # "atomSize":I
    .end local v5    # "atomType":I
    goto :goto_0

    .line 529
    :cond_2
    return-object v0
.end method

.method private static parseUdtaMeta(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 4
    .param p0, "meta"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "limit"    # I

    .line 588
    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 589
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    if-ge v0, p1, :cond_1

    .line 590
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 591
    .local v0, "atomPosition":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 592
    .local v1, "atomSize":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 593
    .local v2, "atomType":I
    const v3, 0x696c7374

    if-ne v2, v3, :cond_0

    .line 594
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 595
    add-int v3, v0, v1

    invoke-static {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseIlst(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v3

    return-object v3

    .line 597
    :cond_0
    add-int v3, v0, v1

    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 598
    .end local v0    # "atomPosition":I
    .end local v1    # "atomSize":I
    .end local v2    # "atomType":I
    goto :goto_0

    .line 599
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private static parseVideoSampleEntry(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;I)V
    .locals 21
    .param p0, "parent"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "atomType"    # I
    .param p2, "position"    # I
    .param p3, "size"    # I
    .param p4, "trackId"    # I
    .param p5, "rotationDegrees"    # I
    .param p6, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .param p7, "out"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;
    .param p8, "entryIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 858
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p6

    move-object/from16 v4, p7

    add-int/lit8 v5, v1, 0x8

    add-int/lit8 v5, v5, 0x8

    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 860
    const/16 v5, 0x10

    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 861
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v11

    .line 862
    .local v11, "width":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v12

    .line 863
    .local v12, "height":I
    const/4 v5, 0x0

    .line 864
    .local v5, "pixelWidthHeightRatioFromPasp":Z
    const/high16 v6, 0x3f800000    # 1.0f

    .line 865
    .local v6, "pixelWidthHeightRatio":F
    const/16 v7, 0x32

    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 867
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v7

    .line 868
    .local v7, "childPosition":I
    const v8, 0x656e6376

    move/from16 v9, p1

    if-ne v9, v8, :cond_2

    .line 869
    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseSampleEntryEncryptionData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)Landroid/util/Pair;

    move-result-object v8

    .line 871
    .local v8, "sampleEntryEncryptionData":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;>;"
    if-eqz v8, :cond_1

    .line 872
    iget-object v10, v8, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 873
    .end local p1    # "atomType":I
    .local v9, "atomType":I
    if-nez v3, :cond_0

    const/4 v10, 0x0

    goto :goto_0

    .line 874
    :cond_0
    iget-object v10, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    iget-object v10, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;->schemeType:Ljava/lang/String;

    invoke-virtual {v3, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->copyWithSchemeType(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    move-result-object v10

    :goto_0
    nop

    .line 875
    .end local p6    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .local v10, "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    iget-object v3, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->trackEncryptionBoxes:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    iget-object v13, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    aput-object v13, v3, p8

    goto :goto_1

    .line 871
    .end local v9    # "atomType":I
    .end local v10    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .restart local p1    # "atomType":I
    .restart local p6    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    :cond_1
    move-object v10, v3

    .line 877
    .end local p1    # "atomType":I
    .end local p6    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .restart local v9    # "atomType":I
    .restart local v10    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    :goto_1
    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    move-object/from16 v20, v10

    move v3, v9

    goto :goto_2

    .line 868
    .end local v8    # "sampleEntryEncryptionData":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;>;"
    .end local v9    # "atomType":I
    .end local v10    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .restart local p1    # "atomType":I
    .restart local p6    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    :cond_2
    move-object/from16 v20, v3

    move v3, v9

    .line 884
    .end local p1    # "atomType":I
    .end local p6    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .local v3, "atomType":I
    .local v20, "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    :goto_2
    const/4 v8, 0x0

    .line 885
    .local v8, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    const/4 v9, 0x0

    .line 886
    .local v9, "mimeType":Ljava/lang/String;
    const/4 v10, 0x0

    .line 887
    .local v10, "codecs":Ljava/lang/String;
    const/4 v13, 0x0

    .line 889
    .local v13, "projectionData":[B
    const/4 v14, -0x1

    move/from16 v16, v6

    move v6, v7

    move-object v7, v9

    move-object/from16 v17, v13

    move/from16 v18, v14

    move-object v14, v8

    move-object v8, v10

    .line 890
    .end local v9    # "mimeType":Ljava/lang/String;
    .end local v10    # "codecs":Ljava/lang/String;
    .end local v13    # "projectionData":[B
    .local v6, "childPosition":I
    .local v7, "mimeType":Ljava/lang/String;
    .local v8, "codecs":Ljava/lang/String;
    .local v14, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .local v16, "pixelWidthHeightRatio":F
    .local v17, "projectionData":[B
    .local v18, "stereoMode":I
    :goto_3
    sub-int v9, v6, v1

    if-ge v9, v2, :cond_19

    .line 891
    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 892
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v9

    .line 893
    .local v9, "childStartPosition":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v10

    .line 894
    .local v10, "childAtomSize":I
    if-nez v10, :cond_3

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v13

    sub-int/2addr v13, v1

    if-ne v13, v2, :cond_3

    .line 896
    goto/16 :goto_e

    .line 898
    :cond_3
    if-lez v10, :cond_4

    const/4 v13, 0x1

    goto :goto_4

    :cond_4
    const/4 v13, 0x0

    :goto_4
    const-string v15, "childAtomSize should be positive"

    invoke-static {v13, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 899
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v13

    .line 900
    .local v13, "childAtomType":I
    const v15, 0x61766343

    if-ne v13, v15, :cond_7

    .line 901
    if-nez v7, :cond_5

    const/4 v15, 0x1

    goto :goto_5

    :cond_5
    const/4 v15, 0x0

    :goto_5
    invoke-static {v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 902
    const-string/jumbo v7, "video/avc"

    .line 903
    add-int/lit8 v15, v9, 0x8

    invoke-virtual {v0, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 904
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;->parse(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;

    move-result-object v15

    .line 905
    .local v15, "avcConfig":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;
    iget-object v14, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;->initializationData:Ljava/util/List;

    .line 906
    iget v1, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;->nalUnitLengthFieldLength:I

    iput v1, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->nalUnitLengthFieldLength:I

    .line 907
    if-nez v5, :cond_6

    .line 908
    iget v1, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;->pixelWidthAspectRatio:F

    move/from16 v16, v1

    .line 910
    .end local v15    # "avcConfig":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/AvcConfig;
    :cond_6
    goto/16 :goto_d

    :cond_7
    const v1, 0x68766343

    if-ne v13, v1, :cond_9

    .line 911
    if-nez v7, :cond_8

    const/4 v1, 0x1

    goto :goto_6

    :cond_8
    const/4 v1, 0x0

    :goto_6
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 912
    const-string/jumbo v1, "video/hevc"

    .line 913
    .end local v7    # "mimeType":Ljava/lang/String;
    .local v1, "mimeType":Ljava/lang/String;
    add-int/lit8 v7, v9, 0x8

    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 914
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/HevcConfig;->parse(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/HevcConfig;

    move-result-object v7

    .line 915
    .local v7, "hevcConfig":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/HevcConfig;
    iget-object v14, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/HevcConfig;->initializationData:Ljava/util/List;

    .line 916
    iget v15, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/HevcConfig;->nalUnitLengthFieldLength:I

    iput v15, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->nalUnitLengthFieldLength:I

    .line 917
    .end local v7    # "hevcConfig":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/HevcConfig;
    move-object v7, v1

    goto/16 :goto_d

    .end local v1    # "mimeType":Ljava/lang/String;
    .local v7, "mimeType":Ljava/lang/String;
    :cond_9
    const v1, 0x64766343

    if-eq v13, v1, :cond_16

    const v1, 0x64767643

    if-ne v13, v1, :cond_a

    goto/16 :goto_c

    .line 923
    :cond_a
    const v1, 0x76706343

    if-ne v13, v1, :cond_d

    .line 924
    if-nez v7, :cond_b

    const/4 v1, 0x1

    goto :goto_7

    :cond_b
    const/4 v1, 0x0

    :goto_7
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 925
    const v1, 0x76703038

    if-ne v3, v1, :cond_c

    const-string/jumbo v1, "video/x-vnd.on2.vp8"

    goto :goto_8

    :cond_c
    const-string/jumbo v1, "video/x-vnd.on2.vp9"

    :goto_8
    move-object v7, v1

    .end local v7    # "mimeType":Ljava/lang/String;
    .restart local v1    # "mimeType":Ljava/lang/String;
    goto/16 :goto_d

    .line 926
    .end local v1    # "mimeType":Ljava/lang/String;
    .restart local v7    # "mimeType":Ljava/lang/String;
    :cond_d
    const v1, 0x61763143

    if-ne v13, v1, :cond_f

    .line 927
    if-nez v7, :cond_e

    const/4 v1, 0x1

    goto :goto_9

    :cond_e
    const/4 v1, 0x0

    :goto_9
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 928
    const-string/jumbo v1, "video/av01"

    move-object v7, v1

    .end local v7    # "mimeType":Ljava/lang/String;
    .restart local v1    # "mimeType":Ljava/lang/String;
    goto/16 :goto_d

    .line 929
    .end local v1    # "mimeType":Ljava/lang/String;
    .restart local v7    # "mimeType":Ljava/lang/String;
    :cond_f
    const v1, 0x64323633

    if-ne v13, v1, :cond_11

    .line 930
    if-nez v7, :cond_10

    const/4 v1, 0x1

    goto :goto_a

    :cond_10
    const/4 v1, 0x0

    :goto_a
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 931
    const-string/jumbo v1, "video/3gpp"

    move-object v7, v1

    .end local v7    # "mimeType":Ljava/lang/String;
    .restart local v1    # "mimeType":Ljava/lang/String;
    goto/16 :goto_d

    .line 932
    .end local v1    # "mimeType":Ljava/lang/String;
    .restart local v7    # "mimeType":Ljava/lang/String;
    :cond_11
    const v1, 0x65736473

    if-ne v13, v1, :cond_13

    .line 933
    if-nez v7, :cond_12

    const/4 v1, 0x1

    goto :goto_b

    :cond_12
    const/4 v1, 0x0

    :goto_b
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 934
    nop

    .line 935
    invoke-static {v0, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseEsdsFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Landroid/util/Pair;

    move-result-object v1

    .line 936
    .local v1, "mimeTypeAndInitializationData":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;[B>;"
    iget-object v15, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v7, v15

    check-cast v7, Ljava/lang/String;

    .line 937
    iget-object v15, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v15, [B

    invoke-static {v15}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 938
    .end local v14    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .local v1, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    move-object v14, v1

    goto :goto_d

    .end local v1    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .restart local v14    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    :cond_13
    const v1, 0x70617370

    if-ne v13, v1, :cond_14

    .line 939
    invoke-static {v0, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parsePaspFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)F

    move-result v1

    .line 940
    .end local v16    # "pixelWidthHeightRatio":F
    .local v1, "pixelWidthHeightRatio":F
    const/4 v5, 0x1

    move/from16 v16, v1

    goto :goto_d

    .line 941
    .end local v1    # "pixelWidthHeightRatio":F
    .restart local v16    # "pixelWidthHeightRatio":F
    :cond_14
    const v1, 0x73763364

    if-ne v13, v1, :cond_15

    .line 942
    invoke-static {v0, v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseProjFromParent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)[B

    move-result-object v1

    move-object/from16 v17, v1

    .end local v17    # "projectionData":[B
    .local v1, "projectionData":[B
    goto :goto_d

    .line 943
    .end local v1    # "projectionData":[B
    .restart local v17    # "projectionData":[B
    :cond_15
    const v1, 0x73743364

    if-ne v13, v1, :cond_18

    .line 944
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    .line 945
    .local v1, "version":I
    const/4 v15, 0x3

    invoke-virtual {v0, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 946
    if-nez v1, :cond_18

    .line 947
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v15

    .line 948
    .local v15, "layout":I
    packed-switch v15, :pswitch_data_0

    goto :goto_d

    .line 959
    :pswitch_0
    const/16 v18, 0x3

    .line 960
    goto :goto_d

    .line 956
    :pswitch_1
    const/16 v18, 0x2

    .line 957
    goto :goto_d

    .line 953
    :pswitch_2
    const/16 v18, 0x1

    .line 954
    goto :goto_d

    .line 950
    :pswitch_3
    const/16 v18, 0x0

    .line 951
    goto :goto_d

    .line 918
    .end local v1    # "version":I
    .end local v15    # "layout":I
    :cond_16
    :goto_c
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/DolbyVisionConfig;->parse(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/DolbyVisionConfig;

    move-result-object v1

    .line 919
    .local v1, "dolbyVisionConfig":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/DolbyVisionConfig;
    if-eqz v1, :cond_17

    .line 920
    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/DolbyVisionConfig;->codecs:Ljava/lang/String;

    .line 921
    const-string/jumbo v7, "video/dolby-vision"

    .line 923
    .end local v1    # "dolbyVisionConfig":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/DolbyVisionConfig;
    :cond_17
    nop

    .line 966
    :cond_18
    :goto_d
    add-int/2addr v6, v10

    .line 967
    .end local v9    # "childStartPosition":I
    .end local v10    # "childAtomSize":I
    .end local v13    # "childAtomType":I
    move/from16 v1, p2

    goto/16 :goto_3

    .line 970
    :cond_19
    :goto_e
    if-nez v7, :cond_1a

    .line 971
    return-void

    .line 974
    :cond_1a
    nop

    .line 976
    move v1, v6

    .end local v6    # "childPosition":I
    .local v1, "childPosition":I
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    .line 975
    const/4 v9, -0x1

    const/4 v10, -0x1

    const/high16 v13, -0x40800000    # -1.0f

    const/16 v19, 0x0

    move/from16 v15, p5

    invoke-static/range {v6 .. v20}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createVideoSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFLjava/util/List;IF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v6

    iput-object v6, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers$StsdData;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 991
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
