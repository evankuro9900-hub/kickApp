.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
.super Ljava/lang/Object;
.source "Format.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;"
        }
    .end annotation
.end field

.field public static final NO_VALUE:I = -0x1

.field public static final OFFSET_SAMPLE_RELATIVE:J = 0x7fffffffffffffffL


# instance fields
.field public final accessibilityChannel:I

.field public final bitrate:I

.field public final channelCount:I

.field public final codecs:Ljava/lang/String;

.field public final colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

.field public final containerMimeType:Ljava/lang/String;

.field public final drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

.field public final encoderDelay:I

.field public final encoderPadding:I

.field public final exoMediaCryptoType:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ">;"
        }
    .end annotation
.end field

.field public final frameRate:F

.field private hashCode:I

.field public final height:I

.field public final id:Ljava/lang/String;

.field public final initializationData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation
.end field

.field public final label:Ljava/lang/String;

.field public final language:Ljava/lang/String;

.field public final maxInputSize:I

.field public final metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

.field public final pcmEncoding:I

.field public final pixelWidthHeightRatio:F

.field public final projectionData:[B

.field public final roleFlags:I

.field public final rotationDegrees:I

.field public final sampleMimeType:Ljava/lang/String;

.field public final sampleRate:I

.field public final selectionFlags:I

.field public final stereoMode:I

.field public final subsampleOffsetUs:J

.field public final width:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1737
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format$1;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format$1;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>(Landroid/os/Parcel;)V
    .locals 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 987
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 988
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    .line 989
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    .line 990
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    .line 991
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    .line 992
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    .line 993
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    .line 994
    const-class v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 996
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    .line 998
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 999
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    .line 1000
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1001
    .local v0, "initializationDataSize":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    .line 1002
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 1003
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1002
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1005
    .end local v1    # "i":I
    :cond_0
    const-class v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 1006
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    .line 1008
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    .line 1009
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    .line 1010
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    .line 1011
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    .line 1012
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    .line 1013
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->readBoolean(Landroid/os/Parcel;)Z

    move-result v1

    .line 1014
    .local v1, "hasProjectionData":Z
    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    goto :goto_1

    :cond_1
    move-object v3, v2

    :goto_1
    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    .line 1015
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    .line 1016
    const-class v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    .line 1018
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    .line 1019
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    .line 1020
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    .line 1021
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    .line 1022
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    .line 1024
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    .line 1025
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    .line 1027
    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    .line 1028
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V
    .locals 17
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "label"    # Ljava/lang/String;
    .param p3, "selectionFlags"    # I
    .param p4, "roleFlags"    # I
    .param p5, "bitrate"    # I
    .param p6, "codecs"    # Ljava/lang/String;
    .param p7, "metadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .param p8, "containerMimeType"    # Ljava/lang/String;
    .param p9, "sampleMimeType"    # Ljava/lang/String;
    .param p10, "maxInputSize"    # I
    .param p12, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .param p13, "subsampleOffsetUs"    # J
    .param p15, "width"    # I
    .param p16, "height"    # I
    .param p17, "frameRate"    # F
    .param p18, "rotationDegrees"    # I
    .param p19, "pixelWidthHeightRatio"    # F
    .param p20, "projectionData"    # [B
    .param p21, "stereoMode"    # I
    .param p22, "colorInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;
    .param p23, "channelCount"    # I
    .param p24, "sampleRate"    # I
    .param p25, "pcmEncoding"    # I
    .param p26, "encoderDelay"    # I
    .param p27, "encoderPadding"    # I
    .param p28, "language"    # Ljava/lang/String;
    .param p29, "accessibilityChannel"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "III",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "[B>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            "JIIFIF[BI",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;",
            "IIIII",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ">;)V"
        }
    .end annotation

    .line 946
    .local p11, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .local p30, "exoMediaCryptoType":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;>;"
    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 947
    move-object/from16 v1, p1

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    .line 948
    move-object/from16 v2, p2

    iput-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    .line 949
    move/from16 v3, p3

    iput v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    .line 950
    move/from16 v4, p4

    iput v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    .line 951
    move/from16 v5, p5

    iput v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    .line 952
    move-object/from16 v6, p6

    iput-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    .line 953
    move-object/from16 v7, p7

    iput-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 955
    move-object/from16 v8, p8

    iput-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    .line 957
    move-object/from16 v9, p9

    iput-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 958
    move/from16 v10, p10

    iput v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    .line 959
    nop

    .line 960
    if-nez p11, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v11

    goto :goto_0

    :cond_0
    move-object/from16 v11, p11

    :goto_0
    iput-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    .line 961
    move-object/from16 v11, p12

    iput-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 962
    move-wide/from16 v12, p13

    iput-wide v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    .line 964
    move/from16 v14, p15

    iput v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    .line 965
    move/from16 v15, p16

    iput v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    .line 966
    move/from16 v1, p17

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    .line 967
    const/16 v16, 0x0

    const/4 v1, -0x1

    move/from16 v2, p18

    if-ne v2, v1, :cond_1

    move/from16 v1, v16

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    .line 968
    nop

    .line 969
    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v1, p19, v1

    if-nez v1, :cond_2

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_2
    move/from16 v1, p19

    :goto_2
    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    .line 970
    move-object/from16 v1, p20

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    .line 971
    move/from16 v1, p21

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    .line 972
    move-object/from16 v1, p22

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    .line 974
    move/from16 v1, p23

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    .line 975
    move/from16 v1, p24

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    .line 976
    move/from16 v1, p25

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    .line 977
    move/from16 v1, p26

    const/4 v2, -0x1

    if-ne v1, v2, :cond_3

    move/from16 v2, v16

    goto :goto_3

    :cond_3
    move v2, v1

    :goto_3
    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    .line 978
    move/from16 v2, p27

    const/4 v1, -0x1

    if-ne v2, v1, :cond_4

    move/from16 v1, v16

    goto :goto_4

    :cond_4
    move v1, v2

    :goto_4
    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    .line 980
    invoke-static/range {p28 .. p28}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->normalizeLanguageCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    .line 981
    move/from16 v1, p29

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    .line 983
    move-object/from16 v1, p30

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    .line 984
    return-void
.end method

.method public static createAudioContainerFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIILjava/util/List;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 13
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "containerMimeType"    # Ljava/lang/String;
    .param p2, "sampleMimeType"    # Ljava/lang/String;
    .param p3, "codecs"    # Ljava/lang/String;
    .param p4, "bitrate"    # I
    .param p5, "channelCount"    # I
    .param p6, "sampleRate"    # I
    .param p8, "selectionFlags"    # I
    .param p9, "language"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "III",
            "Ljava/util/List<",
            "[B>;I",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 377
    .local p7, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    const/4 v5, 0x0

    const/4 v11, 0x0

    const/4 v1, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v4, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    move/from16 v10, p8

    move-object/from16 v12, p9

    invoke-static/range {v0 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createAudioContainerFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;IIILjava/util/List;IILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v1

    return-object v1
.end method

.method public static createAudioContainerFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;IIILjava/util/List;IILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 31
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "containerMimeType"    # Ljava/lang/String;
    .param p3, "sampleMimeType"    # Ljava/lang/String;
    .param p4, "codecs"    # Ljava/lang/String;
    .param p5, "metadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .param p6, "bitrate"    # I
    .param p7, "channelCount"    # I
    .param p8, "sampleRate"    # I
    .param p10, "selectionFlags"    # I
    .param p11, "roleFlags"    # I
    .param p12, "language"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;",
            "III",
            "Ljava/util/List<",
            "[B>;II",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;"
        }
    .end annotation

    .line 407
    .local p9, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    const/16 v29, -0x1

    const/16 v30, 0x0

    const/4 v10, -0x1

    const/4 v12, 0x0

    const-wide v13, 0x7fffffffffffffffL

    const/4 v15, -0x1

    const/16 v16, -0x1

    const/high16 v17, -0x40800000    # -1.0f

    const/16 v18, -0x1

    const/high16 v19, -0x40800000    # -1.0f

    const/16 v20, 0x0

    const/16 v21, -0x1

    const/16 v22, 0x0

    const/16 v25, -0x1

    const/16 v26, -0x1

    const/16 v27, -0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move/from16 v5, p6

    move/from16 v23, p7

    move/from16 v24, p8

    move-object/from16 v11, p9

    move/from16 v3, p10

    move/from16 v4, p11

    move-object/from16 v28, p12

    invoke-direct/range {v0 .. v30}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    return-object v0
.end method

.method public static createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 31
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "sampleMimeType"    # Ljava/lang/String;
    .param p2, "codecs"    # Ljava/lang/String;
    .param p3, "bitrate"    # I
    .param p4, "maxInputSize"    # I
    .param p5, "channelCount"    # I
    .param p6, "sampleRate"    # I
    .param p7, "pcmEncoding"    # I
    .param p8, "encoderDelay"    # I
    .param p9, "encoderPadding"    # I
    .param p11, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .param p12, "selectionFlags"    # I
    .param p13, "language"    # Ljava/lang/String;
    .param p14, "metadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIIIIII",
            "Ljava/util/List<",
            "[B>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            "I",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;"
        }
    .end annotation

    .line 513
    .local p10, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    const/16 v29, -0x1

    const/16 v30, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v8, 0x0

    const-wide v13, 0x7fffffffffffffffL

    const/4 v15, -0x1

    const/16 v16, -0x1

    const/high16 v17, -0x40800000    # -1.0f

    const/16 v18, -0x1

    const/high16 v19, -0x40800000    # -1.0f

    const/16 v20, 0x0

    const/16 v21, -0x1

    const/16 v22, 0x0

    move-object/from16 v1, p0

    move-object/from16 v9, p1

    move-object/from16 v6, p2

    move/from16 v5, p3

    move/from16 v10, p4

    move/from16 v23, p5

    move/from16 v24, p6

    move/from16 v25, p7

    move/from16 v26, p8

    move/from16 v27, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move/from16 v3, p12

    move-object/from16 v28, p13

    move-object/from16 v7, p14

    invoke-direct/range {v0 .. v30}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    return-object v0
