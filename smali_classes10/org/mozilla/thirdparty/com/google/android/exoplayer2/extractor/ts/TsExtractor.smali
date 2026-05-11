.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;
.super Ljava/lang/Object;
.source "TsExtractor.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PatReader;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$Mode;
    }
.end annotation


# static fields
.field private static final AC3_FORMAT_IDENTIFIER:J = 0x41432d33L

.field private static final AC4_FORMAT_IDENTIFIER:J = 0x41432d34L

.field private static final BUFFER_SIZE:I = 0x24b8

.field private static final E_AC3_FORMAT_IDENTIFIER:J = 0x45414333L

.field public static final FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

.field private static final HEVC_FORMAT_IDENTIFIER:J = 0x48455643L

.field private static final MAX_PID_PLUS_ONE:I = 0x2000

.field public static final MODE_HLS:I = 0x2

.field public static final MODE_MULTI_PMT:I = 0x0

.field public static final MODE_SINGLE_PMT:I = 0x1

.field private static final SNIFF_TS_PACKET_COUNT:I = 0x5

.field public static final TS_PACKET_SIZE:I = 0xbc

.field private static final TS_PAT_PID:I = 0x0

.field public static final TS_STREAM_TYPE_AAC_ADTS:I = 0xf

.field public static final TS_STREAM_TYPE_AAC_LATM:I = 0x11

.field public static final TS_STREAM_TYPE_AC3:I = 0x81

.field public static final TS_STREAM_TYPE_AC4:I = 0xac

.field public static final TS_STREAM_TYPE_DTS:I = 0x8a

.field public static final TS_STREAM_TYPE_DVBSUBS:I = 0x59

.field public static final TS_STREAM_TYPE_E_AC3:I = 0x87

.field public static final TS_STREAM_TYPE_H262:I = 0x2

.field public static final TS_STREAM_TYPE_H264:I = 0x1b

.field public static final TS_STREAM_TYPE_H265:I = 0x24

.field public static final TS_STREAM_TYPE_HDMV_DTS:I = 0x82

.field public static final TS_STREAM_TYPE_ID3:I = 0x15

.field public static final TS_STREAM_TYPE_MPA:I = 0x3

.field public static final TS_STREAM_TYPE_MPA_LSF:I = 0x4

.field public static final TS_STREAM_TYPE_SPLICE_INFO:I = 0x86

.field public static final TS_SYNC_BYTE:I = 0x47


# instance fields
.field private bytesSinceLastSync:I

.field private final continuityCounters:Landroid/util/SparseIntArray;

.field private final durationReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;

.field private hasOutputSeekMap:Z

.field private id3Reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;

.field private final mode:I

.field private output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

.field private final payloadReaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$Factory;

.field private pcrPid:I

.field private pendingSeekToStart:Z

.field private remainingPmts:I

.field private final timestampAdjusters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;",
            ">;"
        }
    .end annotation
.end field

.field private final trackIds:Landroid/util/SparseBooleanArray;

.field private final trackPids:Landroid/util/SparseBooleanArray;

.field private tracksEnded:Z

.field private tsBinarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsBinarySearchSeeker;

.field private final tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final tsPayloadReaders:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 57
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 134
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;-><init>(I)V

    .line 135
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .param p1, "defaultTsPayloadReaderFlags"    # I

    .line 142
    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;-><init>(II)V

    .line 143
    return-void
.end method

.method public constructor <init>(II)V
    .locals 3
    .param p1, "mode"    # I
    .param p2, "defaultTsPayloadReaderFlags"    # I

    .line 152
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;-><init>(J)V

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;

    invoke-direct {v1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;-><init>(I)V

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;-><init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$Factory;)V

    .line 156
    return-void
.end method

