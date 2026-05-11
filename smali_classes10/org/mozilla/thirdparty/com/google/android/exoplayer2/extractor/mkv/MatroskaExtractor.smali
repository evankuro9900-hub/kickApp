.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;
.super Ljava/lang/Object;
.source "MatroskaExtractor.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$InnerEbmlProcessor;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$TrueHdSampleRechunker;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Flags;
    }
.end annotation


# static fields
.field private static final BLOCK_ADDITIONAL_ID_VP9_ITU_T_35:I = 0x4

.field private static final BLOCK_STATE_DATA:I = 0x2

.field private static final BLOCK_STATE_HEADER:I = 0x1

.field private static final BLOCK_STATE_START:I = 0x0

.field private static final CODEC_ID_AAC:Ljava/lang/String; = "A_AAC"

.field private static final CODEC_ID_AC3:Ljava/lang/String; = "A_AC3"

.field private static final CODEC_ID_ACM:Ljava/lang/String; = "A_MS/ACM"

.field private static final CODEC_ID_ASS:Ljava/lang/String; = "S_TEXT/ASS"

.field private static final CODEC_ID_AV1:Ljava/lang/String; = "V_AV1"

.field private static final CODEC_ID_DTS:Ljava/lang/String; = "A_DTS"

.field private static final CODEC_ID_DTS_EXPRESS:Ljava/lang/String; = "A_DTS/EXPRESS"

.field private static final CODEC_ID_DTS_LOSSLESS:Ljava/lang/String; = "A_DTS/LOSSLESS"

.field private static final CODEC_ID_DVBSUB:Ljava/lang/String; = "S_DVBSUB"

.field private static final CODEC_ID_E_AC3:Ljava/lang/String; = "A_EAC3"

.field private static final CODEC_ID_FLAC:Ljava/lang/String; = "A_FLAC"

.field private static final CODEC_ID_FOURCC:Ljava/lang/String; = "V_MS/VFW/FOURCC"

.field private static final CODEC_ID_H264:Ljava/lang/String; = "V_MPEG4/ISO/AVC"

.field private static final CODEC_ID_H265:Ljava/lang/String; = "V_MPEGH/ISO/HEVC"

.field private static final CODEC_ID_MP2:Ljava/lang/String; = "A_MPEG/L2"

.field private static final CODEC_ID_MP3:Ljava/lang/String; = "A_MPEG/L3"

.field private static final CODEC_ID_MPEG2:Ljava/lang/String; = "V_MPEG2"

.field private static final CODEC_ID_MPEG4_AP:Ljava/lang/String; = "V_MPEG4/ISO/AP"

.field private static final CODEC_ID_MPEG4_ASP:Ljava/lang/String; = "V_MPEG4/ISO/ASP"

.field private static final CODEC_ID_MPEG4_SP:Ljava/lang/String; = "V_MPEG4/ISO/SP"

.field private static final CODEC_ID_OPUS:Ljava/lang/String; = "A_OPUS"

.field private static final CODEC_ID_PCM_INT_LIT:Ljava/lang/String; = "A_PCM/INT/LIT"

.field private static final CODEC_ID_PGS:Ljava/lang/String; = "S_HDMV/PGS"

.field private static final CODEC_ID_SUBRIP:Ljava/lang/String; = "S_TEXT/UTF8"

.field private static final CODEC_ID_THEORA:Ljava/lang/String; = "V_THEORA"

.field private static final CODEC_ID_TRUEHD:Ljava/lang/String; = "A_TRUEHD"

.field private static final CODEC_ID_VOBSUB:Ljava/lang/String; = "S_VOBSUB"

.field private static final CODEC_ID_VORBIS:Ljava/lang/String; = "A_VORBIS"

.field private static final CODEC_ID_VP8:Ljava/lang/String; = "V_VP8"

.field private static final CODEC_ID_VP9:Ljava/lang/String; = "V_VP9"

.field private static final DOC_TYPE_MATROSKA:Ljava/lang/String; = "matroska"

.field private static final DOC_TYPE_WEBM:Ljava/lang/String; = "webm"

.field private static final ENCRYPTION_IV_SIZE:I = 0x8

.field public static final FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

.field public static final FLAG_DISABLE_SEEK_FOR_CUES:I = 0x1

.field private static final FOURCC_COMPRESSION_DIVX:I = 0x58564944

.field private static final FOURCC_COMPRESSION_H263:I = 0x33363248

.field private static final FOURCC_COMPRESSION_VC1:I = 0x31435657

.field private static final ID_AUDIO:I = 0xe1

.field private static final ID_AUDIO_BIT_DEPTH:I = 0x6264

.field private static final ID_BLOCK:I = 0xa1

.field private static final ID_BLOCK_ADDITIONAL:I = 0xa5

.field private static final ID_BLOCK_ADDITIONS:I = 0x75a1

.field private static final ID_BLOCK_ADD_ID:I = 0xee

.field private static final ID_BLOCK_DURATION:I = 0x9b

.field private static final ID_BLOCK_GROUP:I = 0xa0

.field private static final ID_BLOCK_MORE:I = 0xa6

.field private static final ID_CHANNELS:I = 0x9f

.field private static final ID_CLUSTER:I = 0x1f43b675

.field private static final ID_CODEC_DELAY:I = 0x56aa

.field private static final ID_CODEC_ID:I = 0x86

.field private static final ID_CODEC_PRIVATE:I = 0x63a2

.field private static final ID_COLOUR:I = 0x55b0

.field private static final ID_COLOUR_PRIMARIES:I = 0x55bb

.field private static final ID_COLOUR_RANGE:I = 0x55b9

.field private static final ID_COLOUR_TRANSFER:I = 0x55ba

.field private static final ID_CONTENT_COMPRESSION:I = 0x5034

.field private static final ID_CONTENT_COMPRESSION_ALGORITHM:I = 0x4254

.field private static final ID_CONTENT_COMPRESSION_SETTINGS:I = 0x4255

.field private static final ID_CONTENT_ENCODING:I = 0x6240

.field private static final ID_CONTENT_ENCODINGS:I = 0x6d80

.field private static final ID_CONTENT_ENCODING_ORDER:I = 0x5031

.field private static final ID_CONTENT_ENCODING_SCOPE:I = 0x5032

.field private static final ID_CONTENT_ENCRYPTION:I = 0x5035

.field private static final ID_CONTENT_ENCRYPTION_AES_SETTINGS:I = 0x47e7

.field private static final ID_CONTENT_ENCRYPTION_AES_SETTINGS_CIPHER_MODE:I = 0x47e8

.field private static final ID_CONTENT_ENCRYPTION_ALGORITHM:I = 0x47e1

.field private static final ID_CONTENT_ENCRYPTION_KEY_ID:I = 0x47e2

.field private static final ID_CUES:I = 0x1c53bb6b

.field private static final ID_CUE_CLUSTER_POSITION:I = 0xf1

.field private static final ID_CUE_POINT:I = 0xbb

.field private static final ID_CUE_TIME:I = 0xb3

.field private static final ID_CUE_TRACK_POSITIONS:I = 0xb7

.field private static final ID_DEFAULT_DURATION:I = 0x23e383

.field private static final ID_DISPLAY_HEIGHT:I = 0x54ba

.field private static final ID_DISPLAY_UNIT:I = 0x54b2

.field private static final ID_DISPLAY_WIDTH:I = 0x54b0

.field private static final ID_DOC_TYPE:I = 0x4282

.field private static final ID_DOC_TYPE_READ_VERSION:I = 0x4285

.field private static final ID_DURATION:I = 0x4489

.field private static final ID_EBML:I = 0x1a45dfa3

.field private static final ID_EBML_READ_VERSION:I = 0x42f7

.field private static final ID_FLAG_DEFAULT:I = 0x88

.field private static final ID_FLAG_FORCED:I = 0x55aa

.field private static final ID_INFO:I = 0x1549a966

.field private static final ID_LANGUAGE:I = 0x22b59c

.field private static final ID_LUMNINANCE_MAX:I = 0x55d9

.field private static final ID_LUMNINANCE_MIN:I = 0x55da

.field private static final ID_MASTERING_METADATA:I = 0x55d0

.field private static final ID_MAX_BLOCK_ADDITION_ID:I = 0x55ee

.field private static final ID_MAX_CLL:I = 0x55bc

.field private static final ID_MAX_FALL:I = 0x55bd

.field private static final ID_NAME:I = 0x536e

.field private static final ID_PIXEL_HEIGHT:I = 0xba

.field private static final ID_PIXEL_WIDTH:I = 0xb0

.field private static final ID_PRIMARY_B_CHROMATICITY_X:I = 0x55d5

.field private static final ID_PRIMARY_B_CHROMATICITY_Y:I = 0x55d6

.field private static final ID_PRIMARY_G_CHROMATICITY_X:I = 0x55d3

.field private static final ID_PRIMARY_G_CHROMATICITY_Y:I = 0x55d4

.field private static final ID_PRIMARY_R_CHROMATICITY_X:I = 0x55d1

.field private static final ID_PRIMARY_R_CHROMATICITY_Y:I = 0x55d2

.field private static final ID_PROJECTION:I = 0x7670

.field private static final ID_PROJECTION_POSE_PITCH:I = 0x7674

.field private static final ID_PROJECTION_POSE_ROLL:I = 0x7675

.field private static final ID_PROJECTION_POSE_YAW:I = 0x7673

.field private static final ID_PROJECTION_PRIVATE:I = 0x7672

.field private static final ID_PROJECTION_TYPE:I = 0x7671

.field private static final ID_REFERENCE_BLOCK:I = 0xfb

.field private static final ID_SAMPLING_FREQUENCY:I = 0xb5

.field private static final ID_SEEK:I = 0x4dbb

.field private static final ID_SEEK_HEAD:I = 0x114d9b74

.field private static final ID_SEEK_ID:I = 0x53ab

.field private static final ID_SEEK_POSITION:I = 0x53ac

.field private static final ID_SEEK_PRE_ROLL:I = 0x56bb

.field private static final ID_SEGMENT:I = 0x18538067

.field private static final ID_SEGMENT_INFO:I = 0x1549a966

.field private static final ID_SIMPLE_BLOCK:I = 0xa3

.field private static final ID_STEREO_MODE:I = 0x53b8

.field private static final ID_TIMECODE_SCALE:I = 0x2ad7b1

.field private static final ID_TIME_CODE:I = 0xe7

.field private static final ID_TRACKS:I = 0x1654ae6b

.field private static final ID_TRACK_ENTRY:I = 0xae

.field private static final ID_TRACK_NUMBER:I = 0xd7

.field private static final ID_TRACK_TYPE:I = 0x83

.field private static final ID_VIDEO:I = 0xe0

.field private static final ID_WHITE_POINT_CHROMATICITY_X:I = 0x55d7

.field private static final ID_WHITE_POINT_CHROMATICITY_Y:I = 0x55d8

.field private static final LACING_EBML:I = 0x3

.field private static final LACING_FIXED_SIZE:I = 0x2

.field private static final LACING_NONE:I = 0x0

.field private static final LACING_XIPH:I = 0x1

.field private static final OPUS_MAX_INPUT_SIZE:I = 0x1680