.end method

.method public static createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 15
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "sampleMimeType"    # Ljava/lang/String;
    .param p2, "codecs"    # Ljava/lang/String;
    .param p3, "bitrate"    # I
    .param p4, "maxInputSize"    # I
    .param p5, "channelCount"    # I
    .param p6, "sampleRate"    # I
    .param p7, "pcmEncoding"    # I
    .param p9, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .param p10, "selectionFlags"    # I
    .param p11, "language"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIIII",
            "Ljava/util/List<",
            "[B>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            "I",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;"
        }
    .end annotation

    .line 479
    .local p8, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    const/4 v9, -0x1

    const/4 v14, 0x0

    const/4 v8, -0x1

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    move/from16 v12, p10

    move-object/from16 v13, p11

    invoke-static/range {v0 .. v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v8

    return-object v8
.end method

.method public static createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 12
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "sampleMimeType"    # Ljava/lang/String;
    .param p2, "codecs"    # Ljava/lang/String;
    .param p3, "bitrate"    # I
    .param p4, "maxInputSize"    # I
    .param p5, "channelCount"    # I
    .param p6, "sampleRate"    # I
    .param p8, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .param p9, "selectionFlags"    # I
    .param p10, "language"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIII",
            "Ljava/util/List<",
            "[B>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            "I",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;"
        }
    .end annotation

    .line 451
    .local p7, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    const/4 v7, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    move-object/from16 v11, p10

    invoke-static/range {v0 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v7

    return-object v7
.end method

.method public static createContainerFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 9
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "containerMimeType"    # Ljava/lang/String;
    .param p2, "sampleMimeType"    # Ljava/lang/String;
    .param p3, "codecs"    # Ljava/lang/String;
    .param p4, "bitrate"    # I
    .param p5, "selectionFlags"    # I
    .param p6, "language"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 785
    const/4 v1, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    move-object v8, p6

    .end local p0    # "id":Ljava/lang/String;
    .end local p1    # "containerMimeType":Ljava/lang/String;
    .end local p2    # "sampleMimeType":Ljava/lang/String;
    .end local p3    # "codecs":Ljava/lang/String;
    .end local p4    # "bitrate":I
    .end local p5    # "selectionFlags":I
    .end local p6    # "language":Ljava/lang/String;
    .local v0, "id":Ljava/lang/String;
    .local v2, "containerMimeType":Ljava/lang/String;
    .local v3, "sampleMimeType":Ljava/lang/String;
    .local v4, "codecs":Ljava/lang/String;
    .local v5, "bitrate":I
    .local v6, "selectionFlags":I
    .local v8, "language":Ljava/lang/String;
    invoke-static/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createContainerFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object p0

    return-object p0
.end method

.method public static createContainerFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 31
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "containerMimeType"    # Ljava/lang/String;
    .param p3, "sampleMimeType"    # Ljava/lang/String;
    .param p4, "codecs"    # Ljava/lang/String;
    .param p5, "bitrate"    # I
    .param p6, "selectionFlags"    # I
    .param p7, "roleFlags"    # I
    .param p8, "language"    # Ljava/lang/String;

    .line 807
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    const/16 v29, -0x1

    const/16 v30, 0x0

    const/4 v7, 0x0

    const/4 v10, -0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide v13, 0x7fffffffffffffffL

    const/4 v15, -0x1

    const/16 v16, -0x1

    const/high16 v17, -0x40800000    # -1.0f

    const/16 v18, -0x1

    const/high16 v19, -0x40800000    # -1.0f

    const/16 v20, 0x0

    const/16 v21, -0x1

    const/16 v22, 0x0

    const/16 v23, -0x1

    const/16 v24, -0x1

    const/16 v25, -0x1

    const/16 v26, -0x1

    const/16 v27, -0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v6, p4

    move/from16 v5, p5

    move/from16 v3, p6

    move/from16 v4, p7

    move-object/from16 v28, p8

    invoke-direct/range {v0 .. v30}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    return-object v0
.end method

.method public static createImageSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 31
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "sampleMimeType"    # Ljava/lang/String;
    .param p2, "codecs"    # Ljava/lang/String;
    .param p3, "bitrate"    # I
    .param p4, "selectionFlags"    # I
    .param p6, "language"    # Ljava/lang/String;
    .param p7, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II",
            "Ljava/util/List<",
            "[B>;",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;"
        }
    .end annotation

    .line 738
    .local p5, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    const/16 v29, -0x1

    const/16 v30, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, -0x1

    const-wide v13, 0x7fffffffffffffffL

    const/4 v15, -0x1

    const/16 v16, -0x1

    const/high16 v17, -0x40800000    # -1.0f

    const/16 v18, -0x1

    const/high16 v19, -0x40800000    # -1.0f

    const/16 v20, 0x0

    const/16 v21, -0x1

    const/16 v22, 0x0

    const/16 v23, -0x1

    const/16 v24, -0x1

    const/16 v25, -0x1

    const/16 v26, -0x1

    const/16 v27, -0x1

    move-object/from16 v1, p0

    move-object/from16 v9, p1

    move-object/from16 v6, p2

    move/from16 v5, p3

    move/from16 v3, p4

    move-object/from16 v11, p5

    move-object/from16 v28, p6

    move-object/from16 v12, p7

    invoke-direct/range {v0 .. v30}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    return-object v0
