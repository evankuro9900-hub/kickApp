.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;
.super Ljava/lang/Object;
.source "PsExtractor.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor$PesReader;
    }
.end annotation


# static fields
.field public static final AUDIO_STREAM:I = 0xc0

.field public static final AUDIO_STREAM_MASK:I = 0xe0

.field public static final FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

.field private static final MAX_SEARCH_LENGTH:J = 0x100000L

.field private static final MAX_SEARCH_LENGTH_AFTER_AUDIO_AND_VIDEO_FOUND:J = 0x2000L

.field private static final MAX_STREAM_ID_PLUS_ONE:I = 0x100

.field static final MPEG_PROGRAM_END_CODE:I = 0x1b9

.field static final PACKET_START_CODE_PREFIX:I = 0x1

.field static final PACK_START_CODE:I = 0x1ba

.field public static final PRIVATE_STREAM_1:I = 0xbd

.field static final SYSTEM_HEADER_START_CODE:I = 0x1bb

.field public static final VIDEO_STREAM:I = 0xe0

.field public static final VIDEO_STREAM_MASK:I = 0xf0


# instance fields
.field private final durationReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;

.field private foundAllTracks:Z

.field private foundAudioTrack:Z

.field private foundVideoTrack:Z

.field private hasOutputSeekMap:Z

.field private lastTrackPosition:J

.field private output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

.field private psBinarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsBinarySearchSeeker;

.field private final psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final psPayloadReaders:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor$PesReader;",
            ">;"
        }
    .end annotation
.end field

.field private final timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 75
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;-><init>(J)V

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)V

    .line 76
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)V
    .locals 2
    .param p1, "timestampAdjuster"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    .line 80
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v1, 0x1000

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 81
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPayloadReaders:Landroid/util/SparseArray;

    .line 82
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->durationReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;

    .line 83
    return-void
.end method

.method static synthetic lambda$static$0()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    .locals 3

    .line 39
    const/4 v0, 0x1

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    return-object v0
.end method