.field private static final SSA_DIALOGUE_FORMAT:[B

.field private static final SSA_PREFIX:[B

.field private static final SSA_PREFIX_END_TIMECODE_OFFSET:I = 0x15

.field private static final SSA_TIMECODE_FORMAT:Ljava/lang/String; = "%01d:%02d:%02d:%02d"

.field private static final SSA_TIMECODE_LAST_VALUE_SCALING_FACTOR:J = 0x2710L

.field private static final SUBRIP_PREFIX:[B

.field private static final SUBRIP_PREFIX_END_TIMECODE_OFFSET:I = 0x13

.field private static final SUBRIP_TIMECODE_FORMAT:Ljava/lang/String; = "%02d:%02d:%02d,%03d"

.field private static final SUBRIP_TIMECODE_LAST_VALUE_SCALING_FACTOR:J = 0x3e8L

.field private static final TAG:Ljava/lang/String; = "MatroskaExtractor"

.field private static final TRACK_TYPE_AUDIO:I = 0x2

.field private static final UNSET_ENTRY_ID:I = -0x1

.field private static final VORBIS_MAX_INPUT_SIZE:I = 0x2000

.field private static final WAVE_FORMAT_EXTENSIBLE:I = 0xfffe

.field private static final WAVE_FORMAT_PCM:I = 0x1

.field private static final WAVE_FORMAT_SIZE:I = 0x12

.field private static final WAVE_SUBFORMAT_PCM:Ljava/util/UUID;


# instance fields
.field private final blockAdditionalData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private blockAdditionalId:I

.field private blockDurationUs:J

.field private blockFlags:I

.field private blockHasReferenceBlock:Z

.field private blockSampleCount:I

.field private blockSampleIndex:I

.field private blockSampleSizes:[I

.field private blockState:I

.field private blockTimeUs:J

.field private blockTrackNumber:I

.field private blockTrackNumberLength:I

.field private clusterTimecodeUs:J

.field private cueClusterPositions:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

.field private cueTimesUs:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

.field private cuesContentPosition:J

.field private currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

.field private durationTimecode:J

.field private durationUs:J

.field private final encryptionInitializationVector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final encryptionSubsampleData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private encryptionSubsampleDataBuffer:Ljava/nio/ByteBuffer;

.field private extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

.field private haveOutputSample:Z

.field private final nalLength:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final nalStartCode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlReader;

.field private sampleBytesRead:I

.field private sampleBytesWritten:I

.field private sampleCurrentNalBytesRemaining:I

.field private sampleEncodingHandled:Z

.field private sampleInitializationVectorRead:Z

.field private samplePartitionCount:I

.field private samplePartitionCountRead:Z

.field private sampleSignalByte:B

.field private sampleSignalByteRead:Z

.field private final sampleStrippedBytes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private seekEntryId:I

.field private final seekEntryIdBytes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private seekEntryPosition:J

.field private seekForCues:Z

.field private final seekForCuesEnabled:Z

.field private seekPositionAfterBuildingCues:J

.field private seenClusterPositionForCurrentCuePoint:Z

.field private segmentContentPosition:J

.field private segmentContentSize:J

.field private sentSeekMap:Z

.field private final subtitleSample:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private timecodeScale:J

.field private final tracks:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;",
            ">;"
        }
    .end annotation
.end field

.field private final varintReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;

.field private final vorbisNumPageSamples:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 65
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

    .line 249
    const/16 v0, 0x20

    new-array v1, v0, [B

    fill-array-data v1, :array_0

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->SUBRIP_PREFIX:[B

    .line 271
    const-string v1, "Format: Start, End, ReadOrder, Layer, Style, Name, MarginL, MarginR, MarginV, Effect, Text"

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getUtf8Bytes(Ljava/lang/String;)[B

    move-result-object v1

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->SSA_DIALOGUE_FORMAT:[B

    .line 284
    new-array v0, v0, [B

    fill-array-data v0, :array_1

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->SSA_PREFIX:[B

    .line 318
    new-instance v0, Ljava/util/UUID;

    const-wide v1, 0x100000000001000L

    const-wide v3, -0x7fffff55ffc7648fL    # -3.607411173533E-312

    invoke-direct {v0, v1, v2, v3, v4}, Ljava/util/UUID;-><init>(JJ)V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->WAVE_SUBFORMAT_PCM:Ljava/util/UUID;

    return-void

    nop

    :array_0
    .array-data 1
        0x31t
        0xat
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x2ct
        0x30t
        0x30t
        0x30t
        0x20t
        0x2dt
        0x2dt
        0x3et
        0x20t
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x2ct
        0x30t
        0x30t
        0x30t
        0xat
    .end array-data

    :array_1
    .array-data 1
        0x44t
        0x69t
        0x61t
        0x6ct
        0x6ft
        0x67t
        0x75t
        0x65t
        0x3at
        0x20t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x2ct
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x2ct
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 395
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;-><init>(I)V

    .line 396
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .param p1, "flags"    # I

    .line 399
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/DefaultEbmlReader;-><init>()V

    invoke-direct {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlReader;I)V

    .line 400
    return-void
.end method

.method constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlReader;I)V
    .locals 4
    .param p1, "reader"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlReader;
    .param p2, "flags"    # I

    .line 402
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 339
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->segmentContentPosition:J

    .line 340
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->timecodeScale:J

    .line 341
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->durationTimecode:J

    .line 342
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->durationUs:J

    .line 356
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cuesContentPosition:J

    .line 357
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekPositionAfterBuildingCues:J

    .line 358
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->clusterTimecodeUs:J

    .line 403
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlReader;

    .line 404
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlReader;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$InnerEbmlProcessor;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$InnerEbmlProcessor;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$1;)V

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlReader;->init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlProcessor;)V

    .line 405
    and-int/lit8 v0, p2, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekForCuesEnabled:Z

    .line 406
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->varintReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;

    .line 407
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->tracks:Landroid/util/SparseArray;

    .line 408
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 409
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([B)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->vorbisNumPageSamples:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 410
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekEntryIdBytes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 411
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->NAL_START_CODE:[B

    invoke-direct {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([B)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->nalStartCode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 412
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->nalLength:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 413
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleStrippedBytes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 414
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->subtitleSample:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 415
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->encryptionInitializationVector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 416
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->encryptionSubsampleData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 417
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockAdditionalData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 418
    return-void
.end method

.method static synthetic access$300()[B
    .locals 1

    .line 62
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->SSA_DIALOGUE_FORMAT:[B

    return-object v0
.end method

.method static synthetic access$400()Ljava/util/UUID;
    .locals 1

    .line 62
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->WAVE_SUBFORMAT_PCM:Ljava/util/UUID;

    return-object v0
.end method

.method private buildSeekMap()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;
    .locals 11

    .line 1614
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->segmentContentPosition:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->durationUs:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v2, v4

    if-eqz v0, :cond_4

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cueTimesUs:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cueTimesUs:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    .line 1615
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;->size()I

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cueClusterPositions:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cueClusterPositions:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    .line 1616
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;->size()I

    move-result v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cueTimesUs:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;->size()I

    move-result v2

    if-eq v0, v2, :cond_0

    goto/16 :goto_2

    .line 1622
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cueTimesUs:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;->size()I

    move-result v0

    .line 1623
    .local v0, "cuePointsSize":I
    new-array v2, v0, [I

    .line 1624
    .local v2, "sizes":[I
    new-array v3, v0, [J

    .line 1625
    .local v3, "offsets":[J
    new-array v4, v0, [J

    .line 1626
    .local v4, "durationsUs":[J
    new-array v5, v0, [J

    .line 1627
    .local v5, "timesUs":[J
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    if-ge v6, v0, :cond_1

    .line 1628
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cueTimesUs:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    invoke-virtual {v7, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;->get(I)J

    move-result-wide v7

    aput-wide v7, v5, v6

    .line 1629
    iget-wide v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->segmentContentPosition:J

    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cueClusterPositions:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    invoke-virtual {v9, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;->get(I)J

    move-result-wide v9

    add-long/2addr v7, v9

    aput-wide v7, v3, v6

    .line 1627
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 1631
    .end local v6    # "i":I
    :cond_1
    const/4 v6, 0x0

    .restart local v6    # "i":I
    :goto_1
    add-int/lit8 v7, v0, -0x1

    if-ge v6, v7, :cond_2

    .line 1632
    add-int/lit8 v7, v6, 0x1

    aget-wide v7, v3, v7

    aget-wide v9, v3, v6

    sub-long/2addr v7, v9

    long-to-int v7, v7

    aput v7, v2, v6

    .line 1633
    add-int/lit8 v7, v6, 0x1

    aget-wide v7, v5, v7

    aget-wide v9, v5, v6

    sub-long/2addr v7, v9

    aput-wide v7, v4, v6

    .line 1631
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 1635
    .end local v6    # "i":I
    :cond_2
    add-int/lit8 v6, v0, -0x1

    iget-wide v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->segmentContentPosition:J

    iget-wide v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->segmentContentSize:J

    add-long/2addr v7, v9

    add-int/lit8 v9, v0, -0x1

    aget-wide v9, v3, v9

    sub-long/2addr v7, v9

    long-to-int v7, v7

    aput v7, v2, v6

    .line 1637
    add-int/lit8 v6, v0, -0x1

    iget-wide v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->durationUs:J

    add-int/lit8 v9, v0, -0x1

    aget-wide v9, v5, v9

    sub-long/2addr v7, v9

    aput-wide v7, v4, v6

    .line 1639
    add-int/lit8 v6, v0, -0x1

    aget-wide v6, v4, v6

    .line 1640
    .local v6, "lastDurationUs":J
    const-wide/16 v8, 0x0

    cmp-long v8, v6, v8

    if-gtz v8, :cond_3

    .line 1641
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Discarding last cue point with unexpected duration: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "MatroskaExtractor"

    invoke-static {v9, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1642
    array-length v8, v2

    add-int/lit8 v8, v8, -0x1

    invoke-static {v2, v8}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v2

    .line 1643
    array-length v8, v3

    add-int/lit8 v8, v8, -0x1

    invoke-static {v3, v8}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v3

    .line 1644
    array-length v8, v4

    add-int/lit8 v8, v8, -0x1

    invoke-static {v4, v8}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v4

    .line 1645
    array-length v8, v5

    add-int/lit8 v8, v8, -0x1

    invoke-static {v5, v8}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v5

    .line 1648
    :cond_3
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cueTimesUs:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    .line 1649
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cueClusterPositions:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    .line 1650
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;

    invoke-direct {v1, v2, v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;-><init>([I[J[J[J)V

    return-object v1

    .line 1618
    .end local v0    # "cuePointsSize":I
    .end local v2    # "sizes":[I
    .end local v3    # "offsets":[J
    .end local v4    # "durationsUs":[J
    .end local v5    # "timesUs":[J
    .end local v6    # "lastDurationUs":J
    :cond_4
    :goto_2
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cueTimesUs:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    .line 1619
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cueClusterPositions:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    .line 1620
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$Unseekable;

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->durationUs:J

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$Unseekable;-><init>(J)V

    return-object v0
.end method

.method private commitSampleToOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;JIII)V
    .locals 16
    .param p1, "track"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;
    .param p2, "timeUs"    # J
    .param p4, "flags"    # I
    .param p5, "size"    # I
    .param p6, "offset"    # I

    .line 1245
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    iget-object v1, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->trueHdSampleRechunker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$TrueHdSampleRechunker;

    const/4 v8, 0x1

    if-eqz v1, :cond_0

    .line 1246
    iget-object v1, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->trueHdSampleRechunker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$TrueHdSampleRechunker;

    move-wide/from16 v3, p2

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    invoke-virtual/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$TrueHdSampleRechunker;->sampleMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;JIII)V

    move/from16 v12, p4

    move/from16 v13, p5

    goto/16 :goto_3

    .line 1248
    :cond_0
    const-string v1, "S_TEXT/UTF8"

    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecId:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "S_TEXT/ASS"

    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecId:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1249
    :cond_1
    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleCount:I

    const-string v3, "MatroskaExtractor"

    if-le v1, v8, :cond_2

    .line 1250
    const-string v1, "Skipping subtitle sample in laced block."

    invoke-static {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1251
    :cond_2
    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockDurationUs:J

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v4, v6

    if-nez v1, :cond_4

    .line 1252
    const-string v1, "Skipping subtitle sample with no duration."

    invoke-static {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1262
    :cond_3
    :goto_0
    move/from16 v1, p5

    goto :goto_1

    .line 1254
    :cond_4
    iget-object v1, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecId:Ljava/lang/String;

    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockDurationUs:J

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->subtitleSample:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-static {v1, v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->setSubtitleEndTime(Ljava/lang/String;J[B)V

    .line 1257
    iget-object v1, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->subtitleSample:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->subtitleSample:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v4

    invoke-interface {v1, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 1258
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->subtitleSample:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    add-int v1, p5, v1

    .line 1262
    .end local p5    # "size":I
    .local v1, "size":I
    :goto_1
    const/high16 v3, 0x10000000

    and-int v3, p4, v3

    if-eqz v3, :cond_6

    .line 1263
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleCount:I

    if-le v3, v8, :cond_5

    .line 1266
    const v3, -0x10000001

    and-int v3, p4, v3

    move v13, v1

    move v12, v3

    .end local p4    # "flags":I
    .local v3, "flags":I
    goto :goto_2

    .line 1269
    .end local v3    # "flags":I
    .restart local p4    # "flags":I
    :cond_5
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockAdditionalData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v3

    .line 1270
    .local v3, "blockAdditionalSize":I
    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockAdditionalData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-interface {v4, v5, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 1271
    add-int/2addr v1, v3

    move/from16 v12, p4

    move v13, v1

    goto :goto_2

    .line 1262
    .end local v3    # "blockAdditionalSize":I
    :cond_6
    move/from16 v12, p4

    move v13, v1

    .line 1274
    .end local v1    # "size":I
    .end local p4    # "flags":I
    .local v12, "flags":I
    .local v13, "size":I
    :goto_2
    iget-object v9, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-object v15, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->cryptoData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    move-wide/from16 v10, p2

    move/from16 v14, p6

    invoke-interface/range {v9 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleMetadata(JIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V

    .line 1276
    :goto_3
    iput-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->haveOutputSample:Z

    .line 1277
    return-void
.end method

.method private static ensureArrayCapacity([II)[I
    .locals 1
    .param p0, "array"    # [I
    .param p1, "length"    # I

    .line 1724
    if-nez p0, :cond_0

    .line 1725
    new-array v0, p1, [I

    return-object v0

    .line 1726
    :cond_0
    array-length v0, p0

    if-lt v0, p1, :cond_1

    .line 1727
    return-object p0

    .line 1730
    :cond_1
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-array v0, v0, [I

    return-object v0
.end method

.method private finishWriteSampleData()I
    .locals 1

    .line 1487
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesWritten:I

    .line 1488
    .local v0, "sampleSize":I
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->resetWriteSampleData()V

    .line 1489
    return v0
.end method

.method private static formatSubtitleTimecode(JLjava/lang/String;J)[B
    .locals 9
    .param p0, "timeUs"    # J
    .param p2, "timecodeFormat"    # Ljava/lang/String;
    .param p3, "lastTimecodeValueScalingFactor"    # J

    .line 1562
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, p0, v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 1564
    const-wide v0, 0xd693a400L

    div-long v0, p0, v0

    long-to-int v0, v0

    .line 1565
    .local v0, "hours":I
    mul-int/lit16 v1, v0, 0xe10

    int-to-long v1, v1

    const-wide/32 v3, 0xf4240

    mul-long/2addr v1, v3

    sub-long/2addr p0, v1

    .line 1566
    const-wide/32 v1, 0x3938700

    div-long v1, p0, v1

    long-to-int v1, v1

    .line 1567
    .local v1, "minutes":I
    mul-int/lit8 v2, v1, 0x3c

    int-to-long v5, v2

    mul-long/2addr v5, v3

    sub-long/2addr p0, v5

    .line 1568
    div-long v5, p0, v3

    long-to-int v2, v5

    .line 1569
    .local v2, "seconds":I
    int-to-long v5, v2

    mul-long/2addr v5, v3

    sub-long/2addr p0, v5

    .line 1570
    div-long v3, p0, p3

    long-to-int v3, v3

    .line 1571
    .local v3, "lastValue":I
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 1573
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v5, v6, v7, v8}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, p2, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 1572
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getUtf8Bytes(Ljava/lang/String;)[B

    move-result-object v4

    .line 1574
    .local v4, "timeCodeData":[B
    return-object v4
.end method

.method private static isCodecSupported(Ljava/lang/String;)Z
    .locals 1
    .param p0, "codecId"    # Ljava/lang/String;

    .line 1687
    const-string v0, "V_VP8"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1688
    const-string v0, "V_VP9"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1689
    const-string v0, "V_AV1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1690
    const-string v0, "V_MPEG2"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1691
    const-string v0, "V_MPEG4/ISO/SP"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1692
    const-string v0, "V_MPEG4/ISO/ASP"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1693
    const-string v0, "V_MPEG4/ISO/AP"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1694
    const-string v0, "V_MPEG4/ISO/AVC"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1695
    const-string v0, "V_MPEGH/ISO/HEVC"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1696
    const-string v0, "V_MS/VFW/FOURCC"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1697
    const-string v0, "V_THEORA"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1698
    const-string v0, "A_OPUS"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1699
    const-string v0, "A_VORBIS"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1700
    const-string v0, "A_AAC"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1701
    const-string v0, "A_MPEG/L2"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1702
    const-string v0, "A_MPEG/L3"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1703
    const-string v0, "A_AC3"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1704
    const-string v0, "A_EAC3"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1705
    const-string v0, "A_TRUEHD"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1706
    const-string v0, "A_DTS"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1707
    const-string v0, "A_DTS/EXPRESS"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1708
    const-string v0, "A_DTS/LOSSLESS"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1709
    const-string v0, "A_FLAC"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1710
    const-string v0, "A_MS/ACM"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1711
    const-string v0, "A_PCM/INT/LIT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1712
    const-string v0, "S_TEXT/UTF8"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1713
    const-string v0, "S_TEXT/ASS"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1714
    const-string v0, "S_VOBSUB"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1715
    const-string v0, "S_HDMV/PGS"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1716
    const-string v0, "S_DVBSUB"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 1687
    :goto_1
    return v0
.end method

.method static synthetic lambda$static$0()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    .locals 3

    .line 65
    const/4 v0, 0x1

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    return-object v0
.end method

.method private maybeSeekForCues(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;J)Z
    .locals 7
    .param p1, "seekPosition"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .param p2, "currentPosition"    # J

    .line 1663
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekForCues:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 1664
    iput-wide p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekPositionAfterBuildingCues:J

    .line 1665
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cuesContentPosition:J

    iput-wide v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;->position:J

    .line 1666
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekForCues:Z

    .line 1667
    return v1

    .line 1671
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sentSeekMap:Z

    if-eqz v0, :cond_1

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekPositionAfterBuildingCues:J

    const-wide/16 v5, -0x1

    cmp-long v0, v3, v5

    if-eqz v0, :cond_1

    .line 1672
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekPositionAfterBuildingCues:J

    iput-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;->position:J

    .line 1673
    iput-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekPositionAfterBuildingCues:J

    .line 1674
    return v1

    .line 1676
    :cond_1
    return v2
.end method

.method private readScratch(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)V
    .locals 3
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "requiredLength"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1285
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v0

    if-lt v0, p2, :cond_0

    .line 1286
    return-void

    .line 1288
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->capacity()I

    move-result v0

    if-ge v0, p2, :cond_1

    .line 1289
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    array-length v2, v2

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 1290
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v2

    .line 1289
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset([BI)V

    .line 1292
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v2

    sub-int v2, p2, v2

    invoke-interface {p1, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 1293
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setLimit(I)V

    .line 1294
    return-void
.end method

.method private resetWriteSampleData()V
    .locals 1

    .line 1494
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    .line 1495
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesWritten:I

    .line 1496
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleCurrentNalBytesRemaining:I

    .line 1497
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleEncodingHandled:Z

    .line 1498
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleSignalByteRead:Z

    .line 1499
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->samplePartitionCountRead:Z

    .line 1500
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->samplePartitionCount:I

    .line 1501
    iput-byte v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleSignalByte:B

    .line 1502
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleInitializationVectorRead:Z

    .line 1503
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleStrippedBytes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset()V

    .line 1504
    return-void
.end method

.method private scaleTimecodeToUs(J)J
    .locals 7
    .param p1, "unscaledTimecode"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 1680
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->timecodeScale:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 1683
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->timecodeScale:J

    const-wide/16 v5, 0x3e8

    move-wide v1, p1

    .end local p1    # "unscaledTimecode":J
    .local v1, "unscaledTimecode":J
    invoke-static/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide p1

    return-wide p1

    .line 1681
    .end local v1    # "unscaledTimecode":J
    .restart local p1    # "unscaledTimecode":J
    :cond_0
    move-wide v1, p1

    .end local p1    # "unscaledTimecode":J
    .restart local v1    # "unscaledTimecode":J
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string p2, "Can\'t scale timecode prior to timecodeScale being set."

    invoke-direct {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static setSubtitleEndTime(Ljava/lang/String;J[B)V
    .locals 4
    .param p0, "codecId"    # Ljava/lang/String;
    .param p1, "durationUs"    # J
    .param p3, "subtitleData"    # [B

    .line 1537
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "S_TEXT/UTF8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_1

    :sswitch_1
    const-string v0, "S_TEXT/ASS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 1551
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 1545
    :pswitch_0
    nop

    .line 1546
    const-string v0, "%01d:%02d:%02d:%02d"

    const-wide/16 v2, 0x2710

    invoke-static {p1, p2, v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->formatSubtitleTimecode(JLjava/lang/String;J)[B

    move-result-object v0

    .line 1548
    .local v0, "endTimecode":[B
    const/16 v2, 0x15

    .line 1549
    .local v2, "endTimecodeOffset":I
    goto :goto_2

    .line 1539
    .end local v0    # "endTimecode":[B
    .end local v2    # "endTimecodeOffset":I
    :pswitch_1
    nop

    .line 1540
    const-string v0, "%02d:%02d:%02d,%03d"

    const-wide/16 v2, 0x3e8

    invoke-static {p1, p2, v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->formatSubtitleTimecode(JLjava/lang/String;J)[B

    move-result-object v0

    .line 1542
    .restart local v0    # "endTimecode":[B
    const/16 v2, 0x13

    .line 1543
    .restart local v2    # "endTimecodeOffset":I
    nop

    .line 1553
    :goto_2
    array-length v3, v0

    invoke-static {v0, v1, p3, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1554
    return-void

    :sswitch_data_0
    .sparse-switch
        0x2c0618eb -> :sswitch_1
        0x54c61e47 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private writeSampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;I)I
    .locals 19
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "track"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;
    .param p3, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1308
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    const-string v4, "S_TEXT/UTF8"

    iget-object v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecId:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1309
    sget-object v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->SUBRIP_PREFIX:[B

    invoke-direct {v0, v1, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->writeSubtitleSampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;[BI)V

    .line 1310
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->finishWriteSampleData()I

    move-result v4

    return v4

    .line 1311
    :cond_0
    const-string v4, "S_TEXT/ASS"

    iget-object v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecId:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1312
    sget-object v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->SSA_PREFIX:[B

    invoke-direct {v0, v1, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->writeSubtitleSampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;[BI)V

    .line 1313
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->finishWriteSampleData()I

    move-result v4

    return v4

    .line 1316
    :cond_1
    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 1317
    .local v4, "output":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    iget-boolean v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleEncodingHandled:Z

    const/4 v6, 0x2

    const/4 v7, 0x4

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-nez v5, :cond_13

    .line 1318
    iget-boolean v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->hasContentEncryption:Z

    if-eqz v5, :cond_10

    .line 1321
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockFlags:I

    const v10, -0x40000001    # -1.9999999f

    and-int/2addr v5, v10

    iput v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockFlags:I

    .line 1322
    iget-boolean v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleSignalByteRead:Z

    const/16 v10, 0x80

    if-nez v5, :cond_3

    .line 1323
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-interface {v1, v5, v9, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 1324
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    add-int/2addr v5, v8

    iput v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    .line 1325
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    aget-byte v5, v5, v9

    and-int/2addr v5, v10

    if-eq v5, v10, :cond_2

    .line 1328
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    aget-byte v5, v5, v9

    iput-byte v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleSignalByte:B

    .line 1329
    iput-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleSignalByteRead:Z

    goto :goto_0

    .line 1326
    :cond_2
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v6, "Extension bit is set in signal byte"

    invoke-direct {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 1331
    :cond_3
    :goto_0
    iget-byte v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleSignalByte:B

    and-int/2addr v5, v8

    if-ne v5, v8, :cond_4

    move v5, v8

    goto :goto_1

    :cond_4
    move v5, v9

    .line 1332
    .local v5, "isEncrypted":Z
    :goto_1
    if-eqz v5, :cond_f

    .line 1333
    iget-byte v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleSignalByte:B

    and-int/2addr v11, v6

    if-ne v11, v6, :cond_5

    move v11, v8

    goto :goto_2

    :cond_5
    move v11, v9

    .line 1334
    .local v11, "hasSubsampleEncryption":Z
    :goto_2
    iget v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockFlags:I

    const/high16 v13, 0x40000000    # 2.0f

    or-int/2addr v12, v13

    iput v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockFlags:I

    .line 1335
    iget-boolean v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleInitializationVectorRead:Z

    if-nez v12, :cond_7

    .line 1336
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->encryptionInitializationVector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v12, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/16 v13, 0x8

    invoke-interface {v1, v12, v9, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 1337
    iget v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    add-int/2addr v12, v13

    iput v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    .line 1338
    iput-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleInitializationVectorRead:Z

    .line 1340
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v12, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    if-eqz v11, :cond_6

    goto :goto_3

    :cond_6
    move v10, v9

    :goto_3
    or-int/2addr v10, v13

    int-to-byte v10, v10

    aput-byte v10, v12, v9

    .line 1341
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v10, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1342
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-interface {v4, v10, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 1343
    iget v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesWritten:I

    add-int/2addr v10, v8

    iput v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesWritten:I

    .line 1345
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->encryptionInitializationVector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v10, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1346
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->encryptionInitializationVector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-interface {v4, v10, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 1347
    iget v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesWritten:I

    add-int/2addr v10, v13

    iput v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesWritten:I

    .line 1349
    :cond_7
    if-eqz v11, :cond_e

    .line 1350
    iget-boolean v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->samplePartitionCountRead:Z

    if-nez v10, :cond_8

    .line 1351
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v10, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-interface {v1, v10, v9, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 1352
    iget v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    add-int/2addr v10, v8

    iput v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    .line 1353
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v10, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1354
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v10

    iput v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->samplePartitionCount:I

    .line 1355
    iput-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->samplePartitionCountRead:Z

    .line 1357
    :cond_8
    iget v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->samplePartitionCount:I

    mul-int/2addr v10, v7

    .line 1358
    .local v10, "samplePartitionDataSize":I
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v12, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 1359
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v12, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-interface {v1, v12, v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 1360
    iget v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    add-int/2addr v12, v10

    iput v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    .line 1361
    iget v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->samplePartitionCount:I

    div-int/2addr v12, v6

    add-int/2addr v12, v8

    int-to-short v12, v12

    .line 1362
    .local v12, "subsampleCount":S
    mul-int/lit8 v13, v12, 0x6

    add-int/2addr v13, v6

    .line 1363
    .local v13, "subsampleDataSize":I
    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->encryptionSubsampleDataBuffer:Ljava/nio/ByteBuffer;

    if-eqz v14, :cond_9

    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->encryptionSubsampleDataBuffer:Ljava/nio/ByteBuffer;

    .line 1364
    invoke-virtual {v14}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v14

    if-ge v14, v13, :cond_a

    .line 1365
    :cond_9
    invoke-static {v13}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v14

    iput-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->encryptionSubsampleDataBuffer:Ljava/nio/ByteBuffer;

    .line 1367
    :cond_a
    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->encryptionSubsampleDataBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v14, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 1368
    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->encryptionSubsampleDataBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v14, v12}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1375
    const/4 v14, 0x0

    .line 1376
    .local v14, "partitionOffset":I
    const/4 v15, 0x0

    .local v15, "i":I
    :goto_4
    move/from16 v16, v6

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->samplePartitionCount:I

    if-ge v15, v6, :cond_c

    .line 1377
    move v6, v14

    .line 1378
    .local v6, "previousPartitionOffset":I
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v14

    .line 1379
    rem-int/lit8 v7, v15, 0x2

    .line 1383
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->encryptionSubsampleDataBuffer:Ljava/nio/ByteBuffer;

    .line 1379
    if-nez v7, :cond_b

    .line 1380
    sub-int v7, v14, v6

    int-to-short v7, v7

    invoke-virtual {v9, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    goto :goto_5

    .line 1383
    :cond_b
    sub-int v7, v14, v6

    invoke-virtual {v9, v7}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1376
    .end local v6    # "previousPartitionOffset":I
    :goto_5
    add-int/lit8 v15, v15, 0x1

    move/from16 v6, v16

    const/4 v7, 0x4

    const/4 v9, 0x0

    goto :goto_4

    .line 1386
    .end local v15    # "i":I
    :cond_c
    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    sub-int v6, v3, v6

    sub-int/2addr v6, v14

    .line 1387
    .local v6, "finalPartitionSize":I
    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->samplePartitionCount:I

    rem-int/lit8 v7, v7, 0x2

    .line 1390
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->encryptionSubsampleDataBuffer:Ljava/nio/ByteBuffer;

    .line 1387
    if-ne v7, v8, :cond_d

    .line 1388
    invoke-virtual {v9, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_6

    .line 1390
    :cond_d
    int-to-short v7, v6

    invoke-virtual {v9, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1391
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->encryptionSubsampleDataBuffer:Ljava/nio/ByteBuffer;

    const/4 v9, 0x0

    invoke-virtual {v7, v9}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1393
    :goto_6
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->encryptionSubsampleData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->encryptionSubsampleDataBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v9

    invoke-virtual {v7, v9, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset([BI)V

    .line 1394
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->encryptionSubsampleData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-interface {v4, v7, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 1395
    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesWritten:I

    add-int/2addr v7, v13

    iput v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesWritten:I

    goto :goto_7

    .line 1349
    .end local v6    # "finalPartitionSize":I
    .end local v10    # "samplePartitionDataSize":I
    .end local v12    # "subsampleCount":S
    .end local v13    # "subsampleDataSize":I
    .end local v14    # "partitionOffset":I
    :cond_e
    move/from16 v16, v6

    goto :goto_7

    .line 1332
    .end local v11    # "hasSubsampleEncryption":Z
    :cond_f
    move/from16 v16, v6

    goto :goto_7

    .line 1398
    .end local v5    # "isEncrypted":Z
    :cond_10
    move/from16 v16, v6

    iget-object v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->sampleStrippedBytes:[B

    if-eqz v5, :cond_11

    .line 1400
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleStrippedBytes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v6, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->sampleStrippedBytes:[B

    iget-object v7, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->sampleStrippedBytes:[B

    array-length v7, v7

    invoke-virtual {v5, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset([BI)V

    goto :goto_8

    .line 1398
    :cond_11
    :goto_7
    nop

    .line 1403
    :goto_8
    iget v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->maxBlockAdditionId:I

    if-lez v5, :cond_12

    .line 1404
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockFlags:I

    const/high16 v6, 0x10000000

    or-int/2addr v5, v6

    iput v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockFlags:I

    .line 1405
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockAdditionalData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset()V

    .line 1408
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 1409
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    shr-int/lit8 v6, v3, 0x18

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    const/16 v18, 0x0

    aput-byte v6, v5, v18

    .line 1410
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    shr-int/lit8 v6, v3, 0x10

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, v5, v8

    .line 1411
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    shr-int/lit8 v6, v3, 0x8

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, v5, v16

    .line 1412
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    and-int/lit16 v6, v3, 0xff

    int-to-byte v6, v6

    const/4 v7, 0x3

    aput-byte v6, v5, v7

    .line 1413
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v6, 0x4

    invoke-interface {v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 1414
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesWritten:I

    add-int/2addr v5, v6

    iput v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesWritten:I

    .line 1417
    :cond_12
    iput-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleEncodingHandled:Z

    goto :goto_9

    .line 1317
    :cond_13
    move/from16 v16, v6

    .line 1419
    :goto_9
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleStrippedBytes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v5

    add-int/2addr v3, v5

    .line 1421
    .end local p3    # "size":I
    .local v3, "size":I
    const-string v5, "V_MPEG4/ISO/AVC"

    iget-object v6, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecId:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_17

    const-string v5, "V_MPEGH/ISO/HEVC"

    iget-object v6, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecId:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_14

    goto :goto_c

    .line 1456
    :cond_14
    iget-object v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->trueHdSampleRechunker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$TrueHdSampleRechunker;

    if-eqz v5, :cond_16

    .line 1457
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleStrippedBytes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v5

    if-nez v5, :cond_15

    goto :goto_a

    :cond_15
    const/4 v8, 0x0

    :goto_a
    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 1458
    iget-object v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->trueHdSampleRechunker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$TrueHdSampleRechunker;

    invoke-virtual {v5, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$TrueHdSampleRechunker;->startSample(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V

    .line 1460
    :cond_16
    :goto_b
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    if-ge v5, v3, :cond_1a

    .line 1461
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    sub-int v5, v3, v5

    invoke-direct {v0, v1, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->writeToOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;I)I

    move-result v5

    .line 1462
    .local v5, "bytesWritten":I
    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    add-int/2addr v6, v5

    iput v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    .line 1463
    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesWritten:I

    add-int/2addr v6, v5

    iput v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesWritten:I

    .line 1464
    .end local v5    # "bytesWritten":I
    goto :goto_b

    .line 1426
    :cond_17
    :goto_c
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->nalLength:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    .line 1427
    .local v5, "nalLengthData":[B
    const/16 v18, 0x0

    aput-byte v18, v5, v18

    .line 1428
    aput-byte v18, v5, v8

    .line 1429
    aput-byte v18, v5, v16

    .line 1430
    iget v6, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->nalUnitLengthFieldLength:I

    .line 1431
    .local v6, "nalUnitLengthFieldLength":I
    iget v7, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->nalUnitLengthFieldLength:I

    const/16 v17, 0x4

    rsub-int/lit8 v7, v7, 0x4

    .line 1435
    .local v7, "nalUnitLengthFieldLengthDiff":I
    :goto_d
    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    if-ge v8, v3, :cond_19

    .line 1436
    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleCurrentNalBytesRemaining:I

    if-nez v8, :cond_18

    .line 1438
    invoke-direct {v0, v1, v5, v7, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->writeToTarget(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;[BII)V

    .line 1440
    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    add-int/2addr v8, v6

    iput v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    .line 1441
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->nalLength:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1442
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->nalLength:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v8

    iput v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleCurrentNalBytesRemaining:I

    .line 1444
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->nalStartCode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1445
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->nalStartCode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v9, 0x4

    invoke-interface {v4, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 1446
    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesWritten:I

    add-int/2addr v8, v9

    iput v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesWritten:I

    goto :goto_d

    .line 1449
    :cond_18
    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleCurrentNalBytesRemaining:I

    invoke-direct {v0, v1, v4, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->writeToOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;I)I

    move-result v8

    .line 1450
    .local v8, "bytesWritten":I
    iget v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    add-int/2addr v9, v8

    iput v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesRead:I

    .line 1451
    iget v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesWritten:I

    add-int/2addr v9, v8

    iput v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesWritten:I

    .line 1452
    iget v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleCurrentNalBytesRemaining:I

    sub-int/2addr v9, v8

    iput v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleCurrentNalBytesRemaining:I

    .line 1453
    .end local v8    # "bytesWritten":I
    goto :goto_d

    .line 1455
    .end local v5    # "nalLengthData":[B
    .end local v6    # "nalUnitLengthFieldLength":I
    .end local v7    # "nalUnitLengthFieldLengthDiff":I
    :cond_19
    nop

    .line 1467
    :cond_1a
    const-string v5, "A_VORBIS"

    iget-object v6, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecId:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1b

    .line 1474
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->vorbisNumPageSamples:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v9, 0x0

    invoke-virtual {v5, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1475
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->vorbisNumPageSamples:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v6, 0x4

    invoke-interface {v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 1476
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesWritten:I

    add-int/2addr v5, v6

    iput v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleBytesWritten:I

    .line 1479
    :cond_1b
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->finishWriteSampleData()I

    move-result v5

    return v5
.end method

.method private writeSubtitleSampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;[BI)V
    .locals 4
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "samplePrefix"    # [B
    .param p3, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1508
    array-length v0, p2

    add-int/2addr v0, p3

    .line 1509
    .local v0, "sizeWithPrefix":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->subtitleSample:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->capacity()I

    move-result v1

    .line 1514
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->subtitleSample:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 1509
    if-ge v1, v0, :cond_0

    .line 1512
    add-int v1, v0, p3

    invoke-static {p2, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    iput-object v1, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    goto :goto_0

    .line 1514
    :cond_0
    iget-object v1, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    array-length v2, p2

    const/4 v3, 0x0

    invoke-static {p2, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1516
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->subtitleSample:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    array-length v2, p2

    invoke-interface {p1, v1, v2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 1517
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->subtitleSample:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 1520
    return-void
.end method

.method private writeToOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;I)I
    .locals 3
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1597
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleStrippedBytes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v0

    .line 1598
    .local v0, "strippedBytesLeft":I
    if-lez v0, :cond_0

    .line 1599
    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 1600
    .local v1, "bytesWritten":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleStrippedBytes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-interface {p2, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    goto :goto_0

    .line 1602
    .end local v1    # "bytesWritten":I
    :cond_0
    const/4 v1, 0x0

    invoke-interface {p2, p1, p3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;IZ)I

    move-result v1

    .line 1604
    .restart local v1    # "bytesWritten":I
    :goto_0
    return v1
.end method

.method private writeToTarget(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;[BII)V
    .locals 3
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "target"    # [B
    .param p3, "offset"    # I
    .param p4, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1583
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleStrippedBytes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v0

    invoke-static {p4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1584
    .local v0, "pendingStrippedBytes":I
    add-int v1, p3, v0

    sub-int v2, p4, v0

    invoke-interface {p1, p2, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 1585
    if-lez v0, :cond_0

    .line 1586
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sampleStrippedBytes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1, p2, p3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 1588
    :cond_0
    return-void
.end method


# virtual methods
.method protected binaryElement(IILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V
    .locals 24
    .param p1, "id"    # I
    .param p2, "contentSize"    # I
    .param p3, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1054
    move-object/from16 v0, p0

    move/from16 v7, p1

    move/from16 v8, p2

    move-object/from16 v9, p3

    const/4 v1, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x1

    sparse-switch v7, :sswitch_data_0

    .line 1226
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1066
    :sswitch_0
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    new-array v2, v8, [B

    iput-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionData:[B

    .line 1067
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionData:[B

    invoke-interface {v9, v1, v10, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 1068
    goto/16 :goto_f

    .line 1062
    :sswitch_1
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    new-array v2, v8, [B

    iput-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecPrivate:[B

    .line 1063
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecPrivate:[B

    invoke-interface {v9, v1, v10, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 1064
    goto/16 :goto_f

    .line 1056
    :sswitch_2
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekEntryIdBytes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-static {v1, v10}, Ljava/util/Arrays;->fill([BB)V

    .line 1057
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekEntryIdBytes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    rsub-int/lit8 v2, v8, 0x4

    invoke-interface {v9, v1, v2, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 1058
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekEntryIdBytes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1059
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekEntryIdBytes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v1

    long-to-int v1, v1

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekEntryId:I

    .line 1060
    goto/16 :goto_f

    .line 1075
    :sswitch_3
    new-array v1, v8, [B

    .line 1076
    .local v1, "encryptionKey":[B
    invoke-interface {v9, v1, v10, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 1077
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    invoke-direct {v3, v11, v1, v10, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;-><init>(I[BII)V

    iput-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->cryptoData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    .line 1079
    goto/16 :goto_f

    .line 1071
    .end local v1    # "encryptionKey":[B
    :sswitch_4
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    new-array v2, v8, [B

    iput-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->sampleStrippedBytes:[B

    .line 1072
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->sampleStrippedBytes:[B

    invoke-interface {v9, v1, v10, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 1073
    goto/16 :goto_f

    .line 1219
    :sswitch_5
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockState:I

    if-eq v2, v1, :cond_0

    .line 1220
    return-void

    .line 1222
    :cond_0
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->tracks:Landroid/util/SparseArray;

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockTrackNumber:I

    .line 1223
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockAdditionalId:I

    .line 1222
    invoke-virtual {v0, v1, v2, v9, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->handleBlockAdditionalData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)V

    .line 1224
    goto/16 :goto_f

    .line 1087
    :sswitch_6
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockState:I

    const/16 v3, 0x8

    if-nez v2, :cond_1

    .line 1088
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->varintReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;

    invoke-virtual {v2, v9, v10, v11, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;->readUnsignedVarint(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;ZZI)J

    move-result-wide v4

    long-to-int v2, v4

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockTrackNumber:I

    .line 1089
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->varintReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;->getLastLength()I

    move-result v2

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockTrackNumberLength:I

    .line 1090
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockDurationUs:J

    .line 1091
    iput v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockState:I

    .line 1092
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset()V

    .line 1095
    :cond_1
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->tracks:Landroid/util/SparseArray;

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockTrackNumber:I

    invoke-virtual {v2, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    .line 1098
    .local v2, "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;
    if-nez v2, :cond_2

    .line 1099
    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockTrackNumberLength:I

    sub-int v1, v8, v1

    invoke-interface {v9, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 1100
    iput v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockState:I

    .line 1101
    return-void

    .line 1104
    :cond_2
    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockState:I

    if-ne v4, v11, :cond_16

    .line 1106
    const/4 v4, 0x3

    invoke-direct {v0, v9, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->readScratch(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)V

    .line 1107
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    aget-byte v6, v6, v1

    and-int/lit8 v6, v6, 0x6

    shr-int/2addr v6, v11

    .line 1108
    .local v6, "lacing":I
    const/16 v12, 0xff

    if-nez v6, :cond_3

    .line 1109
    iput v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleCount:I

    .line 1110
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleSizes:[I

    invoke-static {v13, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->ensureArrayCapacity([II)[I

    move-result-object v13

    iput-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleSizes:[I

    .line 1111
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleSizes:[I

    iget v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockTrackNumberLength:I

    sub-int v14, v8, v14

    sub-int/2addr v14, v4

    aput v14, v13, v10

    move/from16 v17, v1

    move/from16 v19, v3

    move/from16 v18, v10

    move/from16 v16, v11

    goto/16 :goto_6

    .line 1114
    :cond_3
    const/4 v13, 0x4

    invoke-direct {v0, v9, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->readScratch(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)V

    .line 1115
    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v14, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    aget-byte v14, v14, v4

    and-int/2addr v14, v12

    add-int/2addr v14, v11

    iput v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleCount:I

    .line 1116
    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleSizes:[I

    iget v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleCount:I

    invoke-static {v14, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->ensureArrayCapacity([II)[I

    move-result-object v14

    iput-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleSizes:[I

    .line 1117
    if-ne v6, v1, :cond_4

    .line 1118
    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockTrackNumberLength:I

    sub-int v4, v8, v4

    sub-int/2addr v4, v13

    iget v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleCount:I

    div-int/2addr v4, v13

    .line 1120
    .local v4, "blockLacingSampleSize":I
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleSizes:[I

    iget v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleCount:I

    invoke-static {v13, v10, v14, v4}, Ljava/util/Arrays;->fill([IIII)V

    .line 1121
    .end local v4    # "blockLacingSampleSize":I
    move/from16 v17, v1

    move/from16 v19, v3

    move/from16 v18, v10

    move/from16 v16, v11

    goto/16 :goto_6

    :cond_4
    if-ne v6, v11, :cond_7

    .line 1122
    const/4 v4, 0x0

    .line 1123
    .local v4, "totalSamplesSize":I
    const/4 v13, 0x4

    .line 1124
    .local v13, "headerSize":I
    const/4 v14, 0x0

    .local v14, "sampleIndex":I
    :goto_0
    iget v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleCount:I

    sub-int/2addr v15, v11

    .line 1134
    move/from16 v16, v11

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleSizes:[I

    .line 1124
    if-ge v14, v15, :cond_6

    .line 1125
    aput v10, v11, v14

    .line 1128
    :cond_5
    add-int/lit8 v13, v13, 0x1

    invoke-direct {v0, v9, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->readScratch(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)V

    .line 1129
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v11, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    add-int/lit8 v15, v13, -0x1

    aget-byte v11, v11, v15

    and-int/2addr v11, v12

    .line 1130
    .local v11, "byteValue":I
    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleSizes:[I

    aget v17, v15, v14

    add-int v17, v17, v11

    aput v17, v15, v14

    .line 1131
    if-eq v11, v12, :cond_5

    .line 1132
    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleSizes:[I

    aget v15, v15, v14

    add-int/2addr v4, v15

    .line 1124
    .end local v11    # "byteValue":I
    add-int/lit8 v14, v14, 0x1

    move/from16 v11, v16

    goto :goto_0

    .line 1134
    .end local v14    # "sampleIndex":I
    :cond_6
    iget v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleCount:I

    add-int/lit8 v14, v14, -0x1

    iget v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockTrackNumberLength:I

    sub-int v15, v8, v15

    sub-int/2addr v15, v13

    sub-int/2addr v15, v4

    aput v15, v11, v14

    .line 1136
    .end local v4    # "totalSamplesSize":I
    .end local v13    # "headerSize":I
    move/from16 v17, v1

    move/from16 v19, v3

    move/from16 v18, v10

    goto/16 :goto_6

    :cond_7
    move/from16 v16, v11

    if-ne v6, v4, :cond_15

    .line 1137
    const/4 v4, 0x0

    .line 1138
    .restart local v4    # "totalSamplesSize":I
    const/4 v11, 0x4

    .line 1139
    .local v11, "headerSize":I
    const/4 v13, 0x0

    .local v13, "sampleIndex":I
    :goto_1
    iget v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleCount:I

    add-int/lit8 v14, v14, -0x1

    .line 1174
    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleSizes:[I

    .line 1139
    if-ge v13, v14, :cond_f

    .line 1140
    aput v10, v15, v13

    .line 1141
    add-int/lit8 v11, v11, 0x1

    invoke-direct {v0, v9, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->readScratch(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)V

    .line 1142
    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v14, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    add-int/lit8 v15, v11, -0x1

    aget-byte v14, v14, v15

    if-eqz v14, :cond_e

    .line 1145
    const-wide/16 v14, 0x0

    .line 1146
    .local v14, "readValue":J
    const/16 v17, 0x0

    move/from16 v18, v10

    move/from16 v10, v17

    .local v10, "i":I
    :goto_2
    if-ge v10, v3, :cond_a

    .line 1147
    rsub-int/lit8 v17, v10, 0x7

    shl-int v5, v16, v17

    .line 1148
    .local v5, "lengthMask":I
    move/from16 v17, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    add-int/lit8 v19, v11, -0x1

    aget-byte v1, v1, v19

    and-int/2addr v1, v5

    if-eqz v1, :cond_9

    .line 1149
    add-int/lit8 v1, v11, -0x1

    .line 1150
    .local v1, "readPosition":I
    add-int/2addr v11, v10

    .line 1151
    invoke-direct {v0, v9, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->readScratch(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)V

    .line 1152
    move/from16 v19, v3

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    add-int/lit8 v20, v1, 0x1

    .end local v1    # "readPosition":I
    .local v20, "readPosition":I
    aget-byte v1, v3, v1

    and-int/2addr v1, v12

    not-int v3, v5

    and-int/2addr v1, v3

    int-to-long v14, v1

    move/from16 v1, v20

    .line 1153
    .end local v20    # "readPosition":I
    .restart local v1    # "readPosition":I
    :goto_3
    if-ge v1, v11, :cond_8

    .line 1154
    shl-long v14, v14, v19

    .line 1155
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    add-int/lit8 v20, v1, 0x1

    .end local v1    # "readPosition":I
    .restart local v20    # "readPosition":I
    aget-byte v1, v3, v1

    and-int/2addr v1, v12

    move/from16 v21, v13

    .end local v13    # "sampleIndex":I
    .local v21, "sampleIndex":I
    int-to-long v12, v1

    or-long/2addr v14, v12

    move/from16 v13, v21

    const/16 v12, 0xff

    move/from16 v1, v20

    goto :goto_3

    .line 1158
    .end local v20    # "readPosition":I
    .end local v21    # "sampleIndex":I
    .restart local v1    # "readPosition":I
    .restart local v13    # "sampleIndex":I
    :cond_8
    move/from16 v21, v13

    .end local v13    # "sampleIndex":I
    .restart local v21    # "sampleIndex":I
    if-lez v21, :cond_b

    .line 1159
    mul-int/lit8 v12, v10, 0x7

    add-int/lit8 v12, v12, 0x6

    const-wide/16 v22, 0x1

    shl-long v12, v22, v12

    sub-long v12, v12, v22

    sub-long/2addr v14, v12

    goto :goto_4

    .line 1148
    .end local v1    # "readPosition":I
    .end local v21    # "sampleIndex":I
    .restart local v13    # "sampleIndex":I
    :cond_9
    move/from16 v19, v3

    move/from16 v21, v13

    .line 1146
    .end local v5    # "lengthMask":I
    .end local v13    # "sampleIndex":I
    .restart local v21    # "sampleIndex":I
    add-int/lit8 v10, v10, 0x1

    move/from16 v1, v17

    const/16 v12, 0xff

    goto :goto_2

    .end local v21    # "sampleIndex":I
    .restart local v13    # "sampleIndex":I
    :cond_a
    move/from16 v17, v1

    move/from16 v19, v3

    move/from16 v21, v13

    .line 1164
    .end local v10    # "i":I
    .end local v13    # "sampleIndex":I
    .restart local v21    # "sampleIndex":I
    :cond_b
    :goto_4
    const-wide/32 v12, -0x80000000

    cmp-long v1, v14, v12

    if-ltz v1, :cond_d

    const-wide/32 v12, 0x7fffffff

    cmp-long v1, v14, v12

    if-gtz v1, :cond_d

    .line 1167
    long-to-int v1, v14

    .line 1168
    .local v1, "intReadValue":I
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleSizes:[I

    .line 1169
    if-nez v21, :cond_c

    .line 1170
    move v10, v1

    goto :goto_5

    .line 1171
    :cond_c
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleSizes:[I

    add-int/lit8 v13, v21, -0x1

    aget v10, v10, v13

    add-int/2addr v10, v1

    :goto_5
    aput v10, v5, v21

    .line 1172
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleSizes:[I

    aget v5, v5, v21

    add-int/2addr v4, v5

    .line 1139
    .end local v1    # "intReadValue":I
    .end local v14    # "readValue":J
    add-int/lit8 v13, v21, 0x1

    move/from16 v1, v17

    move/from16 v10, v18

    move/from16 v3, v19

    const/16 v12, 0xff

    .end local v21    # "sampleIndex":I
    .restart local v13    # "sampleIndex":I
    goto/16 :goto_1

    .line 1165
    .end local v13    # "sampleIndex":I
    .restart local v14    # "readValue":J
    .restart local v21    # "sampleIndex":I
    :cond_d
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v3, "EBML lacing sample size out of range."

    invoke-direct {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1143
    .end local v14    # "readValue":J
    .end local v21    # "sampleIndex":I
    .restart local v13    # "sampleIndex":I
    :cond_e
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v3, "No valid varint length mask found"

    invoke-direct {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1139
    :cond_f
    move/from16 v17, v1

    move/from16 v19, v3

    move/from16 v18, v10

    move/from16 v21, v13

    .line 1174
    .end local v13    # "sampleIndex":I
    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleCount:I

    add-int/lit8 v1, v1, -0x1

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockTrackNumberLength:I

    sub-int v5, v8, v5

    sub-int/2addr v5, v11

    sub-int/2addr v5, v4

    aput v5, v15, v1

    .line 1176
    .end local v4    # "totalSamplesSize":I
    .end local v11    # "headerSize":I
    nop

    .line 1182
    :goto_6
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    aget-byte v1, v1, v18

    shl-int/lit8 v1, v1, 0x8

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    aget-byte v4, v4, v16

    const/16 v3, 0xff

    and-int/2addr v3, v4

    or-int/2addr v1, v3

    .line 1183
    .local v1, "timecode":I
    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->clusterTimecodeUs:J

    int-to-long v10, v1

    invoke-direct {v0, v10, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scaleTimecodeToUs(J)J

    move-result-wide v10

    add-long/2addr v3, v10

    iput-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockTimeUs:J

    .line 1184
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    aget-byte v3, v3, v17

    and-int/lit8 v3, v3, 0x8

    move/from16 v4, v19

    if-ne v3, v4, :cond_10

    move/from16 v3, v16

    goto :goto_7

    :cond_10
    move/from16 v3, v18

    .line 1185
    .local v3, "isInvisible":Z
    :goto_7
    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->type:I

    move/from16 v5, v17

    if-eq v4, v5, :cond_12

    const/16 v4, 0xa3

    if-ne v7, v4, :cond_11

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    aget-byte v4, v4, v5

    const/16 v5, 0x80

    and-int/2addr v4, v5

    if-ne v4, v5, :cond_11

    goto :goto_8

    :cond_11
    move/from16 v4, v18

    goto :goto_9

    :cond_12
    :goto_8
    move/from16 v4, v16

    .line 1187
    .local v4, "isKeyframe":Z
    :goto_9
    if-eqz v4, :cond_13

    move/from16 v5, v16

    goto :goto_a

    :cond_13
    move/from16 v5, v18

    .line 1188
    :goto_a
    if-eqz v3, :cond_14

    const/high16 v10, -0x80000000

    goto :goto_b

    :cond_14
    move/from16 v10, v18

    :goto_b
    or-int/2addr v5, v10

    iput v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockFlags:I

    .line 1189
    const/4 v5, 0x2

    iput v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockState:I

    .line 1190
    move/from16 v5, v18

    iput v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleIndex:I

    goto :goto_c

    .line 1178
    .end local v1    # "timecode":I
    .end local v3    # "isInvisible":Z
    .end local v4    # "isKeyframe":Z
    :cond_15
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unexpected lacing value: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1104
    .end local v6    # "lacing":I
    :cond_16
    move/from16 v16, v11

    .line 1193
    :goto_c
    const/16 v4, 0xa3

    if-ne v7, v4, :cond_18

    .line 1196
    :goto_d
    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleIndex:I

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleCount:I

    if-ge v1, v3, :cond_17

    .line 1197
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleSizes:[I

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleIndex:I

    aget v1, v1, v3

    invoke-direct {v0, v9, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->writeSampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;I)I

    move-result v5

    .line 1198
    .local v5, "sampleSize":I
    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockTimeUs:J

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleIndex:I

    iget v6, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->defaultSampleDurationNs:I

    mul-int/2addr v1, v6

    div-int/lit16 v1, v1, 0x3e8

    int-to-long v10, v1

    add-long/2addr v3, v10

    .line 1200
    .local v3, "sampleTimeUs":J
    move-object v1, v2

    move-wide v2, v3

    .end local v3    # "sampleTimeUs":J
    .local v1, "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;
    .local v2, "sampleTimeUs":J
    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockFlags:I

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->commitSampleToOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;JIII)V

    .line 1201
    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleIndex:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleIndex:I

    .line 1202
    .end local v2    # "sampleTimeUs":J
    .end local v5    # "sampleSize":I
    move-object v2, v1

    goto :goto_d

    .line 1203
    .end local v1    # "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;
    .local v2, "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;
    :cond_17
    move-object v1, v2

    .end local v2    # "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;
    .restart local v1    # "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;
    const/4 v5, 0x0

    iput v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockState:I

    goto :goto_f

    .line 1193
    .end local v1    # "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;
    .restart local v2    # "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;
    :cond_18
    move-object v1, v2

    .line 1210
    .end local v2    # "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;
    .restart local v1    # "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;
    :goto_e
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleIndex:I

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleCount:I

    if-ge v2, v3, :cond_19

    .line 1211
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleSizes:[I

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleIndex:I

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleSizes:[I

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleIndex:I

    aget v4, v4, v5

    .line 1212
    invoke-direct {v0, v9, v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->writeSampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;I)I

    move-result v4

    aput v4, v2, v3

    .line 1213
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleIndex:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleIndex:I

    goto :goto_e

    .line 1228
    .end local v1    # "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;
    :cond_19
    :goto_f
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0xa1 -> :sswitch_6
        0xa3 -> :sswitch_6
        0xa5 -> :sswitch_5
        0x4255 -> :sswitch_4
        0x47e2 -> :sswitch_3
        0x53ab -> :sswitch_2
        0x63a2 -> :sswitch_1
        0x7672 -> :sswitch_0
    .end sparse-switch
.end method

.method protected endMasterElement(I)V
    .locals 10
    .param p1, "id"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 654
    const/4 v0, 0x0

    const/4 v1, 0x1

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_3

    .line 673
    :sswitch_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sentSeekMap:Z

    if-nez v0, :cond_a

    .line 674
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->buildSeekMap()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    move-result-object v2

    invoke-interface {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V

    .line 675
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sentSeekMap:Z

    goto/16 :goto_3

    .line 727
    :sswitch_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->tracks:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 730
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->endTracks()V

    .line 731
    goto/16 :goto_3

    .line 728
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v1, "No valid tracks were found"

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 656
    :sswitch_2
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->timecodeScale:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    .line 658
    const-wide/32 v0, 0xf4240

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->timecodeScale:J

    .line 660
    :cond_1
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->durationTimecode:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_a

    .line 661
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->durationTimecode:J

    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scaleTimecodeToUs(J)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->durationUs:J

    goto/16 :goto_3

    .line 715
    :sswitch_3
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iget-boolean v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->hasContentEncryption:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->sampleStrippedBytes:[B

    if-nez v0, :cond_2

    goto/16 :goto_3

    .line 716
    :cond_2
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v1, "Combining encryption and compression is not supported"

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 706
    :sswitch_4
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iget-boolean v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->hasContentEncryption:Z

    if-eqz v2, :cond_a

    .line 707
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->cryptoData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    if-eqz v2, :cond_3

    .line 710
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    new-array v1, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->UUID_NIL:Ljava/util/UUID;

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->cryptoData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;->encryptionKey:[B

    const-string/jumbo v7, "video/webm"

    invoke-direct {v4, v5, v7, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;[B)V

    aput-object v4, v1, v0

    invoke-direct {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V

    iput-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    goto/16 :goto_3

    .line 708
    :cond_3
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v1, "Encrypted Track found but ContentEncKeyID was not found"

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 665
    :sswitch_5
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekEntryId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_4

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekEntryPosition:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_4

    .line 668
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekEntryId:I

    const v1, 0x1c53bb6b

    if-ne v0, v1, :cond_a

    .line 669
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekEntryPosition:J

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cuesContentPosition:J

    goto/16 :goto_3

    .line 666
    :cond_4
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v1, "Mandatory element SeekID or SeekPosition not found"

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 720
    :sswitch_6
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecId:Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->isCodecSupported(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 721
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->number:I

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->initializeOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;I)V

    .line 722
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->tracks:Landroid/util/SparseArray;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->number:I

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 724
    :cond_5
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    .line 725
    goto :goto_3

    .line 681
    :sswitch_7
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockState:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_6

    .line 683
    return-void

    .line 686
    :cond_6
    const/4 v1, 0x0

    .line 687
    .local v1, "sampleOffset":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleCount:I

    if-ge v2, v3, :cond_7

    .line 688
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleSizes:[I

    aget v3, v3, v2

    add-int/2addr v1, v3

    .line 687
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 690
    .end local v2    # "i":I
    :cond_7
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->tracks:Landroid/util/SparseArray;

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockTrackNumber:I

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    .line 691
    .local v4, "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_1
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleCount:I

    if-ge v2, v3, :cond_9

    .line 692
    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockTimeUs:J

    iget v3, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->defaultSampleDurationNs:I

    mul-int/2addr v3, v2

    div-int/lit16 v3, v3, 0x3e8

    int-to-long v7, v3

    add-long/2addr v5, v7

    .line 693
    .local v5, "sampleTimeUs":J
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockFlags:I

    .line 694
    .local v3, "sampleFlags":I
    if-nez v2, :cond_8

    iget-boolean v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockHasReferenceBlock:Z

    if-nez v7, :cond_8

    .line 697
    or-int/lit8 v3, v3, 0x1

    move v7, v3

    goto :goto_2

    .line 699
    :cond_8
    move v7, v3

    .end local v3    # "sampleFlags":I
    .local v7, "sampleFlags":I
    :goto_2
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockSampleSizes:[I

    aget v8, v3, v2

    .line 700
    .local v8, "sampleSize":I
    sub-int v9, v1, v8

    .line 701
    .end local v1    # "sampleOffset":I
    .local v9, "sampleOffset":I
    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->commitSampleToOutput(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;JIII)V

    .line 691
    .end local v5    # "sampleTimeUs":J
    .end local v7    # "sampleFlags":I
    .end local v8    # "sampleSize":I
    add-int/lit8 v2, v2, 0x1

    move v1, v9

    goto :goto_1

    .line 703
    .end local v2    # "i":I
    .end local v9    # "sampleOffset":I
    .restart local v1    # "sampleOffset":I
    :cond_9
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockState:I

    .line 704
    nop

    .line 735
    .end local v1    # "sampleOffset":I
    .end local v4    # "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;
    :cond_a
    :goto_3
    return-void

    :sswitch_data_0
    .sparse-switch
        0xa0 -> :sswitch_7
        0xae -> :sswitch_6
        0x4dbb -> :sswitch_5
        0x6240 -> :sswitch_4
        0x6d80 -> :sswitch_3
        0x1549a966 -> :sswitch_2
        0x1654ae6b -> :sswitch_1
        0x1c53bb6b -> :sswitch_0
    .end sparse-switch
.end method

.method protected floatElement(ID)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "value"    # D
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 967
    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 1011
    :sswitch_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    double-to-float v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionPoseRoll:F

    .line 1012
    goto :goto_0

    .line 1008
    :sswitch_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    double-to-float v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionPosePitch:F

    .line 1009
    goto :goto_0

    .line 1005
    :sswitch_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    double-to-float v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionPoseYaw:F

    .line 1006
    goto :goto_0

    .line 1002
    :sswitch_3
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    double-to-float v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->minMasteringLuminance:F

    .line 1003
    goto :goto_0

    .line 999
    :sswitch_4
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    double-to-float v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->maxMasteringLuminance:F

    .line 1000
    goto :goto_0

    .line 996
    :sswitch_5
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    double-to-float v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->whitePointChromaticityY:F

    .line 997
    goto :goto_0

    .line 993
    :sswitch_6
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    double-to-float v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->whitePointChromaticityX:F

    .line 994
    goto :goto_0

    .line 990
    :sswitch_7
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    double-to-float v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryBChromaticityY:F

    .line 991
    goto :goto_0

    .line 987
    :sswitch_8
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    double-to-float v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryBChromaticityX:F

    .line 988
    goto :goto_0

    .line 984
    :sswitch_9
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    double-to-float v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryGChromaticityY:F

    .line 985
    goto :goto_0

    .line 981
    :sswitch_a
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    double-to-float v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryGChromaticityX:F

    .line 982
    goto :goto_0

    .line 978
    :sswitch_b
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    double-to-float v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryRChromaticityY:F

    .line 979
    goto :goto_0

    .line 975
    :sswitch_c
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    double-to-float v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->primaryRChromaticityX:F

    .line 976
    goto :goto_0

    .line 969
    :sswitch_d
    double-to-long v0, p2

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->durationTimecode:J

    .line 970
    goto :goto_0

    .line 972
    :sswitch_e
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    double-to-int v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->sampleRate:I

    .line 973
    nop

    .line 1016
    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0xb5 -> :sswitch_e
        0x4489 -> :sswitch_d
        0x55d1 -> :sswitch_c
        0x55d2 -> :sswitch_b
        0x55d3 -> :sswitch_a
        0x55d4 -> :sswitch_9
        0x55d5 -> :sswitch_8
        0x55d6 -> :sswitch_7
        0x55d7 -> :sswitch_6
        0x55d8 -> :sswitch_5
        0x55d9 -> :sswitch_4
        0x55da -> :sswitch_3
        0x7673 -> :sswitch_2
        0x7674 -> :sswitch_1
        0x7675 -> :sswitch_0
    .end sparse-switch
.end method

.method protected getElementType(I)I
    .locals 1
    .param p1, "id"    # I

    .line 476
    sparse-switch p1, :sswitch_data_0

    .line 571
    const/4 v0, 0x0

    return v0

    .line 569
    :sswitch_0
    const/4 v0, 0x5

    return v0

    .line 553
    :sswitch_1
    const/4 v0, 0x4

    return v0

    .line 501
    :sswitch_2
    const/4 v0, 0x1

    return v0

    .line 544
    :sswitch_3
    const/4 v0, 0x3

    return v0

    .line 539
    :sswitch_4
    const/4 v0, 0x2

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x83 -> :sswitch_4
        0x86 -> :sswitch_3
        0x88 -> :sswitch_4
        0x9b -> :sswitch_4
        0x9f -> :sswitch_4
        0xa0 -> :sswitch_2
        0xa1 -> :sswitch_1
        0xa3 -> :sswitch_1
        0xa5 -> :sswitch_1
        0xa6 -> :sswitch_2
        0xae -> :sswitch_2
        0xb0 -> :sswitch_4
        0xb3 -> :sswitch_4
        0xb5 -> :sswitch_0
        0xb7 -> :sswitch_2
        0xba -> :sswitch_4
        0xbb -> :sswitch_2
        0xd7 -> :sswitch_4
        0xe0 -> :sswitch_2
        0xe1 -> :sswitch_2
        0xe7 -> :sswitch_4
        0xee -> :sswitch_4
        0xf1 -> :sswitch_4
        0xfb -> :sswitch_4
        0x4254 -> :sswitch_4
        0x4255 -> :sswitch_1
        0x4282 -> :sswitch_3
        0x4285 -> :sswitch_4
        0x42f7 -> :sswitch_4
        0x4489 -> :sswitch_0
        0x47e1 -> :sswitch_4
        0x47e2 -> :sswitch_1
        0x47e7 -> :sswitch_2
        0x47e8 -> :sswitch_4
        0x4dbb -> :sswitch_2
        0x5031 -> :sswitch_4
        0x5032 -> :sswitch_4
        0x5034 -> :sswitch_2
        0x5035 -> :sswitch_2
        0x536e -> :sswitch_3
        0x53ab -> :sswitch_1
        0x53ac -> :sswitch_4
        0x53b8 -> :sswitch_4
        0x54b0 -> :sswitch_4
        0x54b2 -> :sswitch_4
        0x54ba -> :sswitch_4
        0x55aa -> :sswitch_4
        0x55b0 -> :sswitch_2
        0x55b9 -> :sswitch_4
        0x55ba -> :sswitch_4
        0x55bb -> :sswitch_4
        0x55bc -> :sswitch_4
        0x55bd -> :sswitch_4
        0x55d0 -> :sswitch_2
        0x55d1 -> :sswitch_0
        0x55d2 -> :sswitch_0
        0x55d3 -> :sswitch_0
        0x55d4 -> :sswitch_0
        0x55d5 -> :sswitch_0
        0x55d6 -> :sswitch_0
        0x55d7 -> :sswitch_0
        0x55d8 -> :sswitch_0
        0x55d9 -> :sswitch_0
        0x55da -> :sswitch_0
        0x55ee -> :sswitch_4
        0x56aa -> :sswitch_4
        0x56bb -> :sswitch_4
        0x6240 -> :sswitch_2
        0x6264 -> :sswitch_4
        0x63a2 -> :sswitch_1
        0x6d80 -> :sswitch_2
        0x75a1 -> :sswitch_2
        0x7670 -> :sswitch_2
        0x7671 -> :sswitch_4
        0x7672 -> :sswitch_1
        0x7673 -> :sswitch_0
        0x7674 -> :sswitch_0
        0x7675 -> :sswitch_0
        0x22b59c -> :sswitch_3
        0x23e383 -> :sswitch_4
        0x2ad7b1 -> :sswitch_4
        0x114d9b74 -> :sswitch_2
        0x1549a966 -> :sswitch_2
        0x1654ae6b -> :sswitch_2
        0x18538067 -> :sswitch_2
        0x1a45dfa3 -> :sswitch_2
        0x1c53bb6b -> :sswitch_2
        0x1f43b675 -> :sswitch_2
    .end sparse-switch
.end method

.method protected handleBlockAdditionalData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)V
    .locals 2
    .param p1, "track"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;
    .param p2, "blockAdditionalId"    # I
    .param p3, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p4, "contentSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1233
    const/4 v0, 0x4

    if-ne p2, v0, :cond_0

    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecId:Ljava/lang/String;

    .line 1234
    const-string v1, "V_VP9"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1235
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockAdditionalData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 1236
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockAdditionalData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v1, 0x0

    invoke-interface {p3, v0, v1, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    goto :goto_0

    .line 1239
    :cond_0
    invoke-interface {p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 1241
    :goto_0
    return-void
.end method

.method public final init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;)V
    .locals 0
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 427
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 428
    return-void
.end method

.method protected integerElement(IJ)V
    .locals 8
    .param p1, "id"    # I
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 744
    const/4 v0, 0x6

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x0

    const-wide/16 v4, 0x1

    const-string v6, " not supported"

    const/4 v7, 0x1

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_0

    .line 763
    :sswitch_0
    iput-wide p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->timecodeScale:J

    .line 764
    goto/16 :goto_0

    .line 793
    :sswitch_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    long-to-int v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->defaultSampleDurationNs:I

    .line 794
    goto/16 :goto_0

    .line 935
    :sswitch_2
    long-to-int v0, p2

    packed-switch v0, :pswitch_data_0

    .line 949
    goto/16 :goto_0

    .line 946
    :pswitch_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionType:I

    .line 947
    goto/16 :goto_0

    .line 943
    :pswitch_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionType:I

    .line 944
    goto/16 :goto_0

    .line 940
    :pswitch_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionType:I

    .line 941
    goto/16 :goto_0

    .line 937
    :pswitch_3
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->projectionType:I

    .line 938
    goto/16 :goto_0

    .line 808
    :sswitch_3
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    long-to-int v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->audioBitDepth:I

    .line 809
    goto/16 :goto_0

    .line 802
    :sswitch_4
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput-wide p2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->seekPreRollNs:J

    .line 803
    goto/16 :goto_0

    .line 799
    :sswitch_5
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput-wide p2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecDelayNs:J

    .line 800
    goto/16 :goto_0

    .line 796
    :sswitch_6
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    long-to-int v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->maxBlockAdditionId:I

    .line 797
    goto/16 :goto_0

    .line 932
    :sswitch_7
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    long-to-int v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->maxFrameAverageLuminance:I

    .line 933
    goto/16 :goto_0

    .line 929
    :sswitch_8
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    long-to-int v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->maxContentLuminance:I

    .line 930
    goto/16 :goto_0

    .line 881
    :sswitch_9
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput-boolean v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->hasColorInfo:Z

    .line 882
    long-to-int v1, p2

    packed-switch v1, :pswitch_data_1

    .line 896
    :pswitch_4
    goto/16 :goto_0

    .line 893
    :pswitch_5
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->colorSpace:I

    .line 894
    goto/16 :goto_0

    .line 890
    :pswitch_6
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->colorSpace:I

    .line 891
    goto/16 :goto_0

    .line 884
    :pswitch_7
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->colorSpace:I

    .line 885
    goto/16 :goto_0

    .line 900
    :sswitch_a
    long-to-int v2, p2

    sparse-switch v2, :sswitch_data_1

    .line 913
    goto/16 :goto_0

    .line 910
    :sswitch_b
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    const/4 v1, 0x7

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->colorTransfer:I

    .line 911
    goto/16 :goto_0

    .line 907
    :sswitch_c
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->colorTransfer:I

    .line 908
    goto/16 :goto_0

    .line 904
    :sswitch_d
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->colorTransfer:I

    .line 905
    goto/16 :goto_0

    .line 917
    :sswitch_e
    long-to-int v0, p2

    packed-switch v0, :pswitch_data_2

    .line 925
    goto/16 :goto_0

    .line 922
    :pswitch_8
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->colorRange:I

    .line 923
    goto/16 :goto_0

    .line 919
    :pswitch_9
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->colorRange:I

    .line 920
    goto/16 :goto_0

    .line 787
    :sswitch_f
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    cmp-long v1, p2, v4

    if-nez v1, :cond_0

    move v3, v7

    :cond_0
    iput-boolean v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->flagForced:Z

    .line 788
    goto/16 :goto_0

    .line 775
    :sswitch_10
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    long-to-int v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->displayHeight:I

    .line 776
    goto/16 :goto_0

    .line 778
    :sswitch_11
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    long-to-int v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->displayUnit:I

    .line 779
    goto/16 :goto_0

    .line 772
    :sswitch_12
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    long-to-int v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->displayWidth:I

    .line 773
    goto/16 :goto_0

    .line 862
    :sswitch_13
    long-to-int v0, p2

    .line 863
    .local v0, "layout":I
    sparse-switch v0, :sswitch_data_2

    .line 877
    goto/16 :goto_0

    .line 874
    :sswitch_14
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput v1, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->stereoMode:I

    .line 875
    goto/16 :goto_0

    .line 871
    :sswitch_15
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->stereoMode:I

    .line 872
    goto/16 :goto_0

    .line 868
    :sswitch_16
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->stereoMode:I

    .line 869
    goto/16 :goto_0

    .line 865
    :sswitch_17
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->stereoMode:I

    .line 866
    goto/16 :goto_0

    .line 760
    .end local v0    # "layout":I
    :sswitch_18
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->segmentContentPosition:J

    add-long/2addr v0, p2

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekEntryPosition:J

    .line 761
    goto/16 :goto_0

    .line 821
    :sswitch_19
    cmp-long v0, p2, v4

    if-nez v0, :cond_1

    goto/16 :goto_0

    .line 822
    :cond_1
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ContentEncodingScope "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 815
    :sswitch_1a
    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-nez v0, :cond_2

    goto/16 :goto_0

    .line 816
    :cond_2
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ContentEncodingOrder "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 839
    :sswitch_1b
    cmp-long v0, p2, v4

    if-nez v0, :cond_3

    goto/16 :goto_0

    .line 840
    :cond_3
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AESSettingsCipherMode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 833
    :sswitch_1c
    const-wide/16 v0, 0x5

    cmp-long v0, p2, v0

    if-nez v0, :cond_4

    goto/16 :goto_0

    .line 834
    :cond_4
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ContentEncAlgo "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 747
    :sswitch_1d
    cmp-long v0, p2, v4

    if-nez v0, :cond_5

    goto/16 :goto_0

    .line 748
    :cond_5
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "EBMLReadVersion "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 753
    :sswitch_1e
    cmp-long v0, p2, v4

    if-ltz v0, :cond_6

    const-wide/16 v0, 0x2

    cmp-long v0, p2, v0

    if-gtz v0, :cond_6

    goto/16 :goto_0

    .line 754
    :cond_6
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DocTypeReadVersion "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 827
    :sswitch_1f
    const-wide/16 v0, 0x3

    cmp-long v0, p2, v0

    if-nez v0, :cond_7

    goto/16 :goto_0

    .line 828
    :cond_7
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ContentCompAlgo "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 811
    :sswitch_20
    iput-boolean v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockHasReferenceBlock:Z

    .line 812
    goto :goto_0

    .line 847
    :sswitch_21
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seenClusterPositionForCurrentCuePoint:Z

    if-nez v0, :cond_9

    .line 851
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cueClusterPositions:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    invoke-virtual {v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;->add(J)V

    .line 852
    iput-boolean v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seenClusterPositionForCurrentCuePoint:Z

    goto :goto_0

    .line 953
    :sswitch_22
    long-to-int v0, p2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockAdditionalId:I

    .line 954
    goto :goto_0

    .line 856
    :sswitch_23
    invoke-direct {p0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scaleTimecodeToUs(J)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->clusterTimecodeUs:J

    .line 857
    goto :goto_0

    .line 781
    :sswitch_24
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    long-to-int v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->number:I

    .line 782
    goto :goto_0

    .line 769
    :sswitch_25
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    long-to-int v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->height:I

    .line 770
    goto :goto_0

    .line 844
    :sswitch_26
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cueTimesUs:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    invoke-direct {p0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scaleTimecodeToUs(J)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;->add(J)V

    .line 845
    goto :goto_0

    .line 766
    :sswitch_27
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    long-to-int v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->width:I

    .line 767
    goto :goto_0

    .line 805
    :sswitch_28
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    long-to-int v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->channelCount:I

    .line 806
    goto :goto_0

    .line 859
    :sswitch_29
    invoke-direct {p0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->scaleTimecodeToUs(J)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockDurationUs:J

    .line 860
    goto :goto_0

    .line 784
    :sswitch_2a
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    cmp-long v1, p2, v4

    if-nez v1, :cond_8

    move v3, v7

    :cond_8
    iput-boolean v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->flagDefault:Z

    .line 785
    goto :goto_0

    .line 790
    :sswitch_2b
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    long-to-int v1, p2

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->type:I

    .line 791
    nop

    .line 958
    :cond_9
    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x83 -> :sswitch_2b
        0x88 -> :sswitch_2a
        0x9b -> :sswitch_29
        0x9f -> :sswitch_28
        0xb0 -> :sswitch_27
        0xb3 -> :sswitch_26
        0xba -> :sswitch_25
        0xd7 -> :sswitch_24
        0xe7 -> :sswitch_23
        0xee -> :sswitch_22
        0xf1 -> :sswitch_21
        0xfb -> :sswitch_20
        0x4254 -> :sswitch_1f
        0x4285 -> :sswitch_1e
        0x42f7 -> :sswitch_1d
        0x47e1 -> :sswitch_1c
        0x47e8 -> :sswitch_1b
        0x5031 -> :sswitch_1a
        0x5032 -> :sswitch_19
        0x53ac -> :sswitch_18
        0x53b8 -> :sswitch_13
        0x54b0 -> :sswitch_12
        0x54b2 -> :sswitch_11
        0x54ba -> :sswitch_10
        0x55aa -> :sswitch_f
        0x55b9 -> :sswitch_e
        0x55ba -> :sswitch_a
        0x55bb -> :sswitch_9
        0x55bc -> :sswitch_8
        0x55bd -> :sswitch_7
        0x55ee -> :sswitch_6
        0x56aa -> :sswitch_5
        0x56bb -> :sswitch_4
        0x6264 -> :sswitch_3
        0x7671 -> :sswitch_2
        0x23e383 -> :sswitch_1
        0x2ad7b1 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_7
        :pswitch_4
        :pswitch_4
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_4
        :pswitch_5
    .end packed-switch

    :sswitch_data_1
    .sparse-switch
        0x1 -> :sswitch_d
        0x6 -> :sswitch_d
        0x7 -> :sswitch_d
        0x10 -> :sswitch_c
        0x12 -> :sswitch_b
    .end sparse-switch

    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
    .end packed-switch

    :sswitch_data_2
    .sparse-switch
        0x0 -> :sswitch_17
        0x1 -> :sswitch_16
        0x3 -> :sswitch_15
        0xf -> :sswitch_14
    .end sparse-switch
.end method

.method protected isLevel1Element(I)Z
    .locals 1
    .param p1, "id"    # I

    .line 582
    const v0, 0x1549a966

    if-eq p1, v0, :cond_1

    const v0, 0x1f43b675

    if-eq p1, v0, :cond_1

    const v0, 0x1c53bb6b

    if-eq p1, v0, :cond_1

    const v0, 0x1654ae6b

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public final read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 4
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "seekPosition"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 451
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->haveOutputSample:Z

    .line 452
    const/4 v1, 0x1

    .line 453
    .local v1, "continueReading":Z
    :cond_0
    if-eqz v1, :cond_1

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->haveOutputSample:Z

    if-nez v2, :cond_1

    .line 454
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlReader;

    invoke-interface {v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlReader;->read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v1

    .line 455
    if-eqz v1, :cond_0

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v2

    invoke-direct {p0, p2, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->maybeSeekForCues(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;J)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 456
    const/4 v0, 0x1

    return v0

    .line 459
    :cond_1
    if-nez v1, :cond_3

    .line 460
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->tracks:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 461
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->tracks:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->outputPendingSampleMetadata()V

    .line 460
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 463
    .end local v0    # "i":I
    :cond_2
    const/4 v0, -0x1

    return v0

    .line 465
    :cond_3
    return v0
.end method

.method public final release()V
    .locals 0

    .line 446
    return-void
.end method

.method public seek(JJ)V
    .locals 2
    .param p1, "position"    # J
    .param p3, "timeUs"    # J

    .line 433
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->clusterTimecodeUs:J

    .line 434
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockState:I

    .line 435
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlReader;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/EbmlReader;->reset()V

    .line 436
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->varintReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/VarintReader;->reset()V

    .line 437
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->resetWriteSampleData()V

    .line 438
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->tracks:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 439
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->tracks:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->reset()V

    .line 438
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 441
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public final sniff(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z
    .locals 1
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 422
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/Sniffer;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/Sniffer;-><init>()V

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/Sniffer;->sniff(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v0

    return v0
.end method

.method protected startMasterElement(IJJ)V
    .locals 6
    .param p1, "id"    # I
    .param p2, "contentPosition"    # J
    .param p4, "contentSize"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 593
    const/4 v0, 0x0

    const-wide/16 v1, -0x1

    const/4 v3, 0x1

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_1

    .line 614
    :sswitch_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sentSeekMap:Z

    if-nez v0, :cond_3

    .line 616
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekForCuesEnabled:Z

    if-eqz v0, :cond_0

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cuesContentPosition:J

    cmp-long v0, v4, v1

    if-eqz v0, :cond_0

    .line 618
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekForCues:Z

    goto :goto_1

    .line 622
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$Unseekable;

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->durationUs:J

    invoke-direct {v1, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$Unseekable;-><init>(J)V

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V

    .line 623
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->sentSeekMap:Z

    goto :goto_1

    .line 607
    :sswitch_1
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cueTimesUs:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    .line 608
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->cueClusterPositions:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    .line 609
    goto :goto_1

    .line 595
    :sswitch_2
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->segmentContentPosition:J

    cmp-long v0, v3, v1

    if-eqz v0, :cond_2

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->segmentContentPosition:J

    cmp-long v0, v0, p2

    if-nez v0, :cond_1

    goto :goto_0

    .line 597
    :cond_1
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v1, "Multiple Segment elements not supported"

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 599
    :cond_2
    :goto_0
    iput-wide p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->segmentContentPosition:J

    .line 600
    iput-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->segmentContentSize:J

    .line 601
    goto :goto_1

    .line 632
    :sswitch_3
    goto :goto_1

    .line 640
    :sswitch_4
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput-boolean v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->hasColorInfo:Z

    .line 641
    goto :goto_1

    .line 634
    :sswitch_5
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput-boolean v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->hasContentEncryption:Z

    .line 635
    goto :goto_1

    .line 603
    :sswitch_6
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekEntryId:I

    .line 604
    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seekEntryPosition:J

    .line 605
    goto :goto_1

    .line 611
    :sswitch_7
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->seenClusterPositionForCurrentCuePoint:Z

    .line 612
    goto :goto_1

    .line 637
    :sswitch_8
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$1;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    .line 638
    goto :goto_1

    .line 628
    :sswitch_9
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->blockHasReferenceBlock:Z

    .line 629
    nop

    .line 645
    :cond_3
    :goto_1
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0xa0 -> :sswitch_9
        0xae -> :sswitch_8
        0xbb -> :sswitch_7
        0x4dbb -> :sswitch_6
        0x5035 -> :sswitch_5
        0x55d0 -> :sswitch_4
        0x6240 -> :sswitch_3
        0x18538067 -> :sswitch_2
        0x1c53bb6b -> :sswitch_1
        0x1f43b675 -> :sswitch_0
    .end sparse-switch
.end method

.method protected stringElement(ILjava/lang/String;)V
    .locals 3
    .param p1, "id"    # I
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 1025
    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 1039
    :sswitch_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    invoke-static {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->access$202(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;Ljava/lang/String;)Ljava/lang/String;

    .line 1040
    goto :goto_0

    .line 1033
    :sswitch_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput-object p2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->name:Ljava/lang/String;

    .line 1034
    goto :goto_0

    .line 1028
    :sswitch_2
    const-string/jumbo v0, "webm"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "matroska"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1029
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DocType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " not supported"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1036
    :sswitch_3
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;->currentTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;

    iput-object p2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor$Track;->codecId:Ljava/lang/String;

    .line 1037
    nop

    .line 1044
    :cond_1
    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x86 -> :sswitch_3
        0x4282 -> :sswitch_2
        0x536e -> :sswitch_1
        0x22b59c -> :sswitch_0
    .end sparse-switch
.end method