.end method

.method public static createSampleFormat(Ljava/lang/String;Ljava/lang/String;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 31
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "sampleMimeType"    # Ljava/lang/String;
    .param p2, "subsampleOffsetUs"    # J

    .line 841
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    const/16 v29, -0x1

    const/16 v30, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, -0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v15, -0x1

    const/16 v16, -0x1

    const/high16 v17, -0x40800000    # -1.0f

    const/16 v18, -0x1

    const/high16 v19, -0x40800000    # -1.0f

    const/16 v20, 0x0

    const/16 v21, -0x1

    const/16 v22, 0x0

    const/16 v23, -0x1

    const/16 v24, -0x1

    const/16 v25, -0x1

    const/16 v26, -0x1

    const/16 v27, -0x1

    const/16 v28, 0x0

    move-object/from16 v1, p0

    move-object/from16 v9, p1

    move-wide/from16 v13, p2

    invoke-direct/range {v0 .. v30}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    return-object v0
.end method

.method public static createSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 31
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "sampleMimeType"    # Ljava/lang/String;
    .param p2, "codecs"    # Ljava/lang/String;
    .param p3, "bitrate"    # I
    .param p4, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 879
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    const/16 v29, -0x1

    const/16 v30, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, -0x1

    const/4 v11, 0x0

    const-wide v13, 0x7fffffffffffffffL

    const/4 v15, -0x1

    const/16 v16, -0x1

    const/high16 v17, -0x40800000    # -1.0f

    const/16 v18, -0x1

    const/high16 v19, -0x40800000    # -1.0f

    const/16 v20, 0x0

    const/16 v21, -0x1

    const/16 v22, 0x0

    const/16 v23, -0x1

    const/16 v24, -0x1

    const/16 v25, -0x1

    const/16 v26, -0x1

    const/16 v27, -0x1

    const/16 v28, 0x0

    move-object/from16 v1, p0

    move-object/from16 v9, p1

    move-object/from16 v6, p2

    move/from16 v5, p3

    move-object/from16 v12, p4

    invoke-direct/range {v0 .. v30}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    return-object v0
.end method

.method public static createTextContainerFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 10
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "containerMimeType"    # Ljava/lang/String;
    .param p3, "sampleMimeType"    # Ljava/lang/String;
    .param p4, "codecs"    # Ljava/lang/String;
    .param p5, "bitrate"    # I
    .param p6, "selectionFlags"    # I
    .param p7, "roleFlags"    # I
    .param p8, "language"    # Ljava/lang/String;

    .line 557
    const/4 v9, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    invoke-static/range {v0 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createTextContainerFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v9

    return-object v9
.end method

.method public static createTextContainerFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 31
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "containerMimeType"    # Ljava/lang/String;
    .param p3, "sampleMimeType"    # Ljava/lang/String;
    .param p4, "codecs"    # Ljava/lang/String;
    .param p5, "bitrate"    # I
    .param p6, "selectionFlags"    # I
    .param p7, "roleFlags"    # I
    .param p8, "language"    # Ljava/lang/String;
    .param p9, "accessibilityChannel"    # I

    .line 581
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    const/16 v27, -0x1

    const/16 v30, 0x0

    const/4 v7, 0x0

    const/4 v10, -0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide v13, 0x7fffffffffffffffL

    const/4 v15, -0x1

    const/16 v16, -0x1

    const/high16 v17, -0x40800000    # -1.0f

    const/16 v18, -0x1

    const/high16 v19, -0x40800000    # -1.0f

    const/16 v20, 0x0

    const/16 v21, -0x1

    const/16 v22, 0x0

    const/16 v23, -0x1

    const/16 v24, -0x1

    const/16 v25, -0x1

    const/16 v26, -0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v6, p4

    move/from16 v5, p5

    move/from16 v3, p6

    move/from16 v4, p7

    move-object/from16 v28, p8

    move/from16 v29, p9

    invoke-direct/range {v0 .. v30}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    return-object v0
.end method

.method public static createTextSampleFormat(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 1
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "sampleMimeType"    # Ljava/lang/String;
    .param p2, "selectionFlags"    # I
    .param p3, "language"    # Ljava/lang/String;

    .line 618
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createTextSampleFormat(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    return-object v0
.end method

.method public static createTextSampleFormat(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 11
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "sampleMimeType"    # Ljava/lang/String;
    .param p2, "selectionFlags"    # I
    .param p3, "language"    # Ljava/lang/String;
    .param p4, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 627
    nop

    .line 637
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v10

    .line 627
    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v6, -0x1

    const-wide v8, 0x7fffffffffffffffL

    move-object v0, p0

    move-object v1, p1

    move v4, p2

    move-object v5, p3

    move-object v7, p4

    .end local p0    # "id":Ljava/lang/String;
    .end local p1    # "sampleMimeType":Ljava/lang/String;
    .end local p2    # "selectionFlags":I
    .end local p3    # "language":Ljava/lang/String;
    .end local p4    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .local v0, "id":Ljava/lang/String;
    .local v1, "sampleMimeType":Ljava/lang/String;
    .local v4, "selectionFlags":I
    .local v5, "language":Ljava/lang/String;
    .local v7, "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    invoke-static/range {v0 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createTextSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JLjava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object p0

    return-object p0
.end method

.method public static createTextSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 11
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "sampleMimeType"    # Ljava/lang/String;
    .param p2, "codecs"    # Ljava/lang/String;
    .param p3, "bitrate"    # I
    .param p4, "selectionFlags"    # I
    .param p5, "language"    # Ljava/lang/String;
    .param p6, "accessibilityChannel"    # I
    .param p7, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 649
    nop

    .line 659
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v10

    .line 649
    const-wide v8, 0x7fffffffffffffffL

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    invoke-static/range {v0 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createTextSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JLjava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v8

    return-object v8
.end method

.method public static createTextSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JLjava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 31
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "sampleMimeType"    # Ljava/lang/String;
    .param p2, "codecs"    # Ljava/lang/String;
    .param p3, "bitrate"    # I
    .param p4, "selectionFlags"    # I
    .param p5, "language"    # Ljava/lang/String;
    .param p6, "accessibilityChannel"    # I
    .param p7, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .param p8, "subsampleOffsetUs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II",
            "Ljava/lang/String;",
            "I",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            "J",
            "Ljava/util/List<",
            "[B>;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;"
        }
    .end annotation

    .line 695
    .local p10, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    const/16 v27, -0x1

    const/16 v30, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, -0x1

    const/4 v15, -0x1

    const/16 v16, -0x1

    const/high16 v17, -0x40800000    # -1.0f

    const/16 v18, -0x1

    const/high16 v19, -0x40800000    # -1.0f

    const/16 v20, 0x0

    const/16 v21, -0x1

    const/16 v22, 0x0

    const/16 v23, -0x1

    const/16 v24, -0x1

    const/16 v25, -0x1

    const/16 v26, -0x1

    move-object/from16 v1, p0

    move-object/from16 v9, p1

    move-object/from16 v6, p2

    move/from16 v5, p3

    move/from16 v3, p4

    move-object/from16 v28, p5

    move/from16 v29, p6

    move-object/from16 v12, p7

    move-wide/from16 v13, p8

    move-object/from16 v11, p10

    invoke-direct/range {v0 .. v30}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    return-object v0
.end method

.method public static createTextSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 11
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "sampleMimeType"    # Ljava/lang/String;
    .param p2, "codecs"    # Ljava/lang/String;
    .param p3, "bitrate"    # I
    .param p4, "selectionFlags"    # I
    .param p5, "language"    # Ljava/lang/String;
    .param p6, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .param p7, "subsampleOffsetUs"    # J

    .line 671
    nop

    .line 681
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v10

    .line 671
    const/4 v6, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object/from16 v5, p5

    move-object/from16 v7, p6

    move-wide/from16 v8, p7

    invoke-static/range {v0 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createTextSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JLjava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v6

    return-object v6
.end method

.method public static createVideoContainerFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIFLjava/util/List;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 13
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "containerMimeType"    # Ljava/lang/String;
    .param p2, "sampleMimeType"    # Ljava/lang/String;
    .param p3, "codecs"    # Ljava/lang/String;
    .param p4, "bitrate"    # I
    .param p5, "width"    # I
    .param p6, "height"    # I
    .param p7, "frameRate"    # F
    .param p9, "selectionFlags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIIF",
            "Ljava/util/List<",
            "[B>;I)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 192
    .local p8, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    const/4 v5, 0x0

    const/4 v12, 0x0

    const/4 v1, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v4, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    invoke-static/range {v0 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createVideoContainerFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;IIIFLjava/util/List;II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v1

    return-object v1
.end method

.method public static createVideoContainerFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;IIIFLjava/util/List;II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 31
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "containerMimeType"    # Ljava/lang/String;
    .param p3, "sampleMimeType"    # Ljava/lang/String;
    .param p4, "codecs"    # Ljava/lang/String;
    .param p5, "metadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .param p6, "bitrate"    # I
    .param p7, "width"    # I
    .param p8, "height"    # I
    .param p9, "frameRate"    # F
    .param p11, "selectionFlags"    # I
    .param p12, "roleFlags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;",
            "IIIF",
            "Ljava/util/List<",
            "[B>;II)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;"
        }
    .end annotation

    .line 222
    .local p10, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    const/16 v29, -0x1

    const/16 v30, 0x0

    const/4 v10, -0x1

    const/4 v12, 0x0

    const-wide v13, 0x7fffffffffffffffL

    const/16 v18, -0x1

    const/high16 v19, -0x40800000    # -1.0f

    const/16 v20, 0x0

    const/16 v21, -0x1

    const/16 v22, 0x0

    const/16 v23, -0x1

    const/16 v24, -0x1

    const/16 v25, -0x1

    const/16 v26, -0x1

    const/16 v27, -0x1

    const/16 v28, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move/from16 v5, p6

    move/from16 v15, p7

    move/from16 v16, p8

    move/from16 v17, p9

    move-object/from16 v11, p10

    move/from16 v3, p11

    move/from16 v4, p12

    invoke-direct/range {v0 .. v30}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    return-object v0
.end method

.method public static createVideoSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFLjava/util/List;IFLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 15
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "sampleMimeType"    # Ljava/lang/String;
    .param p2, "codecs"    # Ljava/lang/String;
    .param p3, "bitrate"    # I
    .param p4, "maxInputSize"    # I
    .param p5, "width"    # I
    .param p6, "height"    # I
    .param p7, "frameRate"    # F
    .param p9, "rotationDegrees"    # I
    .param p10, "pixelWidthHeightRatio"    # F
    .param p11, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIIIF",
            "Ljava/util/List<",
            "[B>;IF",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;"
        }
    .end annotation

    .line 293
    .local p8, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    const/4 v12, -0x1

    const/4 v13, 0x0

    const/4 v11, 0x0

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move-object/from16 v14, p11

    invoke-static/range {v0 .. v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createVideoSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFLjava/util/List;IF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v11

    return-object v11
.end method

.method public static createVideoSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFLjava/util/List;IF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 31
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "sampleMimeType"    # Ljava/lang/String;
    .param p2, "codecs"    # Ljava/lang/String;
    .param p3, "bitrate"    # I
    .param p4, "maxInputSize"    # I
    .param p5, "width"    # I
    .param p6, "height"    # I
    .param p7, "frameRate"    # F
    .param p9, "rotationDegrees"    # I
    .param p10, "pixelWidthHeightRatio"    # F
    .param p11, "projectionData"    # [B
    .param p12, "stereoMode"    # I
    .param p13, "colorInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;
    .param p14, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIIIF",
            "Ljava/util/List<",
            "[B>;IF[BI",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;"
        }
    .end annotation

    .line 327
    .local p8, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    const/16 v29, -0x1

    const/16 v30, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide v13, 0x7fffffffffffffffL

    const/16 v23, -0x1

    const/16 v24, -0x1

    const/16 v25, -0x1

    const/16 v26, -0x1

    const/16 v27, -0x1

    const/16 v28, 0x0

    move-object/from16 v1, p0

    move-object/from16 v9, p1

    move-object/from16 v6, p2

    move/from16 v5, p3

    move/from16 v10, p4

    move/from16 v15, p5

    move/from16 v16, p6

    move/from16 v17, p7

    move-object/from16 v11, p8

    move/from16 v18, p9

    move/from16 v19, p10

    move-object/from16 v20, p11

    move/from16 v21, p12

    move-object/from16 v22, p13

    move-object/from16 v12, p14

    invoke-direct/range {v0 .. v30}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    return-object v0
.end method

.method public static createVideoSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFLjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 12
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "sampleMimeType"    # Ljava/lang/String;
    .param p2, "codecs"    # Ljava/lang/String;
    .param p3, "bitrate"    # I
    .param p4, "maxInputSize"    # I
    .param p5, "width"    # I
    .param p6, "height"    # I
    .param p7, "frameRate"    # F
    .param p9, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIIIF",
            "Ljava/util/List<",
            "[B>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;"
        }
    .end annotation

    .line 265
    .local p8, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    const/4 v9, -0x1

    const/high16 v10, -0x40800000    # -1.0f

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v11, p9

    invoke-static/range {v0 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createVideoSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFLjava/util/List;IFLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v9

    return-object v9
.end method

.method public static toLogString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Ljava/lang/String;
    .locals 4
    .param p0, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1654
    if-nez p0, :cond_0

    .line 1655
    const-string v0, "null"

    return-object v0

    .line 1657
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1658
    .local v0, "builder":Ljava/lang/StringBuilder;
    const-string v1, "id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mimeType="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1659
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 1660
    const-string v1, ", bitrate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1662
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 1663
    const-string v1, ", codecs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1665
    :cond_2
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    if-eq v1, v2, :cond_3

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    if-eq v1, v2, :cond_3

    .line 1666
    const-string v1, ", res="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v3, "x"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1668
    :cond_3
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    const/high16 v3, -0x40800000    # -1.0f

    cmpl-float v1, v1, v3

    if-eqz v1, :cond_4

    .line 1669
    const-string v1, ", fps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 1671
    :cond_4
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    if-eq v1, v2, :cond_5

    .line 1672
    const-string v1, ", channels="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1674
    :cond_5
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    if-eq v1, v2, :cond_6

    .line 1675
    const-string v1, ", sample_rate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1677
    :cond_6
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    if-eqz v1, :cond_7

    .line 1678
    const-string v1, ", language="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1680
    :cond_7
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    if-eqz v1, :cond_8

    .line 1681
    const-string v1, ", label="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1683
    :cond_8
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public copyWithAdjustments(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 33
    .param p1, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .param p2, "metadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 1335
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    move-object/from16 v14, p1

    if-ne v14, v1, :cond_0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-object/from16 v9, p2

    if-ne v9, v1, :cond_1

    .line 1336
    return-object v0

    .line 1335
    :cond_0
    move-object/from16 v9, p2

    .line 1338
    :cond_1
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    iget v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    move-object v15, v2

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    move-wide/from16 v16, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    move/from16 v18, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    move/from16 v19, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    move/from16 v20, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    move/from16 v21, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    move-object/from16 v22, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    move/from16 v23, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    move-object/from16 v24, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    move/from16 v25, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    move/from16 v26, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    move/from16 v27, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    move/from16 v28, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    move/from16 v29, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    move-object/from16 v30, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    move/from16 v31, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    move/from16 v32, v18

    move/from16 v18, v2

    move-object v2, v15

    move-wide/from16 v15, v16

    move/from16 v17, v32

    move-object/from16 v32, v1

    invoke-direct/range {v2 .. v32}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    move-object v15, v2

    return-object v15
.end method

.method public copyWithBitrate(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 32
    .param p1, "bitrate"    # I

    .line 1404
    move-object/from16 v0, p0

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    iget v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    move-object/from16 v16, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    move/from16 v17, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    move/from16 v18, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    move/from16 v19, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    move/from16 v20, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    move-object/from16 v21, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    move/from16 v22, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    move-object/from16 v23, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    move/from16 v24, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    move/from16 v25, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    move/from16 v26, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    move/from16 v27, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    move/from16 v28, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    move-object/from16 v29, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    move/from16 v30, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    move-object/from16 v31, v1

    move-object/from16 v1, v16

    move/from16 v16, v6

    move/from16 v6, p1

    invoke-direct/range {v1 .. v31}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public copyWithContainerInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;IIIIILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 33
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "label"    # Ljava/lang/String;
    .param p3, "sampleMimeType"    # Ljava/lang/String;
    .param p4, "codecs"    # Ljava/lang/String;
    .param p5, "metadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .param p6, "bitrate"    # I
    .param p7, "width"    # I
    .param p8, "height"    # I
    .param p9, "channelCount"    # I
    .param p10, "selectionFlags"    # I
    .param p11, "language"    # Ljava/lang/String;

    .line 1142
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    if-eqz v1, :cond_0

    .line 1143
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-object/from16 v2, p5

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->copyWithAppendedEntriesFrom(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v1

    move-object v9, v1

    .end local p5    # "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .local v1, "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    goto :goto_0

    .line 1142
    .end local v1    # "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .restart local p5    # "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    :cond_0
    move-object/from16 v2, p5

    move-object v9, v2

    .line 1146
    .end local p5    # "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .local v9, "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    :goto_0
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    iget v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    iget v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    move/from16 v19, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    move/from16 v26, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    move/from16 v27, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    move/from16 v28, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    move/from16 v29, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    move/from16 v31, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    move/from16 v17, p7

    move/from16 v18, p8

    move/from16 v25, p9

    move-object/from16 v30, p11

    move-object/from16 v32, v1

    move/from16 v20, v5

    move/from16 v21, v7

    move-object/from16 v22, v8

    move/from16 v23, v11

    move-object/from16 v24, v15

    move-object/from16 v11, p3

    move-object/from16 v8, p4

    move/from16 v7, p6

    move/from16 v5, p10

    move-wide v15, v3

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    invoke-direct/range {v2 .. v32}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    return-object v2
.end method

.method public copyWithDrmInitData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 1
    .param p1, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 1325
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->copyWithAdjustments(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    return-object v0
.end method

.method public copyWithExoMediaCryptoType(Ljava/lang/Class;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;"
        }
    .end annotation

    .line 1471
    .local p1, "exoMediaCryptoType":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;>;"
    move-object/from16 v0, p0

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    iget v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    move-object/from16 v16, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    move/from16 v17, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    move/from16 v18, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    move/from16 v19, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    move/from16 v20, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    move/from16 v21, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    move-object/from16 v22, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    move/from16 v23, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    move-object/from16 v24, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    move/from16 v25, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    move/from16 v26, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    move/from16 v27, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    move/from16 v28, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    move/from16 v29, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    move-object/from16 v30, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    move-object/from16 v31, v30

    move/from16 v30, v1

    move-object/from16 v1, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move/from16 v18, v19

    move/from16 v19, v20

    move/from16 v20, v21

    move-object/from16 v21, v22

    move/from16 v22, v23

    move-object/from16 v23, v24

    move/from16 v24, v25

    move/from16 v25, v26

    move/from16 v26, v27

    move/from16 v27, v28

    move/from16 v28, v29

    move-object/from16 v29, v31

    move-object/from16 v31, p1

    invoke-direct/range {v1 .. v31}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public copyWithFrameRate(F)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 32
    .param p1, "frameRate"    # F

    .line 1292
    move-object/from16 v0, p0

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    iget v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    move-object/from16 v16, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    move/from16 v17, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    move/from16 v18, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    move/from16 v19, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    move/from16 v20, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    move-object/from16 v21, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    move/from16 v22, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    move-object/from16 v23, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    move/from16 v24, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    move/from16 v25, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    move/from16 v26, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    move/from16 v27, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    move/from16 v28, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    move-object/from16 v29, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    move/from16 v30, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    move-object/from16 v31, v1

    move-object/from16 v1, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move/from16 v18, p1

    invoke-direct/range {v1 .. v31}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public copyWithGaplessInfo(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 32
    .param p1, "encoderDelay"    # I
    .param p2, "encoderPadding"    # I

    .line 1259
    move-object/from16 v0, p0

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    iget v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    move-object/from16 v16, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    move/from16 v17, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    move/from16 v18, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    move/from16 v19, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    move/from16 v20, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    move/from16 v21, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    move-object/from16 v22, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    move/from16 v23, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    move-object/from16 v24, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    move/from16 v25, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    move/from16 v26, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    move/from16 v27, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    move-object/from16 v29, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    move/from16 v30, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    move/from16 v28, p2

    move-object/from16 v31, v1

    move-object/from16 v1, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move/from16 v18, v19

    move/from16 v19, v20

    move/from16 v20, v21

    move-object/from16 v21, v22

    move/from16 v22, v23

    move-object/from16 v23, v24

    move/from16 v24, v25

    move/from16 v25, v26

    move/from16 v26, v27

    move/from16 v27, p1

    invoke-direct/range {v1 .. v31}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public copyWithLabel(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 32
    .param p1, "label"    # Ljava/lang/String;

    .line 1097
    move-object/from16 v0, p0

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    iget v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    move-object/from16 v16, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    move/from16 v17, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    move/from16 v18, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    move/from16 v19, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    move/from16 v20, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    move-object/from16 v21, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    move/from16 v22, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    move-object/from16 v23, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    move/from16 v24, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    move/from16 v25, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    move/from16 v26, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    move/from16 v27, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    move/from16 v28, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    move-object/from16 v29, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    move/from16 v30, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    move-object/from16 v31, v1

    move-object/from16 v1, v16

    move/from16 v16, v3

    move-object/from16 v3, p1

    invoke-direct/range {v1 .. v31}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public copyWithManifestFormatInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 35
    .param p1, "manifestFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1180
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-ne v0, v1, :cond_0

    .line 1182
    return-object v0

    .line 1185
    :cond_0
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->getTrackType(Ljava/lang/String;)I

    move-result v2

    .line 1188
    .local v2, "trackType":I
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    .line 1191
    .local v4, "id":Ljava/lang/String;
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    if-eqz v3, :cond_1

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    :goto_0
    move-object v5, v3

    .line 1192
    .local v5, "label":Ljava/lang/String;
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    .line 1193
    .local v3, "language":Ljava/lang/String;
    const/4 v6, 0x3

    const/4 v7, 0x1

    if-eq v2, v6, :cond_2

    if-ne v2, v7, :cond_3

    :cond_2
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    if-eqz v6, :cond_3

    .line 1195
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    move-object/from16 v31, v3

    goto :goto_1

    .line 1199
    :cond_3
    move-object/from16 v31, v3

    .end local v3    # "language":Ljava/lang/String;
    .local v31, "language":Ljava/lang/String;
    :goto_1
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    const/4 v6, -0x1

    if-ne v3, v6, :cond_4

    iget v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    goto :goto_2

    :cond_4
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    :goto_2
    move v8, v3

    .line 1200
    .local v8, "bitrate":I
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    .line 1201
    .local v3, "codecs":Ljava/lang/String;
    if-nez v3, :cond_5

    .line 1204
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    invoke-static {v6, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getCodecsOfType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    .line 1205
    .local v6, "codecsOfType":Ljava/lang/String;
    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->splitCodecs(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    array-length v9, v9

    if-ne v9, v7, :cond_5

    .line 1206
    move-object v3, v6

    move-object v9, v3

    goto :goto_3

    .line 1211
    .end local v6    # "codecsOfType":Ljava/lang/String;
    :cond_5
    move-object v9, v3

    .end local v3    # "codecs":Ljava/lang/String;
    .local v9, "codecs":Ljava/lang/String;
    :goto_3
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    if-nez v3, :cond_6

    .line 1212
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-object v10, v3

    goto :goto_4

    .line 1213
    :cond_6
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    invoke-virtual {v3, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->copyWithAppendedEntriesFrom(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v3

    move-object v10, v3

    :goto_4
    nop

    .line 1215
    .local v10, "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    .line 1216
    .local v3, "frameRate":F
    const/high16 v6, -0x40800000    # -1.0f

    cmpl-float v6, v3, v6

    if-nez v6, :cond_7

    const/4 v6, 0x2

    if-ne v2, v6, :cond_7

    .line 1217
    iget v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    move/from16 v20, v3

    goto :goto_5

    .line 1221
    :cond_7
    move/from16 v20, v3

    .end local v3    # "frameRate":F
    .local v20, "frameRate":F
    :goto_5
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    or-int/2addr v6, v3

    .line 1222
    .local v6, "selectionFlags":I
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    iget v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    or-int/2addr v7, v3

    .line 1223
    .local v7, "roleFlags":I
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 1224
    invoke-static {v3, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->createSessionCreationData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    move-result-object v15

    .line 1226
    .local v15, "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    iget v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    move/from16 v34, v2

    .end local v2    # "trackType":I
    .local v34, "trackType":I
    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    move-wide/from16 v16, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    move/from16 v18, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    move/from16 v21, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    move/from16 v22, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    move-object/from16 v23, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    move/from16 v24, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    move-object/from16 v25, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    move/from16 v26, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    move/from16 v27, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    move/from16 v28, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    move/from16 v29, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    move/from16 v30, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    move/from16 v32, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    move-object/from16 v33, v1

    move/from16 v19, v2

    invoke-direct/range {v3 .. v33}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    return-object v3
.end method

.method public copyWithMaxInputSize(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 32
    .param p1, "maxInputSize"    # I

    .line 1031
    move-object/from16 v0, p0

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    iget v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    move-object/from16 v16, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    move/from16 v17, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    move/from16 v18, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    move/from16 v19, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    move/from16 v20, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    move-object/from16 v21, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    move/from16 v22, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    move-object/from16 v23, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    move/from16 v24, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    move/from16 v25, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    move/from16 v26, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    move/from16 v27, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    move/from16 v28, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    move-object/from16 v29, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    move/from16 v30, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    move-object/from16 v31, v1

    move-object/from16 v1, v16

    move/from16 v16, v11

    move/from16 v11, p1

    invoke-direct/range {v1 .. v31}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public copyWithMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 1
    .param p1, "metadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 1329
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    invoke-virtual {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->copyWithAdjustments(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    return-object v0
.end method

.method public copyWithRotationDegrees(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 32
    .param p1, "rotationDegrees"    # I

    .line 1371
    move-object/from16 v0, p0

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    iget v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    move-object/from16 v16, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    move/from16 v17, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    move/from16 v18, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    move/from16 v19, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    move/from16 v20, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    move-object/from16 v21, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    move/from16 v22, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    move-object/from16 v23, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    move/from16 v24, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    move/from16 v25, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    move/from16 v26, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    move/from16 v27, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    move/from16 v28, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    move-object/from16 v29, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    move/from16 v30, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    move-object/from16 v31, v1

    move-object/from16 v1, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move/from16 v18, v19

    move/from16 v19, p1

    invoke-direct/range {v1 .. v31}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public copyWithSubsampleOffsetUs(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 32
    .param p1, "subsampleOffsetUs"    # J

    .line 1064
    move-object/from16 v0, p0

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    iget v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    iget v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    move-object/from16 v16, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    move/from16 v18, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    move/from16 v19, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    move/from16 v20, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    move-object/from16 v21, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    move/from16 v22, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    move-object/from16 v23, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    move/from16 v24, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    move/from16 v25, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    move/from16 v26, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    move/from16 v27, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    move/from16 v28, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    move-object/from16 v29, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    move/from16 v30, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    move-object/from16 v31, v1

    move/from16 v17, v15

    move-object/from16 v1, v16

    move/from16 v16, v14

    move-wide/from16 v14, p1

    invoke-direct/range {v1 .. v31}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public copyWithVideoSize(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 32
    .param p1, "width"    # I
    .param p2, "height"    # I

    .line 1437
    move-object/from16 v0, p0

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    iget v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    move-object/from16 v16, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    move/from16 v18, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    move/from16 v19, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    move/from16 v20, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    move-object/from16 v21, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    move/from16 v22, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    move-object/from16 v23, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    move/from16 v24, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    move/from16 v25, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    move/from16 v26, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    move/from16 v27, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    move/from16 v28, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    move-object/from16 v29, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    move/from16 v30, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    move/from16 v17, p2

    move-object/from16 v31, v1

    move-object/from16 v1, v16

    move/from16 v16, p1

    invoke-direct/range {v1 .. v31}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JIIFIF[BILorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;IIIIILjava/lang/String;ILjava/lang/Class;)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public describeContents()I
    .locals 1

    .line 1690
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7
    .param p1, "obj"    # Ljava/lang/Object;

    .line 1588
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 1589
    return v0

    .line 1591
    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto/16 :goto_1

    .line 1594
    :cond_1
    move-object v2, p1

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1595
    .local v2, "other":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->hashCode:I

    if-eqz v3, :cond_2

    iget v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->hashCode:I

    if-eqz v3, :cond_2

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->hashCode:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->hashCode:I

    if-eq v3, v4, :cond_2

    .line 1596
    return v1

    .line 1599
    :cond_2
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    if-ne v3, v4, :cond_3

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    if-ne v3, v4, :cond_3

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    if-ne v3, v4, :cond_3

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    if-ne v3, v4, :cond_3

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    iget-wide v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_3

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    if-ne v3, v4, :cond_3

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    if-ne v3, v4, :cond_3

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    if-ne v3, v4, :cond_3

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    if-ne v3, v4, :cond_3

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    if-ne v3, v4, :cond_3

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    if-ne v3, v4, :cond_3

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    if-ne v3, v4, :cond_3

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    if-ne v3, v4, :cond_3

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    if-ne v3, v4, :cond_3

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    if-ne v3, v4, :cond_3

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    .line 1614
    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-nez v3, :cond_3

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    .line 1615
    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-nez v3, :cond_3

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    .line 1616
    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    .line 1617
    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    .line 1618
    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    .line 1619
    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    .line 1620
    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 1621
    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    .line 1622
    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    .line 1623
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 1624
    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    .line 1625
    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 1626
    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1627
    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationDataEquals(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_0

    :cond_3
    move v0, v1

    .line 1599
    :goto_0
    return v0

    .line 1592
    .end local v2    # "other":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :cond_4
    :goto_1
    return v1
.end method

.method public getPixelCount()I
    .locals 2

    .line 1508
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    mul-int/2addr v1, v0

    :cond_1
    :goto_0
    return v1
.end method

.method public hashCode()I
    .locals 6

    .line 1543
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->hashCode:I

    if-nez v0, :cond_8

    .line 1545
    const/16 v0, 0x11

    .line 1546
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    .line 1547
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    add-int/2addr v0, v2

    .line 1548
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    add-int/2addr v1, v2

    .line 1549
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    add-int/2addr v0, v2

    .line 1550
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    add-int/2addr v1, v2

    .line 1551
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    if-nez v2, :cond_2

    move v2, v3

    goto :goto_2

    :cond_2
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v0, v2

    .line 1552
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    if-nez v2, :cond_3

    move v2, v3

    goto :goto_3

    :cond_3
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->hashCode()I

    move-result v2

    :goto_3
    add-int/2addr v1, v2

    .line 1554
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    if-nez v2, :cond_4

    move v2, v3

    goto :goto_4

    :cond_4
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_4
    add-int/2addr v0, v2

    .line 1556
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    if-nez v2, :cond_5

    move v2, v3

    goto :goto_5

    :cond_5
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_5
    add-int/2addr v1, v2

    .line 1557
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    add-int/2addr v0, v2

    .line 1560
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    long-to-int v2, v4

    add-int/2addr v1, v2

    .line 1562
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    add-int/2addr v0, v2

    .line 1563
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    add-int/2addr v1, v2

    .line 1564
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    add-int/2addr v0, v2

    .line 1565
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    add-int/2addr v1, v2

    .line 1566
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    add-int/2addr v0, v2

    .line 1568
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    add-int/2addr v1, v2

    .line 1571
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    add-int/2addr v0, v2

    .line 1572
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    add-int/2addr v1, v2

    .line 1573
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    add-int/2addr v0, v2

    .line 1574
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    add-int/2addr v1, v2

    .line 1575
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    add-int/2addr v0, v2

    .line 1577
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    if-nez v2, :cond_6

    move v2, v3

    goto :goto_6

    :cond_6
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_6
    add-int/2addr v1, v2

    .line 1578
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    add-int/2addr v0, v2

    .line 1580
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    if-nez v2, :cond_7

    goto :goto_7

    :cond_7
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->exoMediaCryptoType:Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v3

    :goto_7
    add-int/2addr v1, v3

    .line 1581
    .end local v0    # "result":I
    .restart local v1    # "result":I
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->hashCode:I

    .line 1583
    .end local v1    # "result":I
    :cond_8
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->hashCode:I

    return v0
.end method

.method public initializationDataEquals(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z
    .locals 4
    .param p1, "other"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1639
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    .line 1640
    return v2

    .line 1642
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 1643
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1644
    return v2

    .line 1642
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1647
    .end local v0    # "i":I
    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 1513
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Format("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", ["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "], ["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "])"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 1695
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1696
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1697
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1698
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1699
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1700
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1701
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 1703
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1705
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1706
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->maxInputSize:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1707
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 1708
    .local v0, "initializationDataSize":I
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1709
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_0

    .line 1710
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 1709
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1712
    .end local v2    # "i":I
    :cond_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    invoke-virtual {p1, v2, v1}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 1713
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    invoke-virtual {p1, v2, v3}, Landroid/os/Parcel;->writeLong(J)V

    .line 1715
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1716
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1717
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 1718
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->rotationDegrees:I

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1719
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pixelWidthHeightRatio:F

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 1720
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    if-eqz v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    invoke-static {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 1721
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    if-eqz v1, :cond_2

    .line 1722
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->projectionData:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 1724
    :cond_2
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->stereoMode:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1725
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->colorInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 1727
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1728
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1729
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->pcmEncoding:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1730
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderDelay:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1731
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->encoderPadding:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1733
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1734
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1735
    return-void
.end method