.method public constructor <init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$Factory;)V
    .locals 3
    .param p1, "mode"    # I
    .param p2, "timestampAdjuster"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    .param p3, "payloadReaderFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$Factory;

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    invoke-static {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$Factory;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->payloadReaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$Factory;

    .line 169
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->mode:I

    .line 170
    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 173
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->timestampAdjusters:Ljava/util/List;

    .line 174
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->timestampAdjusters:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 171
    :cond_1
    :goto_0
    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->timestampAdjusters:Ljava/util/List;

    .line 176
    :goto_1
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v1, 0x24b8

    new-array v1, v1, [B

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([BI)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 177
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->trackIds:Landroid/util/SparseBooleanArray;

    .line 178
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->trackPids:Landroid/util/SparseBooleanArray;

    .line 179
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPayloadReaders:Landroid/util/SparseArray;

    .line 180
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->continuityCounters:Landroid/util/SparseIntArray;

    .line 181
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->durationReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;

    .line 182
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->pcrPid:I

    .line 183
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->resetPayloadReaders()V

    .line 184
    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Landroid/util/SparseArray;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    .line 54
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPayloadReaders:Landroid/util/SparseArray;

    return-object v0
.end method

.method static synthetic access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)I
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    .line 54
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->remainingPmts:I

    return v0
.end method

.method static synthetic access$1000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Z
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    .line 54
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tracksEnded:Z

    return v0
.end method

.method static synthetic access$1002(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;Z)Z
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;
    .param p1, "x1"    # Z

    .line 54
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tracksEnded:Z

    return p1
.end method

.method static synthetic access$102(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;I)I
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;
    .param p1, "x1"    # I

    .line 54
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->remainingPmts:I

    return p1
.end method

.method static synthetic access$108(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)I
    .locals 2
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    .line 54
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->remainingPmts:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->remainingPmts:I

    return v0
.end method

.method static synthetic access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)I
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    .line 54
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->mode:I

    return v0
.end method

.method static synthetic access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    .line 54
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->timestampAdjusters:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$402(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;I)I
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;
    .param p1, "x1"    # I

    .line 54
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->pcrPid:I

    return p1
.end method

.method static synthetic access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    .line 54
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->id3Reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;

    return-object v0
.end method

.method static synthetic access$502(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;
    .param p1, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;

    .line 54
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->id3Reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;

    return-object p1
.end method

.method static synthetic access$600(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$Factory;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    .line 54
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->payloadReaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$Factory;

    return-object v0
.end method

.method static synthetic access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    .line 54
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    return-object v0
.end method

.method static synthetic access$800(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Landroid/util/SparseBooleanArray;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    .line 54
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->trackIds:Landroid/util/SparseBooleanArray;

    return-object v0
.end method

.method static synthetic access$900(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Landroid/util/SparseBooleanArray;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    .line 54
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->trackPids:Landroid/util/SparseBooleanArray;

    return-object v0
.end method

.method private fillBufferWithAtLeastOnePacket(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z
    .locals 7
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 373
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    .line 375
    .local v0, "data":[B
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v1

    rsub-int v1, v1, 0x24b8

    const/4 v2, 0x0

    const/16 v3, 0xbc

    if-ge v1, v3, :cond_1

    .line 376
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v1

    .line 377
    .local v1, "bytesLeft":I
    if-lez v1, :cond_0

    .line 378
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v4

    invoke-static {v0, v4, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 380
    :cond_0
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v4, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset([BI)V

    .line 383
    .end local v1    # "bytesLeft":I
    :cond_1
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v1

    if-ge v1, v3, :cond_3

    .line 384
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    .line 385
    .local v1, "limit":I
    rsub-int v4, v1, 0x24b8

    invoke-interface {p1, v0, v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->read([BII)I

    move-result v4

    .line 386
    .local v4, "read":I
    const/4 v5, -0x1

    if-ne v4, v5, :cond_2

    .line 387
    return v2

    .line 389
    :cond_2
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    add-int v6, v1, v4

    invoke-virtual {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setLimit(I)V

    .line 390
    .end local v1    # "limit":I
    .end local v4    # "read":I
    goto :goto_0

    .line 391
    :cond_3
    const/4 v1, 0x1

    return v1
.end method

.method private findEndOfFirstTsPacketInBuffer()I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 401
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 402
    .local v0, "searchStart":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    .line 403
    .local v1, "limit":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-static {v2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsUtil;->findSyncBytePosition([BII)I

    move-result v2

    .line 406
    .local v2, "syncBytePosition":I
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 407
    add-int/lit16 v3, v2, 0xbc

    .line 408
    .local v3, "endOfPacket":I
    if-le v3, v1, :cond_1

    .line 409
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->bytesSinceLastSync:I

    sub-int v5, v2, v0

    add-int/2addr v4, v5

    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->bytesSinceLastSync:I

    .line 410
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->mode:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_2

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->bytesSinceLastSync:I

    const/16 v5, 0x178

    if-gt v4, v5, :cond_0

    goto :goto_0

    .line 411
    :cond_0
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v5, "Cannot find sync byte. Most likely not a Transport Stream."

    invoke-direct {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 415
    :cond_1
    const/4 v4, 0x0

    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->bytesSinceLastSync:I

    .line 417
    :cond_2
    :goto_0
    return v3
.end method

.method static synthetic lambda$static$0()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    .locals 3

    .line 57
    const/4 v0, 0x1

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    return-object v0
.end method

.method private maybeOutputSeekMap(J)V
    .locals 8
    .param p1, "inputLength"    # J

    .line 355
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->hasOutputSeekMap:Z

    if-nez v0, :cond_1

    .line 356
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->hasOutputSeekMap:Z

    .line 357
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->durationReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->getDurationUs()J

    move-result-wide v0

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 358
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsBinarySearchSeeker;

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->durationReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;

    .line 360
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->getPcrTimestampAdjuster()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    move-result-object v2

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->durationReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;

    .line 361
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->getDurationUs()J

    move-result-wide v3

    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->pcrPid:I

    move-wide v5, p1

    .end local p1    # "inputLength":J
    .local v5, "inputLength":J
    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsBinarySearchSeeker;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;JJI)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsBinarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsBinarySearchSeeker;

    .line 364
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsBinarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsBinarySearchSeeker;

    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsBinarySearchSeeker;->getSeekMap()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V

    goto :goto_0

    .line 366
    .end local v5    # "inputLength":J
    .restart local p1    # "inputLength":J
    :cond_0
    move-wide v5, p1

    .end local p1    # "inputLength":J
    .restart local v5    # "inputLength":J
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    new-instance p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$Unseekable;

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->durationReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->getDurationUs()J

    move-result-wide v0

    invoke-direct {p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$Unseekable;-><init>(J)V

    invoke-interface {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V

    goto :goto_0

    .line 355
    .end local v5    # "inputLength":J
    .restart local p1    # "inputLength":J
    :cond_1
    move-wide v5, p1

    .line 369
    .end local p1    # "inputLength":J
    .restart local v5    # "inputLength":J
    :goto_0
    return-void
.end method

.method private resetPayloadReaders()V
    .locals 6

    .line 427
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->trackIds:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0}, Landroid/util/SparseBooleanArray;->clear()V

    .line 428
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPayloadReaders:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 429
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->payloadReaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$Factory;

    .line 430
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$Factory;->createInitialPayloadReaders()Landroid/util/SparseArray;

    move-result-object v0

    .line 431
    .local v0, "initialPayloadReaders":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;>;"
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 432
    .local v1, "initialPayloadReadersSize":I
    const/4 v2, 0x0

    .line 435
    .local v2, "i":I
    :goto_0
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPayloadReaders:Landroid/util/SparseArray;

    .line 432
    if-ge v2, v1, :cond_0

    .line 433
    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;

    invoke-virtual {v3, v4, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 432
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 435
    .end local v2    # "i":I
    :cond_0
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;

    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PatReader;

    invoke-direct {v4, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PatReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)V

    invoke-direct {v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionPayloadReader;)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 436
    const/4 v2, 0x0

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->id3Reader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;

    .line 437
    return-void
.end method

.method private shouldConsumePacketPayload(I)Z
    .locals 2
    .param p1, "packetPid"    # I

    .line 421
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->mode:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tracksEnded:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->trackPids:Landroid/util/SparseBooleanArray;

    .line 423
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v1, 0x1

    .line 421
    :cond_1
    return v1
.end method


# virtual methods
.method public init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;)V
    .locals 0
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 211
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 212
    return-void
.end method

.method public read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 20
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "seekPosition"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 253
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v3

    .line 254
    .local v3, "inputLength":J
    iget-boolean v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tracksEnded:Z

    const-wide/16 v6, -0x1

    const/4 v8, 0x2

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v5, :cond_3

    .line 255
    cmp-long v5, v3, v6

    if-eqz v5, :cond_0

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->mode:I

    if-eq v5, v8, :cond_0

    move v5, v9

    goto :goto_0

    :cond_0
    move v5, v10

    .line 256
    .local v5, "canReadDuration":Z
    :goto_0
    if-eqz v5, :cond_1

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->durationReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;

    invoke-virtual {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->isDurationReadFinished()Z

    move-result v11

    if-nez v11, :cond_1

    .line 257
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->durationReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;

    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->pcrPid:I

    invoke-virtual {v6, v1, v2, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsDurationReader;->readDuration(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;I)I

    move-result v6

    return v6

    .line 259
    :cond_1
    invoke-direct {v0, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->maybeOutputSeekMap(J)V

    .line 261
    iget-boolean v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->pendingSeekToStart:Z

    if-eqz v11, :cond_2

    .line 262
    iput-boolean v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->pendingSeekToStart:Z

    .line 263
    const-wide/16 v11, 0x0

    invoke-virtual {v0, v11, v12, v11, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->seek(JJ)V

    .line 264
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v13

    cmp-long v13, v13, v11

    if-eqz v13, :cond_2

    .line 265
    iput-wide v11, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;->position:J

    .line 266
    return v9

    .line 270
    :cond_2
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsBinarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsBinarySearchSeeker;

    if-eqz v11, :cond_3

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsBinarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsBinarySearchSeeker;

    invoke-virtual {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsBinarySearchSeeker;->isSeeking()Z

    move-result v11

    if-eqz v11, :cond_3

    .line 271
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsBinarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsBinarySearchSeeker;

    invoke-virtual {v6, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsBinarySearchSeeker;->handlePendingSeek(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result v6

    return v6

    .line 275
    .end local v5    # "canReadDuration":Z
    :cond_3
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->fillBufferWithAtLeastOnePacket(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 276
    const/4 v5, -0x1

    return v5

    .line 279
    :cond_4
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->findEndOfFirstTsPacketInBuffer()I

    move-result v5

    .line 280
    .local v5, "endOfPacket":I
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v11

    .line 281
    .local v11, "limit":I
    if-le v5, v11, :cond_5

    .line 282
    return v10

    .line 285
    :cond_5
    const/4 v12, 0x0

    .line 288
    .local v12, "packetHeaderFlags":I
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v13

    .line 289
    .local v13, "tsPacketHeader":I
    const/high16 v14, 0x800000

    and-int/2addr v14, v13

    if-eqz v14, :cond_6

    .line 291
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v6, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 292
    return v10

    .line 294
    :cond_6
    const/high16 v14, 0x400000

    and-int/2addr v14, v13

    if-eqz v14, :cond_7

    move v14, v9

    goto :goto_1

    :cond_7
    move v14, v10

    :goto_1
    or-int/2addr v12, v14

    .line 296
    const v14, 0x1fff00

    and-int/2addr v14, v13

    shr-int/lit8 v14, v14, 0x8

    .line 298
    .local v14, "pid":I
    and-int/lit8 v15, v13, 0x20

    if-eqz v15, :cond_8

    move v15, v9

    goto :goto_2

    :cond_8
    move v15, v10

    .line 299
    .local v15, "adaptationFieldExists":Z
    :goto_2
    and-int/lit8 v16, v13, 0x10

    if-eqz v16, :cond_9

    move/from16 v16, v9

    goto :goto_3

    :cond_9
    move/from16 v16, v10

    .line 301
    .local v16, "payloadExists":Z
    :goto_3
    if-eqz v16, :cond_a

    move-wide/from16 v17, v6

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPayloadReaders:Landroid/util/SparseArray;

    invoke-virtual {v6, v14}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;

    goto :goto_4

    :cond_a
    move-wide/from16 v17, v6

    const/4 v6, 0x0

    .line 302
    .local v6, "payloadReader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;
    :goto_4
    if-nez v6, :cond_b

    .line 303
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v7, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 304
    return v10

    .line 308
    :cond_b
    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->mode:I

    if-eq v7, v8, :cond_d

    .line 309
    and-int/lit8 v7, v13, 0xf

    .line 310
    .local v7, "continuityCounter":I
    move/from16 v19, v10

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->continuityCounters:Landroid/util/SparseIntArray;

    add-int/lit8 v9, v7, -0x1

    invoke-virtual {v10, v14, v9}, Landroid/util/SparseIntArray;->get(II)I

    move-result v9

    .line 311
    .local v9, "previousCounter":I
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->continuityCounters:Landroid/util/SparseIntArray;

    invoke-virtual {v10, v14, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 312
    if-ne v9, v7, :cond_c

    .line 314
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v8, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 315
    return v19

    .line 316
    :cond_c
    add-int/lit8 v10, v9, 0x1

    and-int/lit8 v10, v10, 0xf

    if-eq v7, v10, :cond_e

    .line 318
    invoke-interface {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;->seek()V

    goto :goto_5

    .line 308
    .end local v7    # "continuityCounter":I
    .end local v9    # "previousCounter":I
    :cond_d
    move/from16 v19, v10

    .line 323
    :cond_e
    :goto_5
    if-eqz v15, :cond_10

    .line 324
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v7

    .line 325
    .local v7, "adaptationFieldLength":I
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v9

    .line 327
    .local v9, "adaptationFieldFlags":I
    nop

    .line 328
    and-int/lit8 v10, v9, 0x40

    if-eqz v10, :cond_f

    .line 329
    move v10, v8

    goto :goto_6

    .line 330
    :cond_f
    move/from16 v10, v19

    :goto_6
    or-int/2addr v12, v10

    .line 331
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    add-int/lit8 v8, v7, -0x1

    invoke-virtual {v10, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 335
    .end local v7    # "adaptationFieldLength":I
    .end local v9    # "adaptationFieldFlags":I
    :cond_10
    iget-boolean v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tracksEnded:Z

    .line 336
    .local v7, "wereTracksEnded":Z
    invoke-direct {v0, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->shouldConsumePacketPayload(I)Z

    move-result v8

    if-eqz v8, :cond_11

    .line 337
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v8, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setLimit(I)V

    .line 338
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-interface {v6, v8, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;->consume(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 339
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v8, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setLimit(I)V

    .line 341
    :cond_11
    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->mode:I

    const/4 v9, 0x2

    if-eq v8, v9, :cond_12

    if-nez v7, :cond_12

    iget-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tracksEnded:Z

    if-eqz v8, :cond_12

    cmp-long v8, v3, v17

    if-eqz v8, :cond_12

    .line 345
    const/4 v8, 0x1

    iput-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->pendingSeekToStart:Z

    .line 348
    :cond_12
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v8, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 349
    return v19
.end method

.method public release()V
    .locals 0

    .line 248
    return-void
.end method

.method public seek(JJ)V
    .locals 11
    .param p1, "position"    # J
    .param p3, "timeUs"    # J

    .line 216
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->mode:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 217
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->timestampAdjusters:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 218
    .local v0, "timestampAdjustersCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    const-wide/16 v4, 0x0

    if-ge v1, v0, :cond_4

    .line 219
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->timestampAdjusters:Ljava/util/List;

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    .line 220
    .local v6, "timestampAdjuster":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    nop

    .line 221
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->getTimestampOffsetUs()J

    move-result-wide v7

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v7, v7, v9

    if-nez v7, :cond_1

    move v7, v3

    goto :goto_2

    :cond_1
    move v7, v2

    .line 222
    .local v7, "hasNotEncounteredFirstTimestamp":Z
    :goto_2
    if-nez v7, :cond_2

    .line 223
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->getTimestampOffsetUs()J

    move-result-wide v8

    cmp-long v4, v8, v4

    if-eqz v4, :cond_3

    .line 224
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->getFirstSampleTimestampUs()J

    move-result-wide v4

    cmp-long v4, v4, p3

    if-eqz v4, :cond_3

    .line 230
    :cond_2
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->reset()V

    .line 231
    invoke-virtual {v6, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->setFirstSampleTimestampUs(J)V

    .line 218
    .end local v6    # "timestampAdjuster":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    .end local v7    # "hasNotEncounteredFirstTimestamp":Z
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 234
    .end local v1    # "i":I
    :cond_4
    cmp-long v1, p3, v4

    if-eqz v1, :cond_5

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsBinarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsBinarySearchSeeker;

    if-eqz v1, :cond_5

    .line 235
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsBinarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsBinarySearchSeeker;

    invoke-virtual {v1, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsBinarySearchSeeker;->setSeekTargetUs(J)V

    .line 237
    :cond_5
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset()V

    .line 238
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->continuityCounters:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    .line 239
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_3
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPayloadReaders:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v1, v3, :cond_6

    .line 240
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPayloadReaders:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;

    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;->seek()V

    .line 239
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 242
    .end local v1    # "i":I
    :cond_6
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->bytesSinceLastSync:I

    .line 243
    return-void
.end method

.method public sniff(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z
    .locals 7
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 190
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->tsPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    .line 191
    .local v0, "buffer":[B
    const/16 v1, 0x3ac

    const/4 v2, 0x0

    invoke-interface {p1, v0, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 192
    const/4 v1, 0x0

    .local v1, "startPosCandidate":I
    :goto_0
    const/16 v3, 0xbc

    if-ge v1, v3, :cond_3

    .line 194
    const/4 v3, 0x1

    .line 195
    .local v3, "isSyncBytePatternCorrect":Z
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    const/4 v5, 0x5

    if-ge v4, v5, :cond_1

    .line 196
    mul-int/lit16 v5, v4, 0xbc

    add-int/2addr v5, v1

    aget-byte v5, v0, v5

    const/16 v6, 0x47

    if-eq v5, v6, :cond_0

    .line 197
    const/4 v3, 0x0

    .line 198
    goto :goto_2

    .line 195
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 201
    .end local v4    # "i":I
    :cond_1
    :goto_2
    if-eqz v3, :cond_2

    .line 202
    invoke-interface {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 203
    const/4 v2, 0x1

    return v2

    .line 192
    .end local v3    # "isSyncBytePatternCorrect":Z
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 206
    .end local v1    # "startPosCandidate":I
    :cond_3
    return v2
.end method