.method private maybeOutputSeekMap(J)V
    .locals 7
    .param p1, "inputLength"    # J

    .line 282
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->hasOutputSeekMap:Z

    if-nez v0, :cond_1

    .line 283
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->hasOutputSeekMap:Z

    .line 284
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->durationReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->getDurationUs()J

    move-result-wide v0

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 285
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsBinarySearchSeeker;

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->durationReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;

    .line 287
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->getScrTimestampAdjuster()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    move-result-object v2

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->durationReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;

    .line 288
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->getDurationUs()J

    move-result-wide v3

    move-wide v5, p1

    .end local p1    # "inputLength":J
    .local v5, "inputLength":J
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsBinarySearchSeeker;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;JJ)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psBinarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsBinarySearchSeeker;

    .line 290
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psBinarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsBinarySearchSeeker;

    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsBinarySearchSeeker;->getSeekMap()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V

    goto :goto_0

    .line 292
    .end local v5    # "inputLength":J
    .restart local p1    # "inputLength":J
    :cond_0
    move-wide v5, p1

    .end local p1    # "inputLength":J
    .restart local v5    # "inputLength":J
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    new-instance p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$Unseekable;

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->durationReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->getDurationUs()J

    move-result-wide v0

    invoke-direct {p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$Unseekable;-><init>(J)V

    invoke-interface {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V

    goto :goto_0

    .line 282
    .end local v5    # "inputLength":J
    .restart local p1    # "inputLength":J
    :cond_1
    move-wide v5, p1

    .line 295
    .end local p1    # "inputLength":J
    .restart local v5    # "inputLength":J
    :goto_0
    return-void
.end method


# virtual methods
.method public init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;)V
    .locals 0
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 128
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 129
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

    .line 164
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v3

    .line 165
    .local v3, "inputLength":J
    const-wide/16 v5, -0x1

    cmp-long v7, v3, v5

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v7, :cond_0

    move v7, v8

    goto :goto_0

    :cond_0
    move v7, v9

    .line 166
    .local v7, "canReadDuration":Z
    :goto_0
    if-eqz v7, :cond_1

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->durationReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;

    invoke-virtual {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->isDurationReadFinished()Z

    move-result v10

    if-nez v10, :cond_1

    .line 167
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->durationReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;

    invoke-virtual {v5, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsDurationReader;->readDuration(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result v5

    return v5

    .line 169
    :cond_1
    invoke-direct {v0, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->maybeOutputSeekMap(J)V

    .line 170
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psBinarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsBinarySearchSeeker;

    if-eqz v10, :cond_2

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psBinarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsBinarySearchSeeker;

    invoke-virtual {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsBinarySearchSeeker;->isSeeking()Z

    move-result v10

    if-eqz v10, :cond_2

    .line 171
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psBinarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsBinarySearchSeeker;

    invoke-virtual {v5, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsBinarySearchSeeker;->handlePendingSeek(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result v5

    return v5

    .line 174
    :cond_2
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 176
    cmp-long v10, v3, v5

    if-eqz v10, :cond_3

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPeekPosition()J

    move-result-wide v10

    sub-long v10, v3, v10

    goto :goto_1

    :cond_3
    move-wide v10, v5

    .line 177
    .local v10, "peekBytesLeft":J
    :goto_1
    cmp-long v5, v10, v5

    const/4 v6, -0x1

    if-eqz v5, :cond_4

    const-wide/16 v12, 0x4

    cmp-long v5, v10, v12

    if-gez v5, :cond_4

    .line 178
    return v6

    .line 181
    :cond_4
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v12, 0x4

    invoke-interface {v1, v5, v9, v12, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BIIZ)Z

    move-result v5

    if-nez v5, :cond_5

    .line 182
    return v6

    .line 185
    :cond_5
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v5, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 186
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v5

    .line 187
    .local v5, "nextStartCode":I
    const/16 v12, 0x1b9

    if-ne v5, v12, :cond_6

    .line 188
    return v6

    .line 189
    :cond_6
    const/16 v6, 0x1ba

    if-ne v5, v6, :cond_7

    .line 191
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/16 v8, 0xa

    invoke-interface {v1, v6, v9, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 194
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v8, 0x9

    invoke-virtual {v6, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 197
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v6

    and-int/lit8 v6, v6, 0x7

    .line 200
    .local v6, "packStuffingLength":I
    add-int/lit8 v8, v6, 0xe

    invoke-interface {v1, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 201
    return v9

    .line 202
    .end local v6    # "packStuffingLength":I
    :cond_7
    const/16 v6, 0x1bb

    const/4 v12, 0x2

    if-ne v5, v6, :cond_8

    .line 204
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-interface {v1, v6, v9, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 207
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v6, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 208
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v6

    .line 209
    .local v6, "systemHeaderLength":I
    add-int/lit8 v8, v6, 0x6

    invoke-interface {v1, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 210
    return v9

    .line 211
    .end local v6    # "systemHeaderLength":I
    :cond_8
    and-int/lit16 v6, v5, -0x100

    shr-int/lit8 v6, v6, 0x8

    if-eq v6, v8, :cond_9

    .line 212
    invoke-interface {v1, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 213
    return v9

    .line 218
    :cond_9
    and-int/lit16 v6, v5, 0xff

    .line 221
    .local v6, "streamId":I
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPayloadReaders:Landroid/util/SparseArray;

    invoke-virtual {v13, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor$PesReader;

    .line 222
    .local v13, "payloadReader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor$PesReader;
    iget-boolean v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->foundAllTracks:Z

    if-nez v14, :cond_10

    .line 223
    if-nez v13, :cond_d

    .line 224
    const/4 v14, 0x0

    .line 225
    .local v14, "elementaryStreamReader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/ElementaryStreamReader;
    const/16 v15, 0xbd

    if-ne v6, v15, :cond_a

    .line 229
    new-instance v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac3Reader;

    invoke-direct {v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac3Reader;-><init>()V

    move-object v14, v15

    .line 230
    iput-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->foundAudioTrack:Z

    .line 231
    move-wide/from16 v16, v10

    .end local v10    # "peekBytesLeft":J
    .local v16, "peekBytesLeft":J
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v9

    iput-wide v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->lastTrackPosition:J

    goto :goto_2

    .line 232
    .end local v16    # "peekBytesLeft":J
    .restart local v10    # "peekBytesLeft":J
    :cond_a
    move-wide/from16 v16, v10

    .end local v10    # "peekBytesLeft":J
    .restart local v16    # "peekBytesLeft":J
    and-int/lit16 v9, v6, 0xe0

    const/16 v10, 0xc0

    if-ne v9, v10, :cond_b

    .line 233
    new-instance v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/MpegAudioReader;

    invoke-direct {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/MpegAudioReader;-><init>()V

    move-object v14, v9

    .line 234
    iput-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->foundAudioTrack:Z

    .line 235
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v9

    iput-wide v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->lastTrackPosition:J

    goto :goto_2

    .line 236
    :cond_b
    and-int/lit16 v9, v6, 0xf0

    const/16 v10, 0xe0

    if-ne v9, v10, :cond_c

    .line 237
    new-instance v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H262Reader;

    invoke-direct {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H262Reader;-><init>()V

    move-object v14, v9

    .line 238
    iput-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->foundVideoTrack:Z

    .line 239
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v9

    iput-wide v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->lastTrackPosition:J

    .line 241
    :cond_c
    :goto_2
    if-eqz v14, :cond_e

    .line 242
    new-instance v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;

    const/16 v10, 0x100

    invoke-direct {v9, v6, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;-><init>(II)V

    .line 243
    .local v9, "idGenerator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    invoke-interface {v14, v10, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/ElementaryStreamReader;->createTracks(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;)V

    .line 244
    new-instance v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor$PesReader;

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    invoke-direct {v10, v14, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor$PesReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/ElementaryStreamReader;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)V

    .line 245
    .end local v13    # "payloadReader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor$PesReader;
    .local v10, "payloadReader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor$PesReader;
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPayloadReaders:Landroid/util/SparseArray;

    invoke-virtual {v11, v6, v10}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    move-object v13, v10

    goto :goto_3

    .line 223
    .end local v9    # "idGenerator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;
    .end local v14    # "elementaryStreamReader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/ElementaryStreamReader;
    .end local v16    # "peekBytesLeft":J
    .local v10, "peekBytesLeft":J
    .restart local v13    # "payloadReader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor$PesReader;
    :cond_d
    move-wide/from16 v16, v10

    .line 249
    .end local v10    # "peekBytesLeft":J
    .restart local v16    # "peekBytesLeft":J
    :cond_e
    :goto_3
    iget-boolean v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->foundAudioTrack:Z

    if-eqz v9, :cond_f

    iget-boolean v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->foundVideoTrack:Z

    if-eqz v9, :cond_f

    .line 250
    iget-wide v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->lastTrackPosition:J

    const-wide/16 v18, 0x2000

    add-long v9, v9, v18

    goto :goto_4

    .line 251
    :cond_f
    const-wide/32 v9, 0x100000

    :goto_4
    nop

    .line 252
    .local v9, "maxSearchPosition":J
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v18

    cmp-long v11, v18, v9

    if-lez v11, :cond_11

    .line 253
    iput-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->foundAllTracks:Z

    .line 254
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    invoke-interface {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->endTracks()V

    goto :goto_5

    .line 222
    .end local v9    # "maxSearchPosition":J
    .end local v16    # "peekBytesLeft":J
    .restart local v10    # "peekBytesLeft":J
    :cond_10
    move-wide/from16 v16, v10

    .line 259
    .end local v10    # "peekBytesLeft":J
    .restart local v16    # "peekBytesLeft":J
    :cond_11
    :goto_5
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v8, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v15, 0x0

    invoke-interface {v1, v8, v15, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 260
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v8, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 261
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v8

    .line 262
    .local v8, "payloadLength":I
    add-int/lit8 v9, v8, 0x6

    .line 264
    .local v9, "pesLength":I
    if-nez v13, :cond_12

    .line 266
    invoke-interface {v1, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    goto :goto_6

    .line 268
    :cond_12
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v10, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 270
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v10, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v15, 0x0

    invoke-interface {v1, v10, v15, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 271
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v11, 0x6

    invoke-virtual {v10, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 272
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v13, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor$PesReader;->consume(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    .line 273
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPacketBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->capacity()I

    move-result v11

    invoke-virtual {v10, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setLimit(I)V

    .line 276
    :goto_6
    const/4 v15, 0x0

    return v15
.end method

.method public release()V
    .locals 0

    .line 158
    return-void
.end method

.method public seek(JJ)V
    .locals 5
    .param p1, "position"    # J
    .param p3, "timeUs"    # J

    .line 133
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    .line 134
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->getTimestampOffsetUs()J

    move-result-wide v0

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 135
    .local v0, "hasNotEncounteredFirstTimestamp":Z
    :goto_0
    if-nez v0, :cond_1

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    .line 136
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->getFirstSampleTimestampUs()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_2

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    .line 137
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->getFirstSampleTimestampUs()J

    move-result-wide v1

    cmp-long v1, v1, p3

    if-eqz v1, :cond_2

    .line 143
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->reset()V

    .line 144
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    invoke-virtual {v1, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->setFirstSampleTimestampUs(J)V

    .line 147
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psBinarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsBinarySearchSeeker;

    if-eqz v1, :cond_3

    .line 148
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psBinarySearchSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsBinarySearchSeeker;

    invoke-virtual {v1, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsBinarySearchSeeker;->setSeekTargetUs(J)V

    .line 150
    :cond_3
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPayloadReaders:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 151
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;->psPayloadReaders:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor$PesReader;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor$PesReader;->seek()V

    .line 150
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 153
    .end local v1    # "i":I
    :cond_4
    return-void
.end method

.method public sniff(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z
    .locals 9
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 89
    const/16 v0, 0xe

    new-array v1, v0, [B

    .line 90
    .local v1, "scratch":[B
    const/4 v2, 0x0

    invoke-interface {p1, v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 93
    aget-byte v0, v1, v2

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    const/4 v3, 0x1

    aget-byte v4, v1, v3

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v0, v4

    const/4 v4, 0x2

    aget-byte v5, v1, v4

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0x8

    shl-int/2addr v5, v6

    or-int/2addr v0, v5

    const/4 v5, 0x3

    aget-byte v7, v1, v5

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v0, v7

    const/16 v7, 0x1ba

    if-eq v7, v0, :cond_0

    .line 95
    return v2

    .line 98
    :cond_0
    const/4 v0, 0x4

    aget-byte v7, v1, v0

    and-int/lit16 v7, v7, 0xc4

    const/16 v8, 0x44

    if-eq v7, v8, :cond_1

    .line 99
    return v2

    .line 102
    :cond_1
    const/4 v7, 0x6

    aget-byte v7, v1, v7

    and-int/2addr v7, v0

    if-eq v7, v0, :cond_2

    .line 103
    return v2

    .line 106
    :cond_2
    aget-byte v7, v1, v6

    and-int/2addr v7, v0

    if-eq v7, v0, :cond_3

    .line 107
    return v2

    .line 110
    :cond_3
    const/16 v0, 0x9

    aget-byte v0, v1, v0

    and-int/2addr v0, v3

    if-eq v0, v3, :cond_4

    .line 111
    return v2

    .line 114
    :cond_4
    const/16 v0, 0xc

    aget-byte v0, v1, v0

    and-int/2addr v0, v5

    if-eq v0, v5, :cond_5

    .line 115
    return v2

    .line 118
    :cond_5
    const/16 v0, 0xd

    aget-byte v0, v1, v0

    and-int/lit8 v0, v0, 0x7

    .line 119
    .local v0, "packStuffingLength":I
    invoke-interface {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->advancePeekPosition(I)V

    .line 121
    invoke-interface {p1, v1, v2, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 122
    aget-byte v5, v1, v2

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    aget-byte v7, v1, v3

    and-int/lit16 v7, v7, 0xff

    shl-int/lit8 v6, v7, 0x8

    or-int/2addr v5, v6

    aget-byte v4, v1, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v4, v5

    if-ne v3, v4, :cond_6

    move v2, v3

    :cond_6
    return v2
.end method
