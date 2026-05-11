.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;
.super Ljava/lang/Object;
.source "FragmentedMp4Extractor.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$MetadataSampleInfo;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$Flags;
    }
.end annotation


# static fields
.field private static final EMSG_FORMAT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field public static final FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

.field public static final FLAG_ENABLE_EMSG_TRACK:I = 0x4

.field private static final FLAG_SIDELOADED:I = 0x8

.field public static final FLAG_WORKAROUND_EVERY_VIDEO_FRAME_IS_SYNC_FRAME:I = 0x1

.field public static final FLAG_WORKAROUND_IGNORE_EDIT_LISTS:I = 0x10

.field public static final FLAG_WORKAROUND_IGNORE_TFDT_BOX:I = 0x2

.field private static final PIFF_SAMPLE_ENCRYPTION_BOX_EXTENDED_TYPE:[B

.field private static final SAMPLE_GROUP_TYPE_seig:I = 0x73656967

.field private static final STATE_READING_ATOM_HEADER:I = 0x0

.field private static final STATE_READING_ATOM_PAYLOAD:I = 0x1

.field private static final STATE_READING_ENCRYPTION_DATA:I = 0x2

.field private static final STATE_READING_SAMPLE_CONTINUE:I = 0x4

.field private static final STATE_READING_SAMPLE_START:I = 0x3

.field private static final TAG:Ljava/lang/String; = "FragmentedMp4Extractor"


# instance fields
.field private final additionalEmsgTrackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

.field private atomData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final atomHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private atomHeaderBytesRead:I

.field private atomSize:J

.field private atomType:I

.field private cea608TrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

.field private final closedCaptionFormats:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;"
        }
    .end annotation
.end field

.field private final containerAtoms:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;",
            ">;"
        }
    .end annotation
.end field

.field private currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

.field private durationUs:J

.field private emsgTrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

.field private endOfMdatPosition:J

.field private final eventMessageEncoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/emsg/EventMessageEncoder;

.field private extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

.field private final flags:I

.field private haveOutputSeekMap:Z

.field private final nalBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final nalPrefix:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final nalStartCode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private parserState:I

.field private pendingMetadataSampleBytes:I

.field private final pendingMetadataSampleInfos:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$MetadataSampleInfo;",
            ">;"
        }
    .end annotation
.end field

.field private pendingSeekTimeUs:J

.field private processSeiNalUnitPayload:Z

.field private sampleBytesWritten:I

.field private sampleCurrentNalBytesRemaining:I

.field private sampleSize:I

.field private final scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final scratchBytes:[B

.field private segmentIndexEarliestPresentationTimeUs:J

.field private final sideloadedTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

.field private final timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

.field private final trackBundles:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 64
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

    .line 113
    const/16 v0, 0x10

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->PIFF_SAMPLE_ENCRYPTION_BOX_EXTENDED_TYPE:[B

    .line 115
    nop

    .line 116
    const/4 v0, 0x0

    const-string v1, "application/x-emsg"

    const-wide v2, 0x7fffffffffffffffL

    invoke-static {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createSampleFormat(Ljava/lang/String;Ljava/lang/String;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->EMSG_FORMAT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 115
    return-void

    :array_0
    .array-data 1
        -0x5et
        0x39t
        0x4ft
        0x52t
        0x5at
        -0x65t
        0x4ft
        0x14t
        -0x5et
        0x44t
        0x6ct
        0x42t
        0x7ct
        0x64t
        -0x73t
        -0xct
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 179
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;-><init>(I)V

    .line 180
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .param p1, "flags"    # I

    .line 186
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;-><init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)V

    .line 187
    return-void
.end method

.method public constructor <init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)V
    .locals 2
    .param p1, "flags"    # I
    .param p2, "timestampAdjuster"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    .line 194
    const/4 v0, 0x0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-direct {p0, p1, p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;-><init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;Ljava/util/List;)V

    .line 195
    return-void
.end method

.method public constructor <init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;)V
    .locals 1
    .param p1, "flags"    # I
    .param p2, "timestampAdjuster"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    .param p3, "sideloadedTrack"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    .line 207
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;-><init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;Ljava/util/List;)V

    .line 208
    return-void
.end method

.method public constructor <init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;Ljava/util/List;)V
    .locals 6
    .param p1, "flags"    # I
    .param p2, "timestampAdjuster"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    .param p3, "sideloadedTrack"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;)V"
        }
    .end annotation

    .line 223
    .local p4, "closedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .end local p1    # "flags":I
    .end local p2    # "timestampAdjuster":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    .end local p3    # "sideloadedTrack":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    .end local p4    # "closedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    .local v1, "flags":I
    .local v2, "timestampAdjuster":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    .local v3, "sideloadedTrack":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    .local v4, "closedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;-><init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;Ljava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;)V

    .line 229
    return-void
.end method

.method public constructor <init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;Ljava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;)V
    .locals 3
    .param p1, "flags"    # I
    .param p2, "timestampAdjuster"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    .param p3, "sideloadedTrack"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    .param p5, "additionalEmsgTrackOutput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;",
            ")V"
        }
    .end annotation

    .line 247
    .local p4, "closedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 248
    if-eqz p3, :cond_0

    const/16 v0, 0x8

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    or-int/2addr v0, p1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->flags:I

    .line 249
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    .line 250
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sideloadedTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    .line 251
    invoke-static {p4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->closedCaptionFormats:Ljava/util/List;

    .line 252
    iput-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->additionalEmsgTrackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 253
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/emsg/EventMessageEncoder;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/emsg/EventMessageEncoder;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->eventMessageEncoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/emsg/EventMessageEncoder;

    .line 254
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 255
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->NAL_START_CODE:[B

    invoke-direct {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([B)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->nalStartCode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 256
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v2, 0x5

    invoke-direct {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->nalPrefix:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 257
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->nalBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 258
    new-array v0, v1, [B

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->scratchBytes:[B

    .line 259
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->scratchBytes:[B

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([B)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 260
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    .line 261
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->pendingMetadataSampleInfos:Ljava/util/ArrayDeque;

    .line 262
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    .line 263
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->durationUs:J

    .line 264
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->pendingSeekTimeUs:J

    .line 265
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->segmentIndexEarliestPresentationTimeUs:J

    .line 266
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->enterReadingAtomHeaderState()V

    .line 267
    return-void
.end method

.method private enterReadingAtomHeaderState()V
    .locals 1

    .line 329
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parserState:I

    .line 330
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeaderBytesRead:I

    .line 331
    return-void
.end method

.method private getDefaultSampleValues(Landroid/util/SparseArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;
    .locals 2
    .param p2, "trackId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;",
            ">;I)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;"
        }
    .end annotation

    .line 533
    .local p1, "defaultSampleValuesArray":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;>;"
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 536
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;

    return-object v0

    .line 538
    :cond_0
    invoke-virtual {p1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;

    return-object v0
.end method

.method private static getDrmInitDataFromAtoms(Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;"
        }
    .end annotation

    .line 1404
    .local p0, "leafChildren":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;>;"
    const/4 v0, 0x0

    .line 1405
    .local v0, "schemeDatas":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;>;"
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    .line 1406
    .local v1, "leafChildrenSize":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_3

    .line 1407
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    .line 1408
    .local v3, "child":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    iget v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->type:I

    const v5, 0x70737368    # 3.013775E29f

    if-ne v4, v5, :cond_2

    .line 1409
    if-nez v0, :cond_0

    .line 1410
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move-object v0, v4

    .line 1412
    :cond_0
    iget-object v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    .line 1413
    .local v4, "psshData":[B
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil;->parseUuid([B)Ljava/util/UUID;

    move-result-object v5

    .line 1414
    .local v5, "uuid":Ljava/util/UUID;
    if-nez v5, :cond_1

    .line 1415
    const-string v6, "FragmentedMp4Extractor"

    const-string v7, "Skipped pssh atom (failed to extract uuid)"

    invoke-static {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1417
    :cond_1
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    const-string/jumbo v7, "video/mp4"

    invoke-direct {v6, v5, v7, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;[B)V

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1406
    .end local v3    # "child":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .end local v4    # "psshData":[B
    .end local v5    # "uuid":Ljava/util/UUID;
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1421
    .end local v2    # "i":I
    :cond_3
    if-nez v0, :cond_4

    const/4 v2, 0x0

    goto :goto_2

    :cond_4
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    invoke-direct {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;-><init>(Ljava/util/List;)V

    :goto_2
    return-object v2
.end method

.method private static getNextFragmentRun(Landroid/util/SparseArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;"
        }
    .end annotation

    .line 1382
    .local p0, "trackBundles":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;>;"
    const/4 v0, 0x0

    .line 1383
    .local v0, "nextTrackBundle":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;
    const-wide v1, 0x7fffffffffffffffL

    .line 1385
    .local v1, "nextTrackRunOffset":J
    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result v3

    .line 1386
    .local v3, "trackBundlesSize":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-ge v4, v3, :cond_2

    .line 1387
    invoke-virtual {p0, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    .line 1388
    .local v5, "trackBundle":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;
    iget v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->currentTrackRunIndex:I

    iget-object v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->fragment:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;

    iget v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->trunCount:I

    if-ne v6, v7, :cond_0

    goto :goto_1

    .line 1391
    :cond_0
    iget-object v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->fragment:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->trunDataPosition:[J

    iget v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->currentTrackRunIndex:I

    aget-wide v7, v6, v7

    .line 1392
    .local v7, "trunOffset":J
    cmp-long v6, v7, v1

    if-gez v6, :cond_1

    .line 1393
    move-object v0, v5

    .line 1394
    move-wide v1, v7

    .line 1386
    .end local v5    # "trackBundle":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;
    .end local v7    # "trunOffset":J
    :cond_1
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1398
    .end local v4    # "i":I
    :cond_2
    return-object v0
.end method

.method private static getTrackBundle(Landroid/util/SparseArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;
    .locals 2
    .param p1, "trackId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;",
            ">;I)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;"
        }
    .end annotation

    .line 888
    .local p0, "trackBundles":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;>;"
    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 892
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    return-object v0

    .line 894
    :cond_0
    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    return-object v0
.end method

.method static synthetic lambda$static$0()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    .locals 3

    .line 65
    const/4 v0, 0x1

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    return-object v0
.end method

.method private maybeInitExtraTracks()V
    .locals 6

    .line 562
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->emsgTrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    if-nez v0, :cond_2

    .line 563
    const/4 v0, 0x2

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->emsgTrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 564
    const/4 v0, 0x0

    .line 565
    .local v0, "emsgTrackOutputCount":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->additionalEmsgTrackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    if-eqz v1, :cond_0

    .line 566
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->emsgTrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    add-int/lit8 v2, v0, 0x1

    .end local v0    # "emsgTrackOutputCount":I
    .local v2, "emsgTrackOutputCount":I
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->additionalEmsgTrackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    aput-object v3, v1, v0

    move v0, v2

    .line 568
    .end local v2    # "emsgTrackOutputCount":I
    .restart local v0    # "emsgTrackOutputCount":I
    :cond_0
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->flags:I

    const/4 v2, 0x4

    and-int/2addr v1, v2

    if-eqz v1, :cond_1

    .line 569
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->emsgTrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    add-int/lit8 v3, v0, 0x1

    .end local v0    # "emsgTrackOutputCount":I
    .local v3, "emsgTrackOutputCount":I
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    .line 570
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v5

    invoke-interface {v4, v5, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->track(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move-result-object v2

    aput-object v2, v1, v0

    move v0, v3

    .line 572
    .end local v3    # "emsgTrackOutputCount":I
    .restart local v0    # "emsgTrackOutputCount":I
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->emsgTrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->emsgTrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 574
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->emsgTrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 575
    .local v4, "eventMessageTrackOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->EMSG_FORMAT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-interface {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 574
    .end local v4    # "eventMessageTrackOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 578
    .end local v0    # "emsgTrackOutputCount":I
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->cea608TrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    if-nez v0, :cond_3

    .line 579
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->closedCaptionFormats:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->cea608TrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 580
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->cea608TrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    array-length v1, v1

    if-ge v0, v1, :cond_3

    .line 581
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    add-int/2addr v2, v0

    const/4 v3, 0x3

    invoke-interface {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->track(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move-result-object v1

    .line 582
    .local v1, "output":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->closedCaptionFormats:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-interface {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 583
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->cea608TrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    aput-object v1, v2, v0

    .line 580
    .end local v1    # "output":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 586
    .end local v0    # "i":I
    :cond_3
    return-void
.end method

.method private onContainerAtomRead(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;)V
    .locals 2
    .param p1, "container"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 453
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->type:I

    const v1, 0x6d6f6f76

    if-ne v0, v1, :cond_0

    .line 454
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->onMoovContainerAtomRead(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;)V

    goto :goto_0

    .line 455
    :cond_0
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->type:I

    const v1, 0x6d6f6f66

    if-ne v0, v1, :cond_1

    .line 456
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->onMoofContainerAtomRead(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;)V

    goto :goto_0

    .line 457
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 458
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->add(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;)V

    .line 460
    :cond_2
    :goto_0
    return-void
.end method

.method private onEmsgLeafAtomRead(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V
    .locals 32
    .param p1, "atom"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 590
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->emsgTrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    if-eqz v2, :cond_6

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->emsgTrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    array-length v2, v2

    if-nez v2, :cond_0

    goto/16 :goto_5

    .line 593
    :cond_0
    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 594
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 595
    .local v2, "fullAtom":I
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomVersion(I)I

    move-result v3

    .line 599
    .local v3, "version":I
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 600
    .local v4, "presentationTimeDeltaUs":J
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 603
    .local v6, "sampleTimeUs":J
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    packed-switch v3, :pswitch_data_0

    .line 628
    move/from16 v29, v2

    .end local v2    # "fullAtom":I
    .local v29, "fullAtom":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Skipping unsupported emsg version: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "FragmentedMp4Extractor"

    invoke-static {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 629
    return-void

    .line 618
    .end local v29    # "fullAtom":I
    .restart local v2    # "fullAtom":I
    :pswitch_0
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v14

    .line 619
    .local v14, "timescale":J
    nop

    .line 620
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedLongToLong()J

    move-result-wide v10

    const-wide/32 v12, 0xf4240

    invoke-static/range {v10 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v6

    .line 621
    nop

    .line 622
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v10

    const-wide/16 v12, 0x3e8

    invoke-static/range {v10 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v10

    .line 623
    .local v10, "durationMs":J
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v12

    .line 624
    .local v12, "id":J
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readNullTerminatedString()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/String;

    .line 625
    .local v16, "schemeIdUri":Ljava/lang/String;
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readNullTerminatedString()Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/String;

    .line 626
    .local v17, "value":Ljava/lang/String;
    move-wide/from16 v18, v14

    move-wide/from16 v30, v10

    move-object/from16 v11, v16

    move-wide v15, v12

    move-object/from16 v12, v17

    move-wide/from16 v13, v30

    goto :goto_0

    .line 605
    .end local v10    # "durationMs":J
    .end local v12    # "id":J
    .end local v14    # "timescale":J
    .end local v16    # "schemeIdUri":Ljava/lang/String;
    .end local v17    # "value":Ljava/lang/String;
    :pswitch_1
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readNullTerminatedString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    move-object/from16 v16, v10

    check-cast v16, Ljava/lang/String;

    .line 606
    .restart local v16    # "schemeIdUri":Ljava/lang/String;
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readNullTerminatedString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    move-object/from16 v17, v10

    check-cast v17, Ljava/lang/String;

    .line 607
    .restart local v17    # "value":Ljava/lang/String;
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v14

    .line 608
    .restart local v14    # "timescale":J
    nop

    .line 609
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v10

    const-wide/32 v12, 0xf4240

    invoke-static/range {v10 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v4

    .line 610
    iget-wide v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->segmentIndexEarliestPresentationTimeUs:J

    cmp-long v10, v10, v8

    if-eqz v10, :cond_1

    .line 611
    iget-wide v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->segmentIndexEarliestPresentationTimeUs:J

    add-long v6, v10, v4

    .line 613
    :cond_1
    nop

    .line 614
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v10

    const-wide/16 v12, 0x3e8

    invoke-static/range {v10 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v10

    .line 615
    .restart local v10    # "durationMs":J
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v12

    .line 616
    .restart local v12    # "id":J
    move-wide/from16 v18, v14

    move-wide/from16 v30, v10

    move-object/from16 v11, v16

    move-wide v15, v12

    move-object/from16 v12, v17

    move-wide/from16 v13, v30

    .line 632
    .end local v10    # "durationMs":J
    .end local v14    # "timescale":J
    .end local v16    # "schemeIdUri":Ljava/lang/String;
    .end local v17    # "value":Ljava/lang/String;
    .local v11, "schemeIdUri":Ljava/lang/String;
    .local v12, "value":Ljava/lang/String;
    .local v13, "durationMs":J
    .local v15, "id":J
    .local v18, "timescale":J
    :goto_0
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v10

    new-array v10, v10, [B

    .line 633
    .local v10, "messageData":[B
    move-wide/from16 v20, v8

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v1, v10, v9, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 634
    move-object/from16 v17, v10

    .end local v10    # "messageData":[B
    .local v17, "messageData":[B
    new-instance v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/emsg/EventMessage;

    invoke-direct/range {v10 .. v17}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/emsg/EventMessage;-><init>(Ljava/lang/String;Ljava/lang/String;JJ[B)V

    .line 635
    .local v10, "eventMessage":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/emsg/EventMessage;
    new-instance v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->eventMessageEncoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/emsg/EventMessageEncoder;

    .line 636
    invoke-virtual {v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/emsg/EventMessageEncoder;->encode(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/emsg/EventMessage;)[B

    move-result-object v9

    invoke-direct {v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([B)V

    .line 637
    .local v8, "encodedEventMessage":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    invoke-virtual {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v9

    .line 640
    .local v9, "sampleSize":I
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->emsgTrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move/from16 v29, v2

    .end local v2    # "fullAtom":I
    .restart local v29    # "fullAtom":I
    array-length v2, v1

    move-object/from16 v22, v1

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v2, :cond_2

    move/from16 v23, v1

    aget-object v1, v22, v23

    .line 641
    .local v1, "emsgTrackOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    move/from16 v24, v2

    const/4 v2, 0x0

    invoke-virtual {v8, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 642
    invoke-interface {v1, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 640
    .end local v1    # "emsgTrackOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    add-int/lit8 v1, v23, 0x1

    move/from16 v2, v24

    goto :goto_1

    .line 647
    :cond_2
    const/4 v2, 0x0

    cmp-long v1, v6, v20

    if-nez v1, :cond_3

    .line 649
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->pendingMetadataSampleInfos:Ljava/util/ArrayDeque;

    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$MetadataSampleInfo;

    invoke-direct {v2, v4, v5, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$MetadataSampleInfo;-><init>(JI)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 651
    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->pendingMetadataSampleBytes:I

    add-int/2addr v1, v9

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->pendingMetadataSampleBytes:I

    move/from16 v26, v9

    goto :goto_4

    .line 653
    :cond_3
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    if-eqz v1, :cond_4

    .line 654
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    invoke-virtual {v1, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->adjustSampleTimestamp(J)J

    move-result-wide v6

    move-wide/from16 v23, v6

    goto :goto_2

    .line 653
    :cond_4
    move-wide/from16 v23, v6

    .line 656
    .end local v6    # "sampleTimeUs":J
    .local v23, "sampleTimeUs":J
    :goto_2
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->emsgTrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    array-length v6, v1

    :goto_3
    if-ge v2, v6, :cond_5

    aget-object v22, v1, v2

    .line 657
    .local v22, "emsgTrackOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v25, 0x1

    move/from16 v26, v9

    .end local v9    # "sampleSize":I
    .local v26, "sampleSize":I
    invoke-interface/range {v22 .. v28}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleMetadata(JIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V

    .line 656
    .end local v22    # "emsgTrackOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .end local v26    # "sampleSize":I
    .restart local v9    # "sampleSize":I
    :cond_5
    move/from16 v26, v9

    .end local v9    # "sampleSize":I
    .restart local v26    # "sampleSize":I
    move-wide/from16 v6, v23

    .line 661
    .end local v23    # "sampleTimeUs":J
    .restart local v6    # "sampleTimeUs":J
    :goto_4
    return-void

    .line 591
    .end local v3    # "version":I
    .end local v4    # "presentationTimeDeltaUs":J
    .end local v6    # "sampleTimeUs":J
    .end local v8    # "encodedEventMessage":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .end local v10    # "eventMessage":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/emsg/EventMessage;
    .end local v11    # "schemeIdUri":Ljava/lang/String;
    .end local v12    # "value":Ljava/lang/String;
    .end local v13    # "durationMs":J
    .end local v15    # "id":J
    .end local v17    # "messageData":[B
    .end local v18    # "timescale":J
    .end local v26    # "sampleSize":I
    .end local v29    # "fullAtom":I
    :cond_6
    :goto_5
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private onLeafAtomRead(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;J)V
    .locals 3
    .param p1, "leaf"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .param p2, "inputPosition"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 440
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 441
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->add(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;)V

    goto :goto_1

    .line 442
    :cond_0
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->type:I

    const v1, 0x73696478

    if-ne v0, v1, :cond_1

    .line 443
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parseSidx(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;J)Landroid/util/Pair;

    move-result-object v0

    .line 444
    .local v0, "result":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;>;"
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->segmentIndexEarliestPresentationTimeUs:J

    .line 445
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    iget-object v2, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    invoke-interface {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V

    .line 446
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->haveOutputSeekMap:Z

    .end local v0    # "result":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;>;"
    goto :goto_0

    .line 447
    :cond_1
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->type:I

    const v1, 0x656d7367

    if-ne v0, v1, :cond_2

    .line 448
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->onEmsgLeafAtomRead(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    goto :goto_1

    .line 447
    :cond_2
    :goto_0
    nop

    .line 450
    :goto_1
    return-void
.end method

.method private onMoofContainerAtomRead(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;)V
    .locals 8
    .param p1, "moof"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 542
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->flags:I

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->scratchBytes:[B

    invoke-static {p1, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parseMoof(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;Landroid/util/SparseArray;I[B)V

    .line 544
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->leafChildren:Ljava/util/List;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->getDrmInitDataFromAtoms(Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    move-result-object v0

    .line 545
    .local v0, "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    if-eqz v0, :cond_0

    .line 546
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 547
    .local v1, "trackCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_0

    .line 548
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    invoke-virtual {v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->updateDrmInitData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)V

    .line 547
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 552
    .end local v1    # "trackCount":I
    .end local v2    # "i":I
    :cond_0
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->pendingSeekTimeUs:J

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v1, v3

    if-eqz v1, :cond_2

    .line 553
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 554
    .restart local v1    # "trackCount":I
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_1
    if-ge v2, v1, :cond_1

    .line 555
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    invoke-virtual {v5, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->pendingSeekTimeUs:J

    invoke-virtual {v5, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->seek(J)V

    .line 554
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 557
    .end local v2    # "i":I
    :cond_1
    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->pendingSeekTimeUs:J

    .line 559
    .end local v1    # "trackCount":I
    :cond_2
    return-void
.end method

.method private onMoovContainerAtomRead(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;)V
    .locals 19
    .param p1, "moov"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 463
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sideloadedTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    const-string v5, "Unexpected moov box."

    invoke-static {v2, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(ZLjava/lang/Object;)V

    .line 465
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->leafChildren:Ljava/util/List;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->getDrmInitDataFromAtoms(Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    move-result-object v9

    .line 468
    .local v9, "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    const v2, 0x6d766578

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getContainerAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    move-result-object v2

    .line 469
    .local v2, "mvex":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    new-instance v5, Landroid/util/SparseArray;

    invoke-direct {v5}, Landroid/util/SparseArray;-><init>()V

    move-object v12, v5

    .line 470
    .local v12, "defaultSampleValuesArray":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;>;"
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 471
    .local v5, "duration":J
    iget-object v7, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->leafChildren:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v13

    .line 472
    .local v13, "mvexChildrenSize":I
    const/4 v7, 0x0

    move-wide/from16 v17, v5

    move v5, v7

    move-wide/from16 v7, v17

    .local v5, "i":I
    .local v7, "duration":J
    :goto_1
    if-ge v5, v13, :cond_3

    .line 473
    iget-object v6, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->leafChildren:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    .line 474
    .local v6, "atom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    iget v10, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->type:I

    const v11, 0x74726578

    if-ne v10, v11, :cond_1

    .line 475
    iget-object v10, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parseTrex(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Landroid/util/Pair;

    move-result-object v10

    .line 476
    .local v10, "trexData":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;>;"
    iget-object v11, v10, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    iget-object v14, v10, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;

    invoke-virtual {v12, v11, v14}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .end local v10    # "trexData":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;>;"
    goto :goto_2

    .line 477
    :cond_1
    iget v10, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->type:I

    const v11, 0x6d656864

    if-ne v10, v11, :cond_2

    .line 478
    iget-object v10, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parseMehd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J

    move-result-wide v7

    goto :goto_3

    .line 477
    :cond_2
    :goto_2
    nop

    .line 472
    .end local v6    # "atom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 483
    .end local v5    # "i":I
    :cond_3
    new-instance v5, Landroid/util/SparseArray;

    invoke-direct {v5}, Landroid/util/SparseArray;-><init>()V

    move-object v14, v5

    .line 484
    .local v14, "tracks":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;>;"
    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->containerChildren:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v15

    .line 485
    .local v15, "moovContainerChildrenSize":I
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_4
    if-ge v5, v15, :cond_7

    .line 486
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->containerChildren:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    .line 487
    .local v6, "atom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    iget v10, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->type:I

    const v11, 0x7472616b

    if-ne v10, v11, :cond_5

    .line 488
    nop

    .line 492
    const v10, 0x6d766864

    invoke-virtual {v1, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v10

    iget v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->flags:I

    and-int/lit8 v11, v11, 0x10

    if-eqz v11, :cond_4

    move v11, v5

    move-object v5, v6

    move-object v6, v10

    move v10, v4

    goto :goto_5

    :cond_4
    move v11, v5

    move-object v5, v6

    move-object v6, v10

    move v10, v3

    .line 490
    .end local v6    # "atom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .local v5, "atom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .local v11, "i":I
    :goto_5
    move/from16 v16, v11

    .end local v11    # "i":I
    .local v16, "i":I
    const/4 v11, 0x0

    invoke-static/range {v5 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseTrak(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ZZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    move-result-object v6

    .line 489
    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->modifyTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    move-result-object v6

    .line 497
    .local v6, "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    if-eqz v6, :cond_6

    .line 498
    iget v10, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->id:I

    invoke-virtual {v14, v10, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_6

    .line 487
    .end local v16    # "i":I
    .local v5, "i":I
    .local v6, "atom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    :cond_5
    move/from16 v16, v5

    move-object v5, v6

    .line 485
    .end local v5    # "i":I
    .end local v6    # "atom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .restart local v16    # "i":I
    :cond_6
    :goto_6
    add-int/lit8 v5, v16, 0x1

    .end local v16    # "i":I
    .restart local v5    # "i":I
    goto :goto_4

    :cond_7
    move/from16 v16, v5

    .line 503
    .end local v5    # "i":I
    invoke-virtual {v14}, Landroid/util/SparseArray;->size()I

    move-result v5

    .line 504
    .local v5, "trackCount":I
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    move-result v6

    if-nez v6, :cond_9

    .line 506
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_7
    if-ge v3, v5, :cond_8

    .line 507
    invoke-virtual {v14, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    .line 508
    .local v4, "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    iget v11, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->type:I

    invoke-interface {v10, v3, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->track(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move-result-object v10

    invoke-direct {v6, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;)V

    .line 509
    .local v6, "trackBundle":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;
    iget v10, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->id:I

    invoke-direct {v0, v12, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->getDefaultSampleValues(Landroid/util/SparseArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;

    move-result-object v10

    invoke-virtual {v6, v4, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;)V

    .line 510
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    iget v11, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->id:I

    invoke-virtual {v10, v11, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 511
    iget-wide v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->durationUs:J

    move-object/from16 v16, v2

    .end local v2    # "mvex":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .local v16, "mvex":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    iget-wide v1, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->durationUs:J

    invoke-static {v10, v11, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    iput-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->durationUs:J

    .line 506
    .end local v4    # "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    .end local v6    # "trackBundle":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v1, p1

    move-object/from16 v2, v16

    goto :goto_7

    .end local v16    # "mvex":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .restart local v2    # "mvex":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    :cond_8
    move-object/from16 v16, v2

    .line 513
    .end local v2    # "mvex":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .end local v3    # "i":I
    .restart local v16    # "mvex":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->maybeInitExtraTracks()V

    .line 514
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->endTracks()V

    goto :goto_9

    .line 516
    .end local v16    # "mvex":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .restart local v2    # "mvex":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    :cond_9
    move-object/from16 v16, v2

    .end local v2    # "mvex":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .restart local v16    # "mvex":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ne v1, v5, :cond_a

    move v3, v4

    :cond_a
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 517
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_8
    if-ge v1, v5, :cond_b

    .line 518
    invoke-virtual {v14, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    .line 519
    .local v2, "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->id:I

    .line 520
    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->id:I

    .line 521
    invoke-direct {v0, v12, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->getDefaultSampleValues(Landroid/util/SparseArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;)V

    .line 517
    .end local v2    # "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 524
    .end local v1    # "i":I
    :cond_b
    :goto_9
    return-void
.end method

.method private outputPendingMetadataSamples(J)V
    .locals 11
    .param p1, "sampleTimeUs"    # J

    .line 1359
    nop

    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->pendingMetadataSampleInfos:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1360
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->pendingMetadataSampleInfos:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$MetadataSampleInfo;

    .line 1361
    .local v0, "sampleInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$MetadataSampleInfo;
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->pendingMetadataSampleBytes:I

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$MetadataSampleInfo;->size:I

    sub-int/2addr v1, v2

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->pendingMetadataSampleBytes:I

    .line 1362
    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$MetadataSampleInfo;->presentationTimeDeltaUs:J

    add-long/2addr v1, p1

    .line 1363
    .local v1, "metadataTimeUs":J
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    if-eqz v3, :cond_0

    .line 1364
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    invoke-virtual {v3, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->adjustSampleTimestamp(J)J

    move-result-wide v1

    move-wide v4, v1

    goto :goto_1

    .line 1363
    :cond_0
    move-wide v4, v1

    .line 1366
    .end local v1    # "metadataTimeUs":J
    .local v4, "metadataTimeUs":J
    :goto_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->emsgTrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    array-length v2, v1

    const/4 v3, 0x0

    move v10, v3

    :goto_2
    if-ge v10, v2, :cond_1

    aget-object v3, v1, v10

    .line 1367
    .local v3, "emsgTrackOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$MetadataSampleInfo;->size:I

    iget v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->pendingMetadataSampleBytes:I

    const/4 v9, 0x0

    const/4 v6, 0x1

    invoke-interface/range {v3 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleMetadata(JIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V

    .line 1366
    .end local v3    # "emsgTrackOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 1374
    .end local v0    # "sampleInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$MetadataSampleInfo;
    .end local v4    # "metadataTimeUs":J
    :cond_1
    goto :goto_0

    .line 1375
    :cond_2
    return-void
.end method

.method private static parseMehd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J
    .locals 4
    .param p0, "mehd"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 680
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 681
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 682
    .local v0, "fullAtom":I
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomVersion(I)I

    move-result v1

    .line 683
    .local v1, "version":I
    if-nez v1, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v2

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedLongToLong()J

    move-result-wide v2

    :goto_0
    return-wide v2
.end method

.method private static parseMoof(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;Landroid/util/SparseArray;I[B)V
    .locals 5
    .param p0, "moof"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .param p2, "flags"    # I
    .param p3, "extendedTypeScratch"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;",
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;",
            ">;I[B)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 688
    .local p1, "trackBundleArray":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->containerChildren:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 689
    .local v0, "moofContainerChildrenSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_1

    .line 690
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->containerChildren:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    .line 692
    .local v2, "child":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    iget v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->type:I

    const v4, 0x74726166

    if-ne v3, v4, :cond_0

    .line 693
    invoke-static {v2, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parseTraf(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;Landroid/util/SparseArray;I[B)V

    .line 689
    .end local v2    # "child":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 696
    .end local v1    # "i":I
    :cond_1
    return-void
.end method

.method private static parseSaio(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;)V
    .locals 8
    .param p0, "saio"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "out"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 827
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 828
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 829
    .local v1, "fullAtom":I
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomFlags(I)I

    move-result v2

    .line 830
    .local v2, "flags":I
    and-int/lit8 v3, v2, 0x1

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    .line 831
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 834
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v0

    .line 835
    .local v0, "entryCount":I
    if-ne v0, v4, :cond_2

    .line 840
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomVersion(I)I

    move-result v3

    .line 841
    .local v3, "version":I
    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->auxiliaryDataPosition:J

    .line 842
    if-nez v3, :cond_1

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v6

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedLongToLong()J

    move-result-wide v6

    :goto_0
    add-long/2addr v4, v6

    iput-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->auxiliaryDataPosition:J

    .line 843
    return-void

    .line 837
    .end local v3    # "version":I
    :cond_2
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unexpected saio entry count: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private static parseSaiz(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;)V
    .locals 12
    .param p0, "encryptionBox"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;
    .param p1, "saiz"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "out"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 790
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;->perSampleIvSize:I

    .line 791
    .local v0, "vectorSize":I
    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 792
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 793
    .local v2, "fullAtom":I
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomFlags(I)I

    move-result v3

    .line 794
    .local v3, "flags":I
    and-int/lit8 v4, v3, 0x1

    const/4 v5, 0x1

    if-ne v4, v5, :cond_0

    .line 795
    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 797
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    .line 799
    .local v1, "defaultSampleInfoSize":I
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v4

    .line 800
    .local v4, "sampleCount":I
    iget v6, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->sampleCount:I

    if-ne v4, v6, :cond_5

    .line 804
    const/4 v6, 0x0

    .line 805
    .local v6, "totalSize":I
    const/4 v7, 0x0

    if-nez v1, :cond_3

    .line 806
    iget-object v8, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->sampleHasSubsampleEncryptionTable:[Z

    .line 807
    .local v8, "sampleHasSubsampleEncryptionTable":[Z
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_0
    if-ge v9, v4, :cond_2

    .line 808
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v10

    .line 809
    .local v10, "sampleInfoSize":I
    add-int/2addr v6, v10

    .line 810
    if-le v10, v0, :cond_1

    move v11, v5

    goto :goto_1

    :cond_1
    move v11, v7

    :goto_1
    aput-boolean v11, v8, v9

    .line 807
    .end local v10    # "sampleInfoSize":I
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 812
    .end local v8    # "sampleHasSubsampleEncryptionTable":[Z
    .end local v9    # "i":I
    :cond_2
    goto :goto_3

    .line 813
    :cond_3
    if-le v1, v0, :cond_4

    goto :goto_2

    :cond_4
    move v5, v7

    .line 814
    .local v5, "subsampleEncryption":Z
    :goto_2
    mul-int v8, v1, v4

    add-int/2addr v6, v8

    .line 815
    iget-object v8, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->sampleHasSubsampleEncryptionTable:[Z

    invoke-static {v8, v7, v4, v5}, Ljava/util/Arrays;->fill([ZIIZ)V

    .line 817
    .end local v5    # "subsampleEncryption":Z
    :goto_3
    invoke-virtual {p2, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->initEncryptionData(I)V

    .line 818
    return-void

    .line 801
    .end local v6    # "totalSize":I
    :cond_5
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Length mismatch: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->sampleCount:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v5
.end method

.method private static parseSenc(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;)V
    .locals 7
    .param p0, "senc"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "offset"    # I
    .param p2, "out"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 1025
    add-int/lit8 v0, p1, 0x8

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1026
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 1027
    .local v0, "fullAtom":I
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomFlags(I)I

    move-result v1

    .line 1029
    .local v1, "flags":I
    and-int/lit8 v2, v1, 0x1

    if-nez v2, :cond_2

    .line 1034
    and-int/lit8 v2, v1, 0x2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v3

    .line 1035
    .local v2, "subsampleEncryption":Z
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v4

    .line 1036
    .local v4, "sampleCount":I
    iget v5, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->sampleCount:I

    if-ne v4, v5, :cond_1

    .line 1040
    iget-object v5, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->sampleHasSubsampleEncryptionTable:[Z

    invoke-static {v5, v3, v4, v2}, Ljava/util/Arrays;->fill([ZIIZ)V

    .line 1041
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v3

    invoke-virtual {p2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->initEncryptionData(I)V

    .line 1042
    invoke-virtual {p2, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->fillEncryptionData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    .line 1043
    return-void

    .line 1037
    :cond_1
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Length mismatch: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->sampleCount:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 1031
    .end local v2    # "subsampleEncryption":Z
    .end local v4    # "sampleCount":I
    :cond_2
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v3, "Overriding TrackEncryptionBox parameters is unsupported."

    invoke-direct {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private static parseSenc(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;)V
    .locals 1
    .param p0, "senc"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "out"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 1020
    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parseSenc(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;)V

    .line 1021
    return-void
.end method

.method private static parseSgpd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;)V
    .locals 18
    .param p0, "sbgp"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "sgpd"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "schemeType"    # Ljava/lang/String;
    .param p3, "out"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 1047
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1048
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v4

    .line 1049
    .local v4, "sbgpFullAtom":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v5

    const v6, 0x73656967

    if-eq v5, v6, :cond_0

    .line 1051
    return-void

    .line 1053
    :cond_0
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomVersion(I)I

    move-result v5

    const/4 v7, 0x4

    const/4 v8, 0x1

    if-ne v5, v8, :cond_1

    .line 1054
    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1056
    :cond_1
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v5

    if-ne v5, v8, :cond_a

    .line 1060
    invoke-virtual {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1061
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v3

    .line 1062
    .local v3, "sgpdFullAtom":I
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v5

    if-eq v5, v6, :cond_2

    .line 1064
    return-void

    .line 1066
    :cond_2
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomVersion(I)I

    move-result v5

    .line 1067
    .local v5, "sgpdVersion":I
    if-ne v5, v8, :cond_4

    .line 1068
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long v6, v9, v11

    if-eqz v6, :cond_3

    goto :goto_0

    .line 1069
    :cond_3
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v7, "Variable length description in sgpd found (unsupported)"

    invoke-direct {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 1071
    :cond_4
    const/4 v6, 0x2

    if-lt v5, v6, :cond_5

    .line 1072
    invoke-virtual {v1, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1074
    :cond_5
    :goto_0
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v9

    const-wide/16 v11, 0x1

    cmp-long v6, v9, v11

    if-nez v6, :cond_9

    .line 1078
    invoke-virtual {v1, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1079
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v6

    .line 1080
    .local v6, "patternByte":I
    and-int/lit16 v9, v6, 0xf0

    shr-int/lit8 v15, v9, 0x4

    .line 1081
    .local v15, "cryptByteBlock":I
    and-int/lit8 v16, v6, 0xf

    .line 1082
    .local v16, "skipByteBlock":I
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v7

    const/4 v9, 0x0

    if-ne v7, v8, :cond_6

    move v11, v8

    goto :goto_1

    :cond_6
    move v11, v9

    .line 1083
    .local v11, "isProtected":Z
    :goto_1
    if-nez v11, :cond_7

    .line 1084
    return-void

    .line 1086
    :cond_7
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v13

    .line 1087
    .local v13, "perSampleIvSize":I
    const/16 v7, 0x10

    new-array v14, v7, [B

    .line 1088
    .local v14, "keyId":[B
    array-length v7, v14

    invoke-virtual {v1, v14, v9, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 1089
    const/4 v7, 0x0

    .line 1090
    .local v7, "constantIv":[B
    if-nez v13, :cond_8

    .line 1091
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v10

    .line 1092
    .local v10, "constantIvSize":I
    new-array v7, v10, [B

    .line 1093
    invoke-virtual {v1, v7, v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    move-object/from16 v17, v7

    goto :goto_2

    .line 1090
    .end local v10    # "constantIvSize":I
    :cond_8
    move-object/from16 v17, v7

    .line 1095
    .end local v7    # "constantIv":[B
    .local v17, "constantIv":[B
    :goto_2
    iput-boolean v8, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->definesEncryptionData:Z

    .line 1096
    new-instance v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    move-object/from16 v12, p2

    invoke-direct/range {v10 .. v17}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;-><init>(ZLjava/lang/String;I[BII[B)V

    iput-object v10, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->trackEncryptionBox:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    .line 1098
    return-void

    .line 1075
    .end local v6    # "patternByte":I
    .end local v11    # "isProtected":Z
    .end local v13    # "perSampleIvSize":I
    .end local v14    # "keyId":[B
    .end local v15    # "cryptByteBlock":I
    .end local v16    # "skipByteBlock":I
    .end local v17    # "constantIv":[B
    :cond_9
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v7, "Entry count in sgpd != 1 (unsupported)."

    invoke-direct {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 1057
    .end local v3    # "sgpdFullAtom":I
    .end local v5    # "sgpdVersion":I
    :cond_a
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v5, "Entry count in sbgp != 1 (unsupported)."

    invoke-direct {v3, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private static parseSidx(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;J)Landroid/util/Pair;
    .locals 31
    .param p0, "atom"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "inputPosition"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;",
            "J)",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 1110
    move-object/from16 v0, p0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1111
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 1112
    .local v1, "fullAtom":I
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomVersion(I)I

    move-result v2

    .line 1114
    .local v2, "version":I
    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1115
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v8

    .line 1117
    .local v8, "timescale":J
    move-wide/from16 v4, p1

    .line 1118
    .local v4, "offset":J
    if-nez v2, :cond_0

    .line 1119
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v6

    .line 1120
    .local v6, "earliestPresentationTime":J
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v10

    add-long/2addr v4, v10

    move-wide v10, v4

    move-wide v4, v6

    goto :goto_0

    .line 1122
    .end local v6    # "earliestPresentationTime":J
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedLongToLong()J

    move-result-wide v6

    .line 1123
    .restart local v6    # "earliestPresentationTime":J
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedLongToLong()J

    move-result-wide v10

    add-long/2addr v4, v10

    move-wide v10, v4

    move-wide v4, v6

    .line 1125
    .end local v6    # "earliestPresentationTime":J
    .local v4, "earliestPresentationTime":J
    .local v10, "offset":J
    :goto_0
    const-wide/32 v6, 0xf4240

    invoke-static/range {v4 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v12

    .line 1128
    move-wide v14, v4

    .end local v4    # "earliestPresentationTime":J
    .local v12, "earliestPresentationTimeUs":J
    .local v14, "earliestPresentationTime":J
    const/4 v4, 0x2

    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1130
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v4

    .line 1131
    .local v4, "referenceCount":I
    new-array v5, v4, [I

    .line 1132
    .local v5, "sizes":[I
    new-array v6, v4, [J

    .line 1133
    .local v6, "offsets":[J
    new-array v7, v4, [J

    .line 1134
    .local v7, "durationsUs":[J
    new-array v3, v4, [J

    .line 1136
    .local v3, "timesUs":[J
    move-wide/from16 v16, v14

    .line 1137
    .local v16, "time":J
    move-wide/from16 v18, v12

    .line 1138
    .local v18, "timeUs":J
    const/16 v20, 0x0

    move/from16 v29, v20

    move-object/from16 v20, v6

    move/from16 v6, v29

    .local v6, "i":I
    .local v20, "offsets":[J
    :goto_1
    if-ge v6, v4, :cond_2

    .line 1139
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v21

    .line 1141
    .local v21, "firstInt":I
    const/high16 v22, -0x80000000

    and-int v22, v21, v22

    .line 1142
    .local v22, "type":I
    if-nez v22, :cond_1

    .line 1145
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v23

    .line 1147
    .local v23, "referenceDuration":J
    const v25, 0x7fffffff

    and-int v25, v21, v25

    aput v25, v5, v6

    .line 1148
    aput-wide v10, v20, v6

    .line 1152
    aput-wide v18, v3, v6

    .line 1153
    add-long v16, v16, v23

    .line 1154
    move/from16 v26, v6

    move-object/from16 v25, v7

    .end local v6    # "i":I
    .end local v7    # "durationsUs":[J
    .local v25, "durationsUs":[J
    .local v26, "i":I
    const-wide/32 v6, 0xf4240

    move-wide/from16 v27, v10

    move-object/from16 v10, v25

    move/from16 v11, v26

    move/from16 v25, v1

    move/from16 v26, v2

    move-object v1, v5

    move-object/from16 v2, v20

    move/from16 v20, v4

    move-wide/from16 v4, v16

    .end local v5    # "sizes":[I
    .end local v16    # "time":J
    .local v1, "sizes":[I
    .local v2, "offsets":[J
    .local v4, "time":J
    .local v10, "durationsUs":[J
    .local v11, "i":I
    .local v20, "referenceCount":I
    .local v25, "fullAtom":I
    .local v26, "version":I
    .local v27, "offset":J
    invoke-static/range {v4 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v18

    .line 1155
    aget-wide v6, v3, v11

    sub-long v6, v18, v6

    aput-wide v6, v10, v11

    .line 1157
    const/4 v6, 0x4

    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 1158
    aget v7, v1, v11

    int-to-long v6, v7

    add-long v6, v27, v6

    .line 1138
    .end local v21    # "firstInt":I
    .end local v22    # "type":I
    .end local v23    # "referenceDuration":J
    .end local v27    # "offset":J
    .local v6, "offset":J
    add-int/lit8 v11, v11, 0x1

    move/from16 v4, v20

    move-object v5, v1

    move-object/from16 v20, v2

    move/from16 v1, v25

    move/from16 v2, v26

    move-wide/from16 v29, v6

    move-object v7, v10

    move v6, v11

    move-wide/from16 v10, v29

    goto :goto_1

    .line 1143
    .end local v11    # "i":I
    .end local v25    # "fullAtom":I
    .end local v26    # "version":I
    .local v1, "fullAtom":I
    .local v2, "version":I
    .local v4, "referenceCount":I
    .restart local v5    # "sizes":[I
    .local v6, "i":I
    .restart local v7    # "durationsUs":[J
    .local v10, "offset":J
    .restart local v16    # "time":J
    .local v20, "offsets":[J
    .restart local v21    # "firstInt":I
    .restart local v22    # "type":I
    :cond_1
    move/from16 v25, v1

    move/from16 v26, v2

    move-object v1, v5

    move-object/from16 v2, v20

    move/from16 v20, v4

    .end local v4    # "referenceCount":I
    .end local v5    # "sizes":[I
    .local v1, "sizes":[I
    .local v2, "offsets":[J
    .local v20, "referenceCount":I
    .restart local v25    # "fullAtom":I
    .restart local v26    # "version":I
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v5, "Unhandled indirect reference"

    invoke-direct {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 1138
    .end local v21    # "firstInt":I
    .end local v22    # "type":I
    .end local v25    # "fullAtom":I
    .end local v26    # "version":I
    .local v1, "fullAtom":I
    .local v2, "version":I
    .restart local v4    # "referenceCount":I
    .restart local v5    # "sizes":[I
    .local v20, "offsets":[J
    :cond_2
    move/from16 v25, v1

    move/from16 v26, v2

    move-object v1, v5

    move-wide/from16 v27, v10

    move-object/from16 v2, v20

    move/from16 v20, v4

    move-object v10, v7

    .line 1161
    .end local v4    # "referenceCount":I
    .end local v5    # "sizes":[I
    .end local v6    # "i":I
    .end local v7    # "durationsUs":[J
    .local v1, "sizes":[I
    .local v2, "offsets":[J
    .local v10, "durationsUs":[J
    .local v20, "referenceCount":I
    .restart local v25    # "fullAtom":I
    .restart local v26    # "version":I
    .restart local v27    # "offset":J
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;

    invoke-direct {v5, v1, v2, v10, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ChunkIndex;-><init>([I[J[J[J)V

    invoke-static {v4, v5}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v4

    return-object v4
.end method

.method private static parseTfdt(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J
    .locals 4
    .param p0, "tfdt"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 904
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 905
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 906
    .local v0, "fullAtom":I
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomVersion(I)I

    move-result v1

    .line 907
    .local v1, "version":I
    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedLongToLong()J

    move-result-wide v2

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v2

    :goto_0
    return-wide v2
.end method

.method private static parseTfhd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Landroid/util/SparseArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;
    .locals 11
    .param p0, "tfhd"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;",
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;"
        }
    .end annotation

    .line 857
    .local p1, "trackBundles":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;>;"
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 858
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 859
    .local v0, "fullAtom":I
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomFlags(I)I

    move-result v1

    .line 860
    .local v1, "atomFlags":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 861
    .local v2, "trackId":I
    invoke-static {p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->getTrackBundle(Landroid/util/SparseArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    move-result-object v3

    .line 862
    .local v3, "trackBundle":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;
    if-nez v3, :cond_0

    .line 863
    const/4 v4, 0x0

    return-object v4

    .line 865
    :cond_0
    and-int/lit8 v4, v1, 0x1

    if-eqz v4, :cond_1

    .line 866
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedLongToLong()J

    move-result-wide v4

    .line 867
    .local v4, "baseDataPosition":J
    iget-object v6, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->fragment:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;

    iput-wide v4, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->dataPosition:J

    .line 868
    iget-object v6, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->fragment:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;

    iput-wide v4, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->auxiliaryDataPosition:J

    .line 871
    .end local v4    # "baseDataPosition":J
    :cond_1
    iget-object v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->defaultSampleValues:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;

    .line 873
    .local v4, "defaultSampleValues":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;
    and-int/lit8 v5, v1, 0x2

    if-eqz v5, :cond_2

    .line 874
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    goto :goto_0

    :cond_2
    iget v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;->sampleDescriptionIndex:I

    .line 875
    .local v5, "defaultSampleDescriptionIndex":I
    :goto_0
    and-int/lit8 v6, v1, 0x8

    if-eqz v6, :cond_3

    .line 876
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v6

    goto :goto_1

    :cond_3
    iget v6, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;->duration:I

    .line 877
    .local v6, "defaultSampleDuration":I
    :goto_1
    and-int/lit8 v7, v1, 0x10

    if-eqz v7, :cond_4

    .line 878
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v7

    goto :goto_2

    :cond_4
    iget v7, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;->size:I

    .line 879
    .local v7, "defaultSampleSize":I
    :goto_2
    and-int/lit8 v8, v1, 0x20

    if-eqz v8, :cond_5

    .line 880
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v8

    goto :goto_3

    :cond_5
    iget v8, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;->flags:I

    .line 881
    .local v8, "defaultSampleFlags":I
    :goto_3
    iget-object v9, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->fragment:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;

    new-instance v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;

    invoke-direct {v10, v5, v6, v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;-><init>(IIII)V

    iput-object v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;

    .line 883
    return-object v3
.end method

.method private static parseTraf(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;Landroid/util/SparseArray;I[B)V
    .locals 18
    .param p0, "traf"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .param p2, "flags"    # I
    .param p3, "extendedTypeScratch"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;",
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;",
            ">;I[B)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 703
    .local p1, "trackBundleArray":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;>;"
    move-object/from16 v0, p0

    move/from16 v1, p2

    const v2, 0x74666864

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v2

    .line 704
    .local v2, "tfhd":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    move-object/from16 v4, p1

    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parseTfhd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Landroid/util/SparseArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    move-result-object v3

    .line 705
    .local v3, "trackBundle":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;
    if-nez v3, :cond_0

    .line 706
    return-void

    .line 709
    :cond_0
    iget-object v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->fragment:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;

    .line 710
    .local v5, "fragment":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;
    iget-wide v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->nextFragmentDecodeTime:J

    .line 711
    .local v6, "decodeTime":J
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->reset()V

    .line 713
    const v8, 0x74666474

    invoke-virtual {v0, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v9

    .line 714
    .local v9, "tfdtAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    if-eqz v9, :cond_1

    and-int/lit8 v10, v1, 0x2

    if-nez v10, :cond_1

    .line 715
    invoke-virtual {v0, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v8

    iget-object v8, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parseTfdt(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)J

    move-result-wide v6

    .line 718
    :cond_1
    invoke-static {v0, v3, v6, v7, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parseTruns(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;JI)V

    .line 720
    iget-object v8, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->track:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    iget-object v10, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;

    iget v10, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;->sampleDescriptionIndex:I

    .line 721
    invoke-virtual {v8, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->getSampleDescriptionEncryptionBox(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    move-result-object v8

    .line 723
    .local v8, "encryptionBox":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;
    const v10, 0x7361697a

    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v10

    .line 724
    .local v10, "saiz":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    if-eqz v10, :cond_2

    .line 725
    iget-object v11, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v8, v11, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parseSaiz(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;)V

    .line 728
    :cond_2
    const v11, 0x7361696f

    invoke-virtual {v0, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v11

    .line 729
    .local v11, "saio":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    if-eqz v11, :cond_3

    .line 730
    iget-object v12, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v12, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parseSaio(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;)V

    .line 733
    :cond_3
    const v12, 0x73656e63

    invoke-virtual {v0, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v12

    .line 734
    .local v12, "senc":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    if-eqz v12, :cond_4

    .line 735
    iget-object v13, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v13, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parseSenc(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;)V

    .line 738
    :cond_4
    const v13, 0x73626770

    invoke-virtual {v0, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v13

    .line 739
    .local v13, "sbgp":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    const v14, 0x73677064

    invoke-virtual {v0, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v14

    .line 740
    .local v14, "sgpd":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    if-eqz v13, :cond_6

    if-eqz v14, :cond_6

    .line 741
    iget-object v15, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v1, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    if-eqz v8, :cond_5

    move-object/from16 v16, v2

    .end local v2    # "tfhd":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .local v16, "tfhd":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    iget-object v2, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;->schemeType:Ljava/lang/String;

    goto :goto_0

    .end local v16    # "tfhd":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .restart local v2    # "tfhd":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    :cond_5
    move-object/from16 v16, v2

    .end local v2    # "tfhd":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .restart local v16    # "tfhd":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    const/4 v2, 0x0

    :goto_0
    invoke-static {v15, v1, v2, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parseSgpd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;)V

    goto :goto_1

    .line 740
    .end local v16    # "tfhd":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .restart local v2    # "tfhd":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    :cond_6
    move-object/from16 v16, v2

    .line 745
    .end local v2    # "tfhd":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .restart local v16    # "tfhd":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    :goto_1
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->leafChildren:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 746
    .local v1, "leafChildrenSize":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_2
    if-ge v2, v1, :cond_8

    .line 747
    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->leafChildren:Ljava/util/List;

    invoke-interface {v15, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    .line 748
    .local v15, "atom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    iget v0, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->type:I

    move/from16 v17, v1

    .end local v1    # "leafChildrenSize":I
    .local v17, "leafChildrenSize":I
    const v1, 0x75756964

    if-ne v0, v1, :cond_7

    .line 749
    iget-object v0, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    move-object/from16 v1, p3

    invoke-static {v0, v5, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parseUuid(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;[B)V

    goto :goto_3

    .line 748
    :cond_7
    move-object/from16 v1, p3

    .line 746
    .end local v15    # "atom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    :goto_3
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v17

    goto :goto_2

    .line 752
    .end local v2    # "i":I
    .end local v17    # "leafChildrenSize":I
    .restart local v1    # "leafChildrenSize":I
    :cond_8
    return-void
.end method

.method private static parseTrex(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Landroid/util/Pair;
    .locals 7
    .param p0, "trex"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;",
            ">;"
        }
    .end annotation

    .line 665
    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 666
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 667
    .local v0, "trackId":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .line 668
    .local v1, "defaultSampleDescriptionIndex":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v2

    .line 669
    .local v2, "defaultSampleDuration":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v3

    .line 670
    .local v3, "defaultSampleSize":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v4

    .line 672
    .local v4, "defaultSampleFlags":I
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;

    invoke-direct {v6, v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;-><init>(IIII)V

    invoke-static {v5, v6}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v5

    return-object v5
.end method

.method private static parseTrun(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;IJILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)I
    .locals 36
    .param p0, "trackBundle"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;
    .param p1, "index"    # I
    .param p2, "decodeTime"    # J
    .param p4, "flags"    # I
    .param p5, "trun"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p6, "trackRunStart"    # I

    .line 923
    move-object/from16 v0, p0

    const/16 v1, 0x8

    move-object/from16 v2, p5

    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 924
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 925
    .local v1, "fullAtom":I
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomFlags(I)I

    move-result v3

    .line 927
    .local v3, "atomFlags":I
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->track:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    .line 928
    .local v4, "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->fragment:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;

    .line 929
    .local v5, "fragment":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;
    iget-object v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->header:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;

    .line 931
    .local v6, "defaultSampleValues":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;
    iget-object v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->trunLength:[I

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v8

    aput v8, v7, p1

    .line 932
    iget-object v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->trunDataPosition:[J

    iget-wide v8, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->dataPosition:J

    aput-wide v8, v7, p1

    .line 933
    and-int/lit8 v7, v3, 0x1

    if-eqz v7, :cond_0

    .line 934
    iget-object v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->trunDataPosition:[J

    aget-wide v8, v7, p1

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v10

    int-to-long v10, v10

    add-long/2addr v8, v10

    aput-wide v8, v7, p1

    .line 937
    :cond_0
    and-int/lit8 v7, v3, 0x4

    const/4 v9, 0x1

    if-eqz v7, :cond_1

    move v7, v9

    goto :goto_0

    :cond_1
    const/4 v7, 0x0

    .line 938
    .local v7, "firstSampleFlagsPresent":Z
    :goto_0
    iget v10, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;->flags:I

    .line 939
    .local v10, "firstSampleFlags":I
    if-eqz v7, :cond_2

    .line 940
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v10

    .line 943
    :cond_2
    and-int/lit16 v11, v3, 0x100

    if-eqz v11, :cond_3

    move v11, v9

    goto :goto_1

    :cond_3
    const/4 v11, 0x0

    .line 944
    .local v11, "sampleDurationsPresent":Z
    :goto_1
    and-int/lit16 v12, v3, 0x200

    if-eqz v12, :cond_4

    move v12, v9

    goto :goto_2

    :cond_4
    const/4 v12, 0x0

    .line 945
    .local v12, "sampleSizesPresent":Z
    :goto_2
    and-int/lit16 v13, v3, 0x400

    if-eqz v13, :cond_5

    move v13, v9

    goto :goto_3

    :cond_5
    const/4 v13, 0x0

    .line 946
    .local v13, "sampleFlagsPresent":Z
    :goto_3
    and-int/lit16 v14, v3, 0x800

    if-eqz v14, :cond_6

    move v14, v9

    goto :goto_4

    :cond_6
    const/4 v14, 0x0

    .line 951
    .local v14, "sampleCompositionTimeOffsetsPresent":Z
    :goto_4
    const-wide/16 v15, 0x0

    .line 955
    .local v15, "edtsOffset":J
    const/16 v17, 0x0

    iget-object v8, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    if-eqz v8, :cond_7

    iget-object v8, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    array-length v8, v8

    if-ne v8, v9, :cond_7

    iget-object v8, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListDurations:[J

    aget-wide v18, v8, v17

    const-wide/16 v20, 0x0

    cmp-long v8, v18, v20

    if-nez v8, :cond_7

    .line 957
    iget-object v8, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->editListMediaTimes:[J

    aget-wide v18, v8, v17

    move v8, v9

    move/from16 v24, v10

    .end local v10    # "firstSampleFlags":I
    .local v24, "firstSampleFlags":I
    iget-wide v9, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    .line 958
    const-wide/16 v20, 0x3e8

    move-wide/from16 v22, v9

    invoke-static/range {v18 .. v23}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v15

    goto :goto_5

    .line 955
    .end local v24    # "firstSampleFlags":I
    .restart local v10    # "firstSampleFlags":I
    :cond_7
    move v8, v9

    move/from16 v24, v10

    .line 962
    .end local v10    # "firstSampleFlags":I
    .restart local v24    # "firstSampleFlags":I
    :goto_5
    iget-object v9, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->sampleSizeTable:[I

    .line 963
    .local v9, "sampleSizeTable":[I
    iget-object v10, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->sampleCompositionTimeOffsetTable:[I

    .line 964
    .local v10, "sampleCompositionTimeOffsetTable":[I
    move/from16 v18, v8

    iget-object v8, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->sampleDecodingTimeTable:[J

    .line 965
    .local v8, "sampleDecodingTimeTable":[J
    iget-object v0, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->sampleIsSyncFrameTable:[Z

    .line 967
    .local v0, "sampleIsSyncFrameTable":[Z
    move-object/from16 v19, v0

    .end local v0    # "sampleIsSyncFrameTable":[Z
    .local v19, "sampleIsSyncFrameTable":[Z
    iget v0, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->type:I

    move/from16 v20, v1

    .end local v1    # "fullAtom":I
    .local v20, "fullAtom":I
    const/4 v1, 0x2

    if-ne v0, v1, :cond_8

    and-int/lit8 v0, p4, 0x1

    if-eqz v0, :cond_8

    move/from16 v0, v18

    goto :goto_6

    :cond_8
    move/from16 v0, v17

    .line 970
    .local v0, "workaroundEveryVideoFrameIsSyncFrame":Z
    :goto_6
    iget-object v1, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->trunLength:[I

    aget v1, v1, p1

    add-int v1, p6, v1

    .line 971
    .local v1, "trackRunEnd":I
    move/from16 v21, v3

    .end local v3    # "atomFlags":I
    .local v21, "atomFlags":I
    iget-wide v2, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->timescale:J

    .line 972
    .local v2, "timescale":J
    if-lez p1, :cond_9

    move-wide/from16 v29, v2

    .end local v2    # "timescale":J
    .local v29, "timescale":J
    iget-wide v2, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->nextFragmentDecodeTime:J

    goto :goto_7

    .end local v29    # "timescale":J
    .restart local v2    # "timescale":J
    :cond_9
    move-wide/from16 v29, v2

    .end local v2    # "timescale":J
    .restart local v29    # "timescale":J
    move-wide/from16 v2, p2

    .line 973
    .local v2, "cumulativeTime":J
    :goto_7
    move/from16 v22, p6

    move-wide/from16 v25, v2

    move/from16 v2, v22

    .local v2, "i":I
    .local v25, "cumulativeTime":J
    :goto_8
    if-ge v2, v1, :cond_11

    .line 975
    if-eqz v11, :cond_a

    invoke-virtual/range {p5 .. p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v3

    goto :goto_9

    .line 976
    :cond_a
    iget v3, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;->duration:I

    :goto_9
    nop

    .line 977
    .local v3, "sampleDuration":I
    if-eqz v12, :cond_b

    invoke-virtual/range {p5 .. p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v22

    move/from16 v34, v22

    move/from16 v22, v0

    move/from16 v0, v34

    goto :goto_a

    :cond_b
    move/from16 v22, v0

    .end local v0    # "workaroundEveryVideoFrameIsSyncFrame":Z
    .local v22, "workaroundEveryVideoFrameIsSyncFrame":Z
    iget v0, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;->size:I

    .line 978
    .local v0, "sampleSize":I
    :goto_a
    if-nez v2, :cond_c

    if-eqz v7, :cond_c

    move/from16 v23, v0

    move/from16 v0, v24

    goto :goto_b

    .line 979
    :cond_c
    if-eqz v13, :cond_d

    invoke-virtual/range {p5 .. p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v23

    move/from16 v34, v23

    move/from16 v23, v0

    move/from16 v0, v34

    goto :goto_b

    :cond_d
    move/from16 v23, v0

    .end local v0    # "sampleSize":I
    .local v23, "sampleSize":I
    iget v0, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;->flags:I

    :goto_b
    nop

    .line 980
    .local v0, "sampleFlags":I
    if-eqz v14, :cond_e

    .line 986
    move/from16 v31, v0

    .end local v0    # "sampleFlags":I
    .local v31, "sampleFlags":I
    invoke-virtual/range {p5 .. p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 987
    .local v0, "sampleOffset":I
    move/from16 v32, v1

    move/from16 v33, v2

    .end local v1    # "trackRunEnd":I
    .end local v2    # "i":I
    .local v32, "trackRunEnd":I
    .local v33, "i":I
    int-to-long v1, v0

    const-wide/16 v27, 0x3e8

    mul-long v1, v1, v27

    div-long v1, v1, v29

    long-to-int v1, v1

    aput v1, v10, v33

    .line 989
    .end local v0    # "sampleOffset":I
    goto :goto_c

    .line 990
    .end local v31    # "sampleFlags":I
    .end local v32    # "trackRunEnd":I
    .end local v33    # "i":I
    .local v0, "sampleFlags":I
    .restart local v1    # "trackRunEnd":I
    .restart local v2    # "i":I
    :cond_e
    move/from16 v31, v0

    move/from16 v32, v1

    move/from16 v33, v2

    .end local v0    # "sampleFlags":I
    .end local v1    # "trackRunEnd":I
    .end local v2    # "i":I
    .restart local v31    # "sampleFlags":I
    .restart local v32    # "trackRunEnd":I
    .restart local v33    # "i":I
    aput v17, v10, v33

    .line 992
    :goto_c
    nop

    .line 993
    const-wide/16 v27, 0x3e8

    invoke-static/range {v25 .. v30}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v0

    move-wide/from16 v34, v25

    move-wide/from16 v25, v0

    move-wide/from16 v0, v34

    .end local v25    # "cumulativeTime":J
    .local v0, "cumulativeTime":J
    sub-long v25, v25, v15

    aput-wide v25, v8, v33

    .line 994
    aput v23, v9, v33

    .line 995
    shr-int/lit8 v2, v31, 0x10

    and-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_10

    if-eqz v22, :cond_f

    if-nez v33, :cond_10

    :cond_f
    move/from16 v2, v18

    goto :goto_d

    :cond_10
    move/from16 v2, v17

    :goto_d
    aput-boolean v2, v19, v33

    .line 997
    move-object v2, v6

    move/from16 v25, v7

    .end local v6    # "defaultSampleValues":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;
    .end local v7    # "firstSampleFlagsPresent":Z
    .local v2, "defaultSampleValues":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;
    .local v25, "firstSampleFlagsPresent":Z
    int-to-long v6, v3

    add-long/2addr v0, v6

    .line 973
    .end local v3    # "sampleDuration":I
    .end local v23    # "sampleSize":I
    .end local v31    # "sampleFlags":I
    add-int/lit8 v3, v33, 0x1

    move-object v6, v2

    move v2, v3

    move/from16 v7, v25

    move-wide/from16 v25, v0

    move/from16 v0, v22

    move/from16 v1, v32

    .end local v33    # "i":I
    .local v3, "i":I
    goto/16 :goto_8

    .end local v3    # "i":I
    .end local v22    # "workaroundEveryVideoFrameIsSyncFrame":Z
    .end local v32    # "trackRunEnd":I
    .local v0, "workaroundEveryVideoFrameIsSyncFrame":Z
    .restart local v1    # "trackRunEnd":I
    .local v2, "i":I
    .restart local v6    # "defaultSampleValues":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;
    .restart local v7    # "firstSampleFlagsPresent":Z
    .local v25, "cumulativeTime":J
    :cond_11
    move/from16 v22, v0

    move/from16 v32, v1

    move-wide/from16 v0, v25

    .line 999
    .end local v1    # "trackRunEnd":I
    .end local v2    # "i":I
    .end local v25    # "cumulativeTime":J
    .local v0, "cumulativeTime":J
    .restart local v22    # "workaroundEveryVideoFrameIsSyncFrame":Z
    .restart local v32    # "trackRunEnd":I
    iput-wide v0, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->nextFragmentDecodeTime:J

    .line 1000
    return v32
.end method

.method private static parseTruns(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;JI)V
    .locals 16
    .param p0, "traf"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .param p1, "trackBundle"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;
    .param p2, "decodeTime"    # J
    .param p4, "flags"    # I

    .line 756
    move-object/from16 v0, p1

    const/4 v1, 0x0

    .line 757
    .local v1, "trunCount":I
    const/4 v2, 0x0

    .line 758
    .local v2, "totalSampleCount":I
    move-object/from16 v7, p0

    iget-object v8, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->leafChildren:Ljava/util/List;

    .line 759
    .local v8, "leafChildren":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;>;"
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    .line 760
    .local v9, "leafChildrenSize":I
    const/4 v3, 0x0

    move v10, v1

    move v11, v2

    .end local v1    # "trunCount":I
    .end local v2    # "totalSampleCount":I
    .local v3, "i":I
    .local v10, "trunCount":I
    .local v11, "totalSampleCount":I
    :goto_0
    const v12, 0x7472756e

    if-ge v3, v9, :cond_1

    .line 761
    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    .line 762
    .local v1, "atom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->type:I

    if-ne v2, v12, :cond_0

    .line 763
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 764
    .local v2, "trunData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    const/16 v4, 0xc

    invoke-virtual {v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 765
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v4

    .line 766
    .local v4, "trunSampleCount":I
    if-lez v4, :cond_0

    .line 767
    add-int/2addr v11, v4

    .line 768
    add-int/lit8 v10, v10, 0x1

    .line 760
    .end local v1    # "atom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .end local v2    # "trunData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .end local v4    # "trunSampleCount":I
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 772
    .end local v3    # "i":I
    :cond_1
    const/4 v1, 0x0

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->currentTrackRunIndex:I

    .line 773
    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->currentSampleInTrackRun:I

    .line 774
    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->currentSampleIndex:I

    .line 775
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->fragment:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;

    invoke-virtual {v1, v10, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->initTables(II)V

    .line 777
    const/4 v1, 0x0

    .line 778
    .local v1, "trunIndex":I
    const/4 v2, 0x0

    .line 779
    .local v2, "trunStartPosition":I
    const/4 v3, 0x0

    move v6, v2

    move v13, v3

    .end local v2    # "trunStartPosition":I
    .local v6, "trunStartPosition":I
    .local v13, "i":I
    :goto_1
    if-ge v13, v9, :cond_3

    .line 780
    invoke-interface {v8, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    .line 781
    .local v14, "trun":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    iget v2, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->type:I

    if-ne v2, v12, :cond_2

    .line 782
    add-int/lit8 v15, v1, 0x1

    .end local v1    # "trunIndex":I
    .local v15, "trunIndex":I
    iget-object v5, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;->data:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    move-wide/from16 v2, p2

    move/from16 v4, p4

    .restart local v1    # "trunIndex":I
    invoke-static/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parseTrun(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;IJILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)I

    move-result v1

    move v6, v1

    move v1, v15

    .line 779
    .end local v14    # "trun":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .end local v15    # "trunIndex":I
    :cond_2
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p1

    goto :goto_1

    .line 786
    .end local v13    # "i":I
    :cond_3
    return-void
.end method

.method private static parseUuid(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;[B)V
    .locals 2
    .param p0, "uuid"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "out"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;
    .param p2, "extendedTypeScratch"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 1005
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1006
    const/4 v0, 0x0

    const/16 v1, 0x10

    invoke-virtual {p0, p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 1009
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->PIFF_SAMPLE_ENCRYPTION_BOX_EXTENDED_TYPE:[B

    invoke-static {p2, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1010
    return-void

    .line 1016
    :cond_0
    invoke-static {p0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parseSenc(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;)V

    .line 1017
    return-void
.end method

.method private processAtomEnded(J)V
    .locals 2
    .param p1, "atomEndPosition"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 433
    nop

    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->endPosition:J

    cmp-long v0, v0, p1

    if-nez v0, :cond_0

    .line 434
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->onContainerAtomRead(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;)V

    goto :goto_0

    .line 436
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->enterReadingAtomHeaderState()V

    .line 437
    return-void
.end method

.method private readAtomHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z
    .locals 10
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 334
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeaderBytesRead:I

    const/16 v1, 0x8

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_1

    .line 336
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-interface {p1, v0, v2, v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BIIZ)Z

    move-result v0

    if-nez v0, :cond_0

    .line 337
    return v2

    .line 339
    :cond_0
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeaderBytesRead:I

    .line 340
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 341
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v4

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomSize:J

    .line 342
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomType:I

    .line 345
    :cond_1
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomSize:J

    const-wide/16 v6, 0x1

    cmp-long v0, v4, v6

    if-nez v0, :cond_2

    .line 347
    const/16 v0, 0x8

    .line 348
    .local v0, "headerBytesRemaining":I
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-interface {p1, v4, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 349
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeaderBytesRead:I

    add-int/2addr v4, v0

    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeaderBytesRead:I

    .line 350
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedLongToLong()J

    move-result-wide v4

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomSize:J

    .end local v0    # "headerBytesRemaining":I
    goto :goto_0

    .line 351
    :cond_2
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomSize:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-nez v0, :cond_4

    .line 354
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v4

    .line 355
    .local v4, "endPosition":J
    const-wide/16 v6, -0x1

    cmp-long v0, v4, v6

    if-nez v0, :cond_3

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 356
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->endPosition:J

    .line 358
    :cond_3
    cmp-long v0, v4, v6

    if-eqz v0, :cond_5

    .line 359
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v6

    sub-long v6, v4, v6

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeaderBytesRead:I

    int-to-long v8, v0

    add-long/2addr v6, v8

    iput-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomSize:J

    goto :goto_1

    .line 351
    .end local v4    # "endPosition":J
    :cond_4
    :goto_0
    nop

    .line 363
    :cond_5
    :goto_1
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomSize:J

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeaderBytesRead:I

    int-to-long v6, v0

    cmp-long v0, v4, v6

    if-ltz v0, :cond_f

    .line 367
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v4

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeaderBytesRead:I

    int-to-long v6, v0

    sub-long/2addr v4, v6

    .line 368
    .local v4, "atomPosition":J
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomType:I

    const v6, 0x6d6f6f66

    if-ne v0, v6, :cond_6

    .line 370
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    .line 371
    .local v0, "trackCount":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_2
    if-ge v6, v0, :cond_6

    .line 372
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    invoke-virtual {v7, v6}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    iget-object v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->fragment:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;

    .line 373
    .local v7, "fragment":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;
    iput-wide v4, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->atomPosition:J

    .line 374
    iput-wide v4, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->auxiliaryDataPosition:J

    .line 375
    iput-wide v4, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->dataPosition:J

    .line 371
    .end local v7    # "fragment":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 379
    .end local v0    # "trackCount":I
    .end local v6    # "i":I
    :cond_6
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomType:I

    const v6, 0x6d646174

    const/4 v7, 0x0

    if-ne v0, v6, :cond_8

    .line 380
    iput-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    .line 381
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomSize:J

    add-long/2addr v0, v4

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->endOfMdatPosition:J

    .line 382
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->haveOutputSeekMap:Z

    if-nez v0, :cond_7

    .line 384
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$Unseekable;

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->durationUs:J

    invoke-direct {v1, v6, v7, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$Unseekable;-><init>(JJ)V

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V

    .line 385
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->haveOutputSeekMap:Z

    .line 387
    :cond_7
    const/4 v0, 0x2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parserState:I

    .line 388
    return v3

    .line 391
    :cond_8
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomType:I

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->shouldParseContainerAtom(I)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 392
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v0

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomSize:J

    add-long/2addr v0, v6

    const-wide/16 v6, 0x8

    sub-long/2addr v0, v6

    .line 393
    .local v0, "endPosition":J
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomType:I

    invoke-direct {v6, v7, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;-><init>(IJ)V

    invoke-virtual {v2, v6}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 394
    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomSize:J

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeaderBytesRead:I

    int-to-long v8, v2

    cmp-long v2, v6, v8

    if-nez v2, :cond_9

    .line 395
    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->processAtomEnded(J)V

    goto :goto_3

    .line 398
    :cond_9
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->enterReadingAtomHeaderState()V

    .line 400
    .end local v0    # "endPosition":J
    :goto_3
    goto :goto_4

    :cond_a
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomType:I

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->shouldParseLeafAtom(I)Z

    move-result v0

    const-wide/32 v8, 0x7fffffff

    if-eqz v0, :cond_d

    .line 401
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeaderBytesRead:I

    if-ne v0, v1, :cond_c

    .line 404
    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomSize:J

    cmp-long v0, v6, v8

    if-gtz v0, :cond_b

    .line 407
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomSize:J

    long-to-int v6, v6

    invoke-direct {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 408
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-static {v0, v2, v6, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 409
    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parserState:I

    goto :goto_4

    .line 405
    :cond_b
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v1, "Leaf atom with length > 2147483647 (unsupported)."

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 402
    :cond_c
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v1, "Leaf atom defines extended atom size (unsupported)."

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 411
    :cond_d
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomSize:J

    cmp-long v0, v0, v8

    if-gtz v0, :cond_e

    .line 414
    iput-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 415
    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parserState:I

    .line 418
    :goto_4
    return v3

    .line 412
    :cond_e
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v1, "Skipping atom with length > 2147483647 (unsupported)."

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 364
    .end local v4    # "atomPosition":J
    :cond_f
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v1, "Atom size less than header length (unsupported)."

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private readAtomPayload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V
    .locals 4
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 422
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomSize:J

    long-to-int v0, v0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomHeaderBytesRead:I

    sub-int/2addr v0, v1

    .line 423
    .local v0, "atomPayloadSize":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    if-eqz v1, :cond_0

    .line 424
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/16 v2, 0x8

    invoke-interface {p1, v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 425
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomType:I

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->atomData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;-><init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v2

    invoke-direct {p0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->onLeafAtomRead(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;J)V

    goto :goto_0

    .line 427
    :cond_0
    invoke-interface {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 429
    :goto_0
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->processAtomEnded(J)V

    .line 430
    return-void
.end method

.method private readEncryptionData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V
    .locals 8
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1166
    const/4 v0, 0x0

    .line 1167
    .local v0, "nextTrackBundle":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;
    const-wide v1, 0x7fffffffffffffffL

    .line 1168
    .local v1, "nextDataOffset":J
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    .line 1169
    .local v3, "trackBundlesSize":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-ge v4, v3, :cond_1

    .line 1170
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->fragment:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;

    .line 1171
    .local v5, "trackFragment":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;
    iget-boolean v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->sampleEncryptionDataNeedsFill:Z

    if-eqz v6, :cond_0

    iget-wide v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->auxiliaryDataPosition:J

    cmp-long v6, v6, v1

    if-gez v6, :cond_0

    .line 1173
    iget-wide v1, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->auxiliaryDataPosition:J

    .line 1174
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    invoke-virtual {v6, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    move-object v0, v6

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    .line 1169
    .end local v5    # "trackFragment":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1177
    .end local v4    # "i":I
    :cond_1
    if-nez v0, :cond_2

    .line 1178
    const/4 v4, 0x3

    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parserState:I

    .line 1179
    return-void

    .line 1181
    :cond_2
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v4

    sub-long v4, v1, v4

    long-to-int v4, v4

    .line 1182
    .local v4, "bytesToSkip":I
    if-ltz v4, :cond_3

    .line 1185
    invoke-interface {p1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 1186
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->fragment:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;

    invoke-virtual {v5, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->fillEncryptionData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V

    .line 1187
    return-void

    .line 1183
    :cond_3
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v6, "Offset to encryption data was negative."

    invoke-direct {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v5
.end method

.method private readSample(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z
    .locals 18
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1206
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parserState:I

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x3

    if-ne v2, v7, :cond_8

    .line 1207
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    if-nez v2, :cond_3

    .line 1208
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->getNextFragmentRun(Landroid/util/SparseArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    move-result-object v2

    .line 1209
    .local v2, "currentTrackBundle":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;
    if-nez v2, :cond_1

    .line 1212
    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->endOfMdatPosition:J

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v7

    sub-long/2addr v3, v7

    long-to-int v3, v3

    .line 1213
    .local v3, "bytesToSkip":I
    if-ltz v3, :cond_0

    .line 1216
    invoke-interface {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 1217
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->enterReadingAtomHeaderState()V

    .line 1218
    return v6

    .line 1214
    :cond_0
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v5, "Offset to end of mdat was negative."

    invoke-direct {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 1221
    .end local v3    # "bytesToSkip":I
    :cond_1
    iget-object v8, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->fragment:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;

    iget-object v8, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->trunDataPosition:[J

    iget v9, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->currentTrackRunIndex:I

    aget-wide v9, v8, v9

    .line 1224
    .local v9, "nextDataPosition":J
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v11

    sub-long v11, v9, v11

    long-to-int v8, v11

    .line 1225
    .local v8, "bytesToSkip":I
    if-gez v8, :cond_2

    .line 1227
    const-string v11, "FragmentedMp4Extractor"

    const-string v12, "Ignoring negative offset to sample data."

    invoke-static {v11, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1228
    const/4 v8, 0x0

    .line 1230
    :cond_2
    invoke-interface {v1, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 1231
    iput-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    .line 1234
    .end local v2    # "currentTrackBundle":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;
    .end local v8    # "bytesToSkip":I
    .end local v9    # "nextDataPosition":J
    :cond_3
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->fragment:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->sampleSizeTable:[I

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    iget v8, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->currentSampleIndex:I

    aget v2, v2, v8

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleSize:I

    .line 1237
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->currentSampleIndex:I

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    iget v8, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->firstSampleToOutputIndex:I

    if-ge v2, v8, :cond_5

    .line 1238
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleSize:I

    invoke-interface {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 1239
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;)V

    .line 1240
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->next()Z

    move-result v2

    if-nez v2, :cond_4

    .line 1241
    iput-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    .line 1243
    :cond_4
    iput v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parserState:I

    .line 1244
    return v5

    .line 1247
    :cond_5
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->track:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->sampleTransformation:I

    if-ne v2, v5, :cond_6

    .line 1248
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleSize:I

    const/16 v8, 0x8

    sub-int/2addr v2, v8

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleSize:I

    .line 1249
    invoke-interface {v1, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 1252
    :cond_6
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->track:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    const-string v8, "audio/ac4"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 1260
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    .line 1252
    if-eqz v2, :cond_7

    .line 1254
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleSize:I

    .line 1255
    const/4 v9, 0x7

    invoke-virtual {v8, v2, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->outputSampleEncryptionData(II)I

    move-result v2

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleBytesWritten:I

    .line 1256
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleSize:I

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v2, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util;->getAc4SampleHeader(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    .line 1257
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-interface {v2, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 1258
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleBytesWritten:I

    add-int/2addr v2, v9

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleBytesWritten:I

    goto :goto_0

    .line 1260
    :cond_7
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleSize:I

    .line 1261
    invoke-virtual {v8, v2, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->outputSampleEncryptionData(II)I

    move-result v2

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleBytesWritten:I

    .line 1263
    :goto_0
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleSize:I

    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleBytesWritten:I

    add-int/2addr v2, v8

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleSize:I

    .line 1264
    iput v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parserState:I

    .line 1265
    iput v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleCurrentNalBytesRemaining:I

    .line 1268
    :cond_8
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->fragment:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;

    .line 1269
    .local v2, "fragment":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    iget-object v8, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->track:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    .line 1270
    .local v8, "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    iget-object v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 1271
    .local v10, "output":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    iget v9, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->currentSampleIndex:I

    .line 1272
    .local v9, "sampleIndex":I
    invoke-virtual {v2, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->getSamplePresentationTime(I)J

    move-result-wide v11

    const-wide/16 v13, 0x3e8

    mul-long/2addr v11, v13

    .line 1273
    .local v11, "sampleTimeUs":J
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    if-eqz v13, :cond_9

    .line 1274
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    invoke-virtual {v13, v11, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->adjustSampleTimestamp(J)J

    move-result-wide v11

    .line 1276
    :cond_9
    iget v13, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->nalUnitLengthFieldLength:I

    if-eqz v13, :cond_10

    .line 1279
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->nalPrefix:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v13, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    .line 1280
    .local v13, "nalPrefixData":[B
    aput-byte v6, v13, v6

    .line 1281
    aput-byte v6, v13, v5

    .line 1282
    const/4 v14, 0x2

    aput-byte v6, v13, v14

    .line 1283
    iget v14, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->nalUnitLengthFieldLength:I

    add-int/2addr v14, v5

    .line 1284
    .local v14, "nalUnitPrefixLength":I
    iget v15, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->nalUnitLengthFieldLength:I

    rsub-int/lit8 v15, v15, 0x4

    .line 1288
    .local v15, "nalUnitLengthFieldLengthDiff":I
    :goto_1
    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleBytesWritten:I

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleSize:I

    if-ge v7, v3, :cond_f

    .line 1289
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleCurrentNalBytesRemaining:I

    if-nez v3, :cond_d

    .line 1291
    invoke-interface {v1, v13, v15, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 1292
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->nalPrefix:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v3, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1293
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->nalPrefix:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v3

    .line 1294
    .local v3, "nalLengthInt":I
    if-lt v3, v5, :cond_c

    .line 1297
    add-int/lit8 v7, v3, -0x1

    iput v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleCurrentNalBytesRemaining:I

    .line 1299
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->nalStartCode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v7, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1300
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->nalStartCode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-interface {v10, v7, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 1302
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->nalPrefix:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-interface {v10, v7, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 1303
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->cea608TrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    array-length v7, v7

    if-lez v7, :cond_a

    iget-object v7, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    move/from16 v16, v4

    aget-byte v4, v13, v16

    .line 1304
    invoke-static {v7, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->isNalUnitSei(Ljava/lang/String;B)Z

    move-result v4

    if-eqz v4, :cond_b

    move v4, v5

    goto :goto_2

    .line 1303
    :cond_a
    move/from16 v16, v4

    .line 1304
    :cond_b
    move v4, v6

    :goto_2
    iput-boolean v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->processSeiNalUnitPayload:Z

    .line 1305
    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleBytesWritten:I

    add-int/lit8 v4, v4, 0x5

    iput v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleBytesWritten:I

    .line 1306
    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleSize:I

    add-int/2addr v4, v15

    iput v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleSize:I

    .line 1307
    .end local v3    # "nalLengthInt":I
    move/from16 v4, v16

    const/4 v3, 0x0

    const/4 v7, 0x3

    goto :goto_1

    .line 1295
    .restart local v3    # "nalLengthInt":I
    :cond_c
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v5, "Invalid NAL length"

    invoke-direct {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 1309
    .end local v3    # "nalLengthInt":I
    :cond_d
    move/from16 v16, v4

    iget-boolean v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->processSeiNalUnitPayload:Z

    if-eqz v3, :cond_e

    .line 1311
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->nalBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleCurrentNalBytesRemaining:I

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 1312
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->nalBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleCurrentNalBytesRemaining:I

    invoke-interface {v1, v3, v6, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 1313
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->nalBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleCurrentNalBytesRemaining:I

    invoke-interface {v10, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 1314
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleCurrentNalBytesRemaining:I

    .line 1316
    .local v3, "writtenBytes":I
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->nalBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->nalBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v7

    invoke-static {v4, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->unescapeStream([BI)I

    move-result v4

    .line 1318
    .local v4, "unescapedLength":I
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->nalBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    move/from16 v17, v5

    iget-object v5, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    const-string/jumbo v6, "video/hevc"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v7, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 1319
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->nalBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v5, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setLimit(I)V

    .line 1320
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->nalBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->cea608TrackOutputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-static {v11, v12, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/CeaUtil;->consume(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;)V

    .line 1321
    .end local v4    # "unescapedLength":I
    goto :goto_3

    .line 1323
    .end local v3    # "writtenBytes":I
    :cond_e
    move/from16 v17, v5

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleCurrentNalBytesRemaining:I

    const/4 v4, 0x0

    invoke-interface {v10, v1, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;IZ)I

    move-result v3

    .line 1325
    .restart local v3    # "writtenBytes":I
    :goto_3
    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleBytesWritten:I

    add-int/2addr v4, v3

    iput v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleBytesWritten:I

    .line 1326
    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleCurrentNalBytesRemaining:I

    sub-int/2addr v4, v3

    iput v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleCurrentNalBytesRemaining:I

    .line 1327
    .end local v3    # "writtenBytes":I
    move/from16 v4, v16

    move/from16 v5, v17

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x3

    goto/16 :goto_1

    .line 1288
    :cond_f
    move/from16 v17, v5

    .line 1329
    .end local v13    # "nalPrefixData":[B
    .end local v14    # "nalUnitPrefixLength":I
    .end local v15    # "nalUnitLengthFieldLengthDiff":I
    const/4 v4, 0x0

    goto :goto_5

    .line 1276
    :cond_10
    move/from16 v17, v5

    .line 1330
    :goto_4
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleBytesWritten:I

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleSize:I

    if-ge v3, v4, :cond_11

    .line 1331
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleSize:I

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleBytesWritten:I

    sub-int/2addr v3, v4

    const/4 v4, 0x0

    invoke-interface {v10, v1, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;IZ)I

    move-result v3

    .line 1332
    .restart local v3    # "writtenBytes":I
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleBytesWritten:I

    add-int/2addr v5, v3

    iput v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleBytesWritten:I

    .line 1333
    .end local v3    # "writtenBytes":I
    goto :goto_4

    .line 1330
    :cond_11
    const/4 v4, 0x0

    .line 1336
    :goto_5
    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackFragment;->sampleIsSyncFrameTable:[Z

    aget-boolean v3, v3, v9

    if-eqz v3, :cond_12

    .line 1337
    move/from16 v6, v17

    goto :goto_6

    :cond_12
    move v6, v4

    .line 1340
    .local v6, "sampleFlags":I
    :goto_6
    const/4 v3, 0x0

    .line 1341
    .local v3, "cryptoData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;

    move-result-object v4

    .line 1342
    .local v4, "encryptionBox":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;
    if-eqz v4, :cond_13

    .line 1343
    const/high16 v5, 0x40000000    # 2.0f

    or-int/2addr v6, v5

    .line 1344
    iget-object v3, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackEncryptionBox;->cryptoData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    move-object/from16 v16, v3

    move v13, v6

    goto :goto_7

    .line 1342
    :cond_13
    move-object/from16 v16, v3

    move v13, v6

    .line 1347
    .end local v3    # "cryptoData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;
    .end local v6    # "sampleFlags":I
    .local v13, "sampleFlags":I
    .local v16, "cryptoData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;
    :goto_7
    iget v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sampleSize:I

    const/4 v15, 0x0

    invoke-interface/range {v10 .. v16}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleMetadata(JIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V

    .line 1350
    invoke-direct {v0, v11, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->outputPendingMetadataSamples(J)V

    .line 1351
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->next()Z

    move-result v3

    if-nez v3, :cond_14

    .line 1352
    const/4 v3, 0x0

    iput-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->currentTrackBundle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    .line 1354
    :cond_14
    const/4 v3, 0x3

    iput v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parserState:I

    .line 1355
    return v17
.end method

.method private static shouldParseContainerAtom(I)Z
    .locals 1
    .param p0, "atom"    # I

    .line 1437
    const v0, 0x6d6f6f76

    if-eq p0, v0, :cond_1

    const v0, 0x7472616b

    if-eq p0, v0, :cond_1

    const v0, 0x6d646961

    if-eq p0, v0, :cond_1

    const v0, 0x6d696e66

    if-eq p0, v0, :cond_1

    const v0, 0x7374626c

    if-eq p0, v0, :cond_1

    const v0, 0x6d6f6f66

    if-eq p0, v0, :cond_1

    const v0, 0x74726166

    if-eq p0, v0, :cond_1

    const v0, 0x6d766578

    if-eq p0, v0, :cond_1

    const v0, 0x65647473

    if-ne p0, v0, :cond_0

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

.method private static shouldParseLeafAtom(I)Z
    .locals 1
    .param p0, "atom"    # I

    .line 1426
    const v0, 0x68646c72    # 4.3148E24f

    if-eq p0, v0, :cond_1

    const v0, 0x6d646864

    if-eq p0, v0, :cond_1

    const v0, 0x6d766864

    if-eq p0, v0, :cond_1

    const v0, 0x73696478

    if-eq p0, v0, :cond_1

    const v0, 0x73747364

    if-eq p0, v0, :cond_1

    const v0, 0x74666474

    if-eq p0, v0, :cond_1

    const v0, 0x74666864

    if-eq p0, v0, :cond_1

    const v0, 0x746b6864

    if-eq p0, v0, :cond_1

    const v0, 0x74726578

    if-eq p0, v0, :cond_1

    const v0, 0x7472756e

    if-eq p0, v0, :cond_1

    const v0, 0x70737368    # 3.013775E29f

    if-eq p0, v0, :cond_1

    const v0, 0x7361697a

    if-eq p0, v0, :cond_1

    const v0, 0x7361696f

    if-eq p0, v0, :cond_1

    const v0, 0x73656e63

    if-eq p0, v0, :cond_1

    const v0, 0x75756964

    if-eq p0, v0, :cond_1

    const v0, 0x73626770

    if-eq p0, v0, :cond_1

    const v0, 0x73677064

    if-eq p0, v0, :cond_1

    const v0, 0x656c7374

    if-eq p0, v0, :cond_1

    const v0, 0x6d656864

    if-eq p0, v0, :cond_1

    const v0, 0x656d7367

    if-ne p0, v0, :cond_0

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


# virtual methods
.method public init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;)V
    .locals 4
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 276
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 277
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sideloadedTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    if-eqz v0, :cond_0

    .line 278
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sideloadedTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->type:I

    const/4 v2, 0x0

    invoke-interface {p1, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->track(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;)V

    .line 279
    .local v0, "bundle":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->sideloadedTrack:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;

    invoke-direct {v3, v2, v2, v2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;-><init>(IIII)V

    invoke-virtual {v0, v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/DefaultSampleValues;)V

    .line 280
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    invoke-virtual {v1, v2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 281
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->maybeInitExtraTracks()V

    .line 282
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->endTracks()V

    .line 284
    .end local v0    # "bundle":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;
    :cond_0
    return-void
.end method

.method protected modifyTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    .locals 0
    .param p1, "track"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    .line 528
    return-object p1
.end method

.method public read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 1
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "seekPosition"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 308
    nop

    :cond_0
    :goto_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->parserState:I

    packed-switch v0, :pswitch_data_0

    .line 321
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->readSample(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 322
    const/4 v0, 0x0

    return v0

    .line 318
    :pswitch_0
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->readEncryptionData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V

    .line 319
    goto :goto_0

    .line 315
    :pswitch_1
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->readAtomPayload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V

    .line 316
    goto :goto_0

    .line 310
    :pswitch_2
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->readAtomHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 311
    const/4 v0, -0x1

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public release()V
    .locals 0

    .line 302
    return-void
.end method

.method public seek(JJ)V
    .locals 3
    .param p1, "position"    # J
    .param p3, "timeUs"    # J

    .line 288
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    .line 289
    .local v0, "trackCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 290
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->trackBundles:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor$TrackBundle;->reset()V

    .line 289
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 292
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->pendingMetadataSampleInfos:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->clear()V

    .line 293
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->pendingMetadataSampleBytes:I

    .line 294
    iput-wide p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->pendingSeekTimeUs:J

    .line 295
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->clear()V

    .line 296
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;->enterReadingAtomHeaderState()V

    .line 297
    return-void
.end method

.method public sniff(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z
    .locals 1
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 271
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Sniffer;->sniffFragmented(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v0

    return v0
.end method
