.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;
.super Ljava/lang/Object;
.source "Mp4Extractor.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Flags;
    }
.end annotation


# static fields
.field private static final BRAND_QUICKTIME:I = 0x71742020

.field public static final FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

.field public static final FLAG_WORKAROUND_IGNORE_EDIT_LISTS:I = 0x1

.field private static final MAXIMUM_READ_AHEAD_BYTES_STREAM:J = 0xa00000L

.field private static final RELOAD_MINIMUM_SEEK_DISTANCE:J = 0x40000L

.field private static final STATE_READING_ATOM_HEADER:I = 0x0

.field private static final STATE_READING_ATOM_PAYLOAD:I = 0x1

.field private static final STATE_READING_SAMPLE:I = 0x2


# instance fields
.field private accumulatedSampleSizes:[[J

.field private atomData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final atomHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private atomHeaderBytesRead:I

.field private atomSize:J

.field private atomType:I

.field private final containerAtoms:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;",
            ">;"
        }
    .end annotation
.end field

.field private durationUs:J

.field private extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

.field private firstVideoTrackIndex:I

.field private final flags:I

.field private isQuickTime:Z

.field private final nalLength:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final nalStartCode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private parserState:I

.field private sampleBytesRead:I

.field private sampleBytesWritten:I

.field private sampleCurrentNalBytesRemaining:I

.field private sampleTrackIndex:I

.field private final scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private tracks:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 52
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 127
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;-><init>(I)V

    .line 128
    return-void
.end method

.method public constructor <init>(I)V
    .locals 2
    .param p1, "flags"    # I

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 137
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->flags:I

    .line 138
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 139
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    .line 140
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->NAL_START_CODE:[B

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([B)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->nalStartCode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 141
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->nalLength:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 142
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 143
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleTrackIndex:I

    .line 144
    return-void
.end method

.method private static calculateAccumulatedSampleSizes([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;)[[J
    .locals 14
    .param p0, "tracks"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;

    .line 681
    array-length v0, p0

    new-array v0, v0, [[J

    .line 682
    .local v0, "accumulatedSampleSizes":[[J
    array-length v1, p0

    new-array v1, v1, [I

    .line 683
    .local v1, "nextSampleIndex":[I
    array-length v2, p0

    new-array v2, v2, [J

    .line 684
    .local v2, "nextSampleTimesUs":[J
    array-length v3, p0

    new-array v3, v3, [Z

    .line 685
    .local v3, "tracksFinished":[Z
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    array-length v5, p0

    if-ge v4, v5, :cond_0

    .line 686
    aget-object v5, p0, v4

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    iget v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->sampleCount:I

    new-array v5, v5, [J

    aput-object v5, v0, v4

    .line 687
    aget-object v5, p0, v4

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->timestampsUs:[J

    const/4 v6, 0x0

    aget-wide v6, v5, v6

    aput-wide v6, v2, v4

    .line 685
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 689
    .end local v4    # "i":I
    :cond_0
    const-wide/16 v4, 0x0

    .line 690
    .local v4, "accumulatedSampleSize":J
    const/4 v6, 0x0

    .line 691
    .local v6, "finishedTracks":I
    :goto_1
    array-length v7, p0

    if-ge v6, v7, :cond_4

    .line 692
    const-wide v7, 0x7fffffffffffffffL

    .line 693
    .local v7, "minTimeUs":J
    const/4 v9, -0x1

    .line 694
    .local v9, "minTimeTrackIndex":I
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_2
    array-length v11, p0

    if-ge v10, v11, :cond_2

    .line 695
    aget-boolean v11, v3, v10

    if-nez v11, :cond_1

    aget-wide v11, v2, v10

    cmp-long v11, v11, v7

    if-gtz v11, :cond_1

    .line 696
    move v9, v10

    .line 697
    aget-wide v7, v2, v10

    .line 694
    :cond_1
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 700
    .end local v10    # "i":I
    :cond_2
    aget v10, v1, v9

    .line 701
    .local v10, "trackSampleIndex":I
    aget-object v11, v0, v9

    aput-wide v4, v11, v10

    .line 702
    aget-object v11, p0, v9

    iget-object v11, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    iget-object v11, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->sizes:[I

    aget v11, v11, v10

    int-to-long v11, v11

    add-long/2addr v4, v11

    .line 703
    const/4 v11, 0x1

    add-int/2addr v10, v11

    aput v10, v1, v9

    .line 704
    aget-object v12, v0, v9

    array-length v12, v12

    if-ge v10, v12, :cond_3

    .line 705
    aget-object v11, p0, v9

    iget-object v11, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    iget-object v11, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->timestampsUs:[J

    aget-wide v12, v11, v10

    aput-wide v12, v2, v9

    goto :goto_3

    .line 708
    :cond_3
    aput-boolean v11, v3, v9

    .line 709
    add-int/lit8 v6, v6, 0x1

    .line 711
    .end local v7    # "minTimeUs":J
    .end local v9    # "minTimeTrackIndex":I
    .end local v10    # "trackSampleIndex":I
    :goto_3
    goto :goto_1

    .line 712
    :cond_4
    return-object v0
.end method

.method private enterReadingAtomHeaderState()V
    .locals 1

    .line 267
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->parserState:I

    .line 268
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeaderBytesRead:I

    .line 269
    return-void
.end method

.method private static getSynchronizationSampleIndex(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;J)I
    .locals 2
    .param p0, "sampleTable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;
    .param p1, "timeUs"    # J

    .line 746
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->getIndexOfEarlierOrEqualSynchronizationSample(J)I

    move-result v0

    .line 747
    .local v0, "sampleIndex":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 749
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->getIndexOfLaterOrEqualSynchronizationSample(J)I

    move-result v0

    .line 751
    :cond_0
    return v0
.end method

.method private getTrackIndexOfNextReadSample(J)I
    .locals 23
    .param p1, "inputPosition"    # J

    .line 598
    move-object/from16 v0, p0

    const-wide v1, 0x7fffffffffffffffL

    .line 599
    .local v1, "preferredSkipAmount":J
    const/4 v3, 0x1

    .line 600
    .local v3, "preferredRequiresReload":Z
    const/4 v4, -0x1

    .line 601
    .local v4, "preferredTrackIndex":I
    const-wide v5, 0x7fffffffffffffffL

    .line 602
    .local v5, "preferredAccumulatedBytes":J
    const-wide v7, 0x7fffffffffffffffL

    .line 603
    .local v7, "minAccumulatedBytes":J
    const/4 v9, 0x1

    .line 604
    .local v9, "minAccumulatedBytesRequiresReload":Z
    const/4 v10, -0x1

    .line 605
    .local v10, "minAccumulatedBytesTrackIndex":I
    const/4 v11, 0x0

    .local v11, "trackIndex":I
    :goto_0
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->tracks:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;

    array-length v12, v12

    if-ge v11, v12, :cond_7

    .line 606
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->tracks:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;

    aget-object v12, v12, v11

    .line 607
    .local v12, "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;
    iget v13, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleIndex:I

    .line 608
    .local v13, "sampleIndex":I
    iget-object v14, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    iget v14, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->sampleCount:I

    if-ne v13, v14, :cond_0

    .line 609
    goto :goto_3

    .line 611
    :cond_0
    iget-object v14, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    iget-object v14, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->offsets:[J

    aget-wide v15, v14, v13

    .line 612
    .local v15, "sampleOffset":J
    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->accumulatedSampleSizes:[[J

    aget-object v14, v14, v11

    aget-wide v17, v14, v13

    .line 613
    .local v17, "sampleAccumulatedBytes":J
    sub-long v19, v15, p1

    .line 614
    .local v19, "skipAmount":J
    const-wide/16 v21, 0x0

    cmp-long v14, v19, v21

    if-ltz v14, :cond_2

    const-wide/32 v21, 0x40000

    cmp-long v14, v19, v21

    if-ltz v14, :cond_1

    goto :goto_1

    :cond_1
    const/4 v14, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v14, 0x1

    .line 615
    .local v14, "requiresReload":Z
    :goto_2
    if-nez v14, :cond_3

    if-nez v3, :cond_4

    :cond_3
    if-ne v14, v3, :cond_5

    cmp-long v21, v19, v1

    if-gez v21, :cond_5

    .line 617
    :cond_4
    move v3, v14

    .line 618
    move-wide/from16 v1, v19

    .line 619
    move v4, v11

    .line 620
    move-wide/from16 v5, v17

    .line 622
    :cond_5
    cmp-long v21, v17, v7

    if-gez v21, :cond_6

    .line 623
    move-wide/from16 v7, v17

    .line 624
    move v9, v14

    .line 625
    move v10, v11

    .line 605
    .end local v12    # "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;
    .end local v13    # "sampleIndex":I
    .end local v14    # "requiresReload":Z
    .end local v15    # "sampleOffset":J
    .end local v17    # "sampleAccumulatedBytes":J
    .end local v19    # "skipAmount":J
    :cond_6
    :goto_3
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 630
    .end local v11    # "trackIndex":I
    :cond_7
    const-wide v11, 0x7fffffffffffffffL

    cmp-long v11, v7, v11

    if-eqz v11, :cond_9

    if-eqz v9, :cond_9

    const-wide/32 v11, 0xa00000

    add-long/2addr v11, v7

    cmp-long v11, v5, v11

    if-gez v11, :cond_8

    goto :goto_4

    .line 632
    :cond_8
    move v11, v10

    goto :goto_5

    .line 631
    :cond_9
    :goto_4
    move v11, v4

    .line 628
    :goto_5
    return v11
.end method

.method private getTrackSampleTables(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;Z)Ljava/util/ArrayList;
    .locals 10
    .param p1, "moov"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .param p2, "gaplessInfoHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;
    .param p3, "ignoreEditLists"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;",
            "Z)",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 450
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 451
    .local v0, "trackSampleTables":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->containerChildren:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 452
    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->containerChildren:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    .line 453
    .local v3, "atom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    iget v2, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->type:I

    const v4, 0x7472616b

    if-eq v2, v4, :cond_0

    .line 454
    move v8, p3

    goto :goto_1

    .line 456
    :cond_0
    nop

    .line 459
    const v2, 0x6d766864

    invoke-virtual {p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v4

    iget-boolean v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->isQuickTime:Z

    .line 457
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v7, 0x0

    move v8, p3

    .end local p3    # "ignoreEditLists":Z
    .local v8, "ignoreEditLists":Z
    invoke-static/range {v3 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseTrak(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ZZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    move-result-object p3

    .line 464
    .local p3, "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    if-nez p3, :cond_1

    .line 465
    goto :goto_1

    .line 467
    :cond_1
    nop

    .line 468
    const v2, 0x6d646961

    invoke-virtual {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getContainerAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    move-result-object v2

    .line 469
    const v4, 0x6d696e66

    invoke-virtual {v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getContainerAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    move-result-object v2

    .line 470
    const v4, 0x7374626c

    invoke-virtual {v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getContainerAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    move-result-object v2

    .line 471
    .local v2, "stblAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    invoke-static {p3, v2, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseStbl(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    move-result-object v4

    .line 472
    .local v4, "trackSampleTable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;
    iget v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->sampleCount:I

    if-nez v5, :cond_2

    .line 473
    goto :goto_1

    .line 475
    :cond_2
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 451
    .end local v2    # "stblAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .end local v3    # "atom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .end local v4    # "trackSampleTable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;
    .end local p3    # "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    move p3, v8

    goto :goto_0

    .line 477
    .end local v1    # "i":I
    .end local v8    # "ignoreEditLists":Z
    .local p3, "ignoreEditLists":Z
    :cond_3
    return-object v0
.end method

.method static synthetic lambda$static$0()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    .locals 3

    .line 52
    const/4 v0, 0x1

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    return-object v0
.end method

.method private static maybeAdjustSeekOffset(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;JJ)J
    .locals 6
    .param p0, "sampleTable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;
    .param p1, "seekTimeUs"    # J
    .param p3, "offset"    # J

    .line 726
    invoke-static {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->getSynchronizationSampleIndex(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;J)I

    move-result v0

    .line 727
    .local v0, "sampleIndex":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 728
    return-wide p3

    .line 730
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->offsets:[J

    aget-wide v2, v1, v0

    .line 731
    .local v2, "sampleOffset":J
    invoke-static {v2, v3, p3, p4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    return-wide v4
.end method

.method private maybeSkipRemainingMetaAtomHeaderBytes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V
    .locals 3
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 662
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 667
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v2, 0x0

    invoke-interface {p1, v0, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 668
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 669
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    const v2, 0x68646c72    # 4.3148E24f

    if-ne v0, v2, :cond_0

    .line 670
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    goto :goto_0

    .line 672
    :cond_0
    invoke-interface {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 674
    :goto_0
    return-void
.end method

.method private processAtomEnded(J)V
    .locals 4
    .param p1, "atomEndPosition"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 364
    nop

    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    iget-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->endPosition:J

    cmp-long v0, v2, p1

    if-nez v0, :cond_2

    .line 365
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    .line 366
    .local v0, "containerAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->type:I

    const v3, 0x6d6f6f76

    if-ne v2, v3, :cond_0

    .line 368
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->processMoovAtom(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;)V

    .line 369
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->clear()V

    .line 370
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->parserState:I

    goto :goto_1

    .line 371
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 372
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->add(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;)V

    .line 374
    .end local v0    # "containerAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    :cond_1
    :goto_1
    goto :goto_0

    .line 375
    :cond_2
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->parserState:I

    if-eq v0, v1, :cond_3

    .line 376
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->enterReadingAtomHeaderState()V

    .line 378
    :cond_3
    return-void
.end method

.method private static processFtypAtom(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Z
    .locals 4
    .param p0, "atomData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 761
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 762
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 763
    .local v0, "majorBrand":I
    const/4 v1, 0x1

    const v2, 0x71742020

    if-ne v0, v2, :cond_0

    .line 764
    return v1

    .line 766
    :cond_0
    const/4 v3, 0x4

    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 767
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v3

    if-lez v3, :cond_2

    .line 768
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v3

    if-ne v3, v2, :cond_1

    .line 769
    return v1

    .line 772
    :cond_2
    const/4 v1, 0x0

    return v1
.end method

.method private processMoovAtom(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;)V
    .locals 26
    .param p1, "moov"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 384
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, -0x1

    .line 385
    .local v2, "firstVideoTrackIndex":I
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 386
    .local v3, "durationUs":J
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 389
    .local v5, "tracks":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;>;"
    const/4 v6, 0x0

    .line 390
    .local v6, "udtaMetadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    new-instance v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;

    invoke-direct {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;-><init>()V

    .line 391
    .local v7, "gaplessInfoHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;
    const v8, 0x75647461

    invoke-virtual {v1, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getLeafAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    move-result-object v8

    .line 392
    .local v8, "udta":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    if-eqz v8, :cond_0

    .line 393
    iget-boolean v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->isQuickTime:Z

    invoke-static {v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseUdta(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v6

    .line 394
    if-eqz v6, :cond_0

    .line 395
    invoke-virtual {v7, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;->setFromMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Z

    .line 398
    :cond_0
    const/4 v9, 0x0

    .line 399
    .local v9, "mdtaMetadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    const v10, 0x6d657461

    invoke-virtual {v1, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->getContainerAtomOfType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    move-result-object v10

    .line 400
    .local v10, "meta":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    if-eqz v10, :cond_1

    .line 401
    invoke-static {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/AtomParsers;->parseMdtaFromMeta(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v9

    .line 404
    :cond_1
    iget v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->flags:I

    const/4 v12, 0x1

    and-int/2addr v11, v12

    if-eqz v11, :cond_2

    move v11, v12

    goto :goto_0

    :cond_2
    const/4 v11, 0x0

    .line 405
    .local v11, "ignoreEditLists":Z
    :goto_0
    nop

    .line 406
    invoke-direct {v0, v1, v7, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->getTrackSampleTables(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;Z)Ljava/util/ArrayList;

    move-result-object v14

    .line 408
    .local v14, "trackSampleTables":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;>;"
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v15

    .line 409
    .local v15, "trackCount":I
    const/16 v16, 0x0

    move/from16 v13, v16

    .local v13, "i":I
    :goto_1
    if-ge v13, v15, :cond_6

    .line 410
    invoke-virtual {v14, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v12, v17

    check-cast v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    .line 411
    .local v12, "trackSampleTable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;
    iget-object v1, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->track:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    .line 413
    .local v1, "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    move-object/from16 v17, v10

    move/from16 v18, v11

    .end local v10    # "meta":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .end local v11    # "ignoreEditLists":Z
    .local v17, "meta":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .local v18, "ignoreEditLists":Z
    iget-wide v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->durationUs:J

    const-wide v19, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v10, v10, v19

    if-eqz v10, :cond_3

    iget-wide v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->durationUs:J

    goto :goto_2

    :cond_3
    iget-wide v10, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->durationUs:J

    .line 414
    .local v10, "trackDurationUs":J
    :goto_2
    invoke-static {v3, v4, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 415
    move-wide/from16 v19, v3

    .end local v3    # "durationUs":J
    .local v19, "durationUs":J
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    move-object/from16 v21, v8

    .end local v8    # "udta":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .local v21, "udta":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    iget v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->type:I

    .line 416
    invoke-interface {v4, v13, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->track(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move-result-object v4

    invoke-direct {v3, v1, v12, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;)V

    .line 420
    .local v3, "mp4Track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;
    iget v4, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->maximumSize:I

    add-int/lit8 v4, v4, 0x1e

    .line 421
    .local v4, "maxInputSize":I
    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v8, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->copyWithMaxInputSize(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v8

    .line 422
    .local v8, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    move/from16 v22, v4

    .end local v4    # "maxInputSize":I
    .local v22, "maxInputSize":I
    iget v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->type:I

    move/from16 v23, v13

    .end local v13    # "i":I
    .local v23, "i":I
    const/4 v13, 0x2

    if-ne v4, v13, :cond_4

    const-wide/16 v24, 0x0

    cmp-long v4, v10, v24

    if-lez v4, :cond_4

    iget v4, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->sampleCount:I

    const/4 v13, 0x1

    if-le v4, v13, :cond_4

    .line 425
    iget v4, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->sampleCount:I

    int-to-float v4, v4

    long-to-float v13, v10

    const v25, 0x49742400    # 1000000.0f

    div-float v13, v13, v25

    div-float/2addr v4, v13

    .line 426
    .local v4, "frameRate":F
    invoke-virtual {v8, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->copyWithFrameRate(F)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v8

    .line 428
    .end local v4    # "frameRate":F
    :cond_4
    iget v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->type:I

    .line 429
    invoke-static {v4, v8, v6, v9, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/MetadataUtil;->getFormatWithMetadata(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/GaplessInfoHolder;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v4

    .line 431
    .end local v8    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .local v4, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget-object v8, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-interface {v8, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 433
    iget v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->type:I

    const/4 v13, 0x2

    if-ne v8, v13, :cond_5

    const/4 v8, -0x1

    if-ne v2, v8, :cond_5

    .line 434
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v2

    .line 436
    :cond_5
    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 409
    .end local v1    # "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    .end local v3    # "mp4Track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;
    .end local v4    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v10    # "trackDurationUs":J
    .end local v12    # "trackSampleTable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;
    .end local v22    # "maxInputSize":I
    add-int/lit8 v13, v23, 0x1

    move-object/from16 v1, p1

    move-object/from16 v10, v17

    move/from16 v11, v18

    move-wide/from16 v3, v19

    move-object/from16 v8, v21

    const/4 v12, 0x1

    .end local v23    # "i":I
    .restart local v13    # "i":I
    goto/16 :goto_1

    .line 438
    .end local v13    # "i":I
    .end local v17    # "meta":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .end local v18    # "ignoreEditLists":Z
    .end local v19    # "durationUs":J
    .end local v21    # "udta":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .local v3, "durationUs":J
    .local v8, "udta":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;
    .local v10, "meta":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;
    .restart local v11    # "ignoreEditLists":Z
    :cond_6
    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->firstVideoTrackIndex:I

    .line 439
    iput-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->durationUs:J

    .line 440
    const/4 v1, 0x0

    new-array v1, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;

    invoke-interface {v5, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->tracks:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;

    .line 441
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->tracks:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->calculateAccumulatedSampleSizes([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;)[[J

    move-result-object v1

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->accumulatedSampleSizes:[[J

    .line 443
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->endTracks()V

    .line 444
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    invoke-interface {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V

    .line 445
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

    .line 272
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeaderBytesRead:I

    const/16 v1, 0x8

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_1

    .line 274
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-interface {p1, v0, v3, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BIIZ)Z

    move-result v0

    if-nez v0, :cond_0

    .line 275
    return v3

    .line 277
    :cond_0
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeaderBytesRead:I

    .line 278
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 279
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v4

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomSize:J

    .line 280
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomType:I

    .line 283
    :cond_1
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomSize:J

    const-wide/16 v6, 0x1

    cmp-long v0, v4, v6

    if-nez v0, :cond_2

    .line 285
    const/16 v0, 0x8

    .line 286
    .local v0, "headerBytesRemaining":I
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-interface {p1, v4, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 287
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeaderBytesRead:I

    add-int/2addr v4, v0

    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeaderBytesRead:I

    .line 288
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedLongToLong()J

    move-result-wide v4

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomSize:J

    .end local v0    # "headerBytesRemaining":I
    goto :goto_0

    .line 289
    :cond_2
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomSize:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-nez v0, :cond_4

    .line 292
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getLength()J

    move-result-wide v4

    .line 293
    .local v4, "endPosition":J
    const-wide/16 v6, -0x1

    cmp-long v0, v4, v6

    if-nez v0, :cond_3

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 294
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->endPosition:J

    .line 296
    :cond_3
    cmp-long v0, v4, v6

    if-eqz v0, :cond_5

    .line 297
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v6

    sub-long v6, v4, v6

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeaderBytesRead:I

    int-to-long v8, v0

    add-long/2addr v6, v8

    iput-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomSize:J

    goto :goto_1

    .line 289
    .end local v4    # "endPosition":J
    :cond_4
    :goto_0
    nop

    .line 301
    :cond_5
    :goto_1
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomSize:J

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeaderBytesRead:I

    int-to-long v6, v0

    cmp-long v0, v4, v6

    if-ltz v0, :cond_c

    .line 305
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomType:I

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->shouldParseContainerAtom(I)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 306
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v0

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomSize:J

    add-long/2addr v0, v3

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeaderBytesRead:I

    int-to-long v3, v3

    sub-long/2addr v0, v3

    .line 307
    .local v0, "endPosition":J
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomSize:J

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeaderBytesRead:I

    int-to-long v5, v5

    cmp-long v3, v3, v5

    if-eqz v3, :cond_6

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomType:I

    const v4, 0x6d657461

    if-ne v3, v4, :cond_6

    .line 308
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->maybeSkipRemainingMetaAtomHeaderBytes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V

    .line 310
    :cond_6
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomType:I

    invoke-direct {v4, v5, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;-><init>(IJ)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 311
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomSize:J

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeaderBytesRead:I

    int-to-long v5, v5

    cmp-long v3, v3, v5

    if-nez v3, :cond_7

    .line 312
    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->processAtomEnded(J)V

    goto :goto_2

    .line 315
    :cond_7
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->enterReadingAtomHeaderState()V

    .line 317
    .end local v0    # "endPosition":J
    :goto_2
    goto :goto_5

    :cond_8
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomType:I

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->shouldParseLeafAtom(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 320
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeaderBytesRead:I

    if-ne v0, v1, :cond_9

    move v0, v2

    goto :goto_3

    :cond_9
    move v0, v3

    :goto_3
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 321
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomSize:J

    const-wide/32 v6, 0x7fffffff

    cmp-long v0, v4, v6

    if-gtz v0, :cond_a

    move v0, v2

    goto :goto_4

    :cond_a
    move v0, v3

    :goto_4
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 322
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomSize:J

    long-to-int v4, v4

    invoke-direct {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 323
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-static {v0, v3, v4, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 324
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->parserState:I

    goto :goto_5

    .line 326
    :cond_b
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 327
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->parserState:I

    .line 330
    :goto_5
    return v2

    .line 302
    :cond_c
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v1, "Atom size less than header length (unsupported)."

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private readAtomPayload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)Z
    .locals 9
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "positionHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 340
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomSize:J

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeaderBytesRead:I

    int-to-long v2, v2

    sub-long/2addr v0, v2

    .line 341
    .local v0, "atomPayloadSize":J
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v2

    add-long/2addr v2, v0

    .line 342
    .local v2, "atomEndPosition":J
    const/4 v4, 0x0

    .line 343
    .local v4, "seekRequired":Z
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    if-eqz v5, :cond_1

    .line 344
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeaderBytesRead:I

    long-to-int v7, v0

    invoke-interface {p1, v5, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 345
    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomType:I

    const v6, 0x66747970

    if-ne v5, v6, :cond_0

    .line 346
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->processFtypAtom(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Z

    move-result v5

    iput-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->isQuickTime:Z

    goto :goto_0

    .line 347
    :cond_0
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v5}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    .line 348
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v5}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;

    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;

    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomType:I

    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v6, v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;-><init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    invoke-virtual {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$ContainerAtom;->add(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom$LeafAtom;)V

    goto :goto_0

    .line 352
    :cond_1
    const-wide/32 v5, 0x40000

    cmp-long v5, v0, v5

    if-gez v5, :cond_2

    .line 353
    long-to-int v5, v0

    invoke-interface {p1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    goto :goto_0

    .line 355
    :cond_2
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v5

    add-long/2addr v5, v0

    iput-wide v5, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;->position:J

    .line 356
    const/4 v4, 0x1

    .line 359
    :cond_3
    :goto_0
    invoke-direct {p0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->processAtomEnded(J)V

    .line 360
    if-eqz v4, :cond_4

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->parserState:I

    const/4 v6, 0x2

    if-eq v5, v6, :cond_4

    const/4 v5, 0x1

    goto :goto_1

    :cond_4
    const/4 v5, 0x0

    :goto_1
    return v5
.end method

.method private readSample(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 22
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "positionHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 498
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v2

    .line 499
    .local v2, "inputPosition":J
    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleTrackIndex:I

    const/4 v5, -0x1

    if-ne v4, v5, :cond_0

    .line 500
    invoke-direct {v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->getTrackIndexOfNextReadSample(J)I

    move-result v4

    iput v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleTrackIndex:I

    .line 501
    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleTrackIndex:I

    if-ne v4, v5, :cond_0

    .line 502
    return v5

    .line 505
    :cond_0
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->tracks:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleTrackIndex:I

    aget-object v4, v4, v6

    .line 506
    .local v4, "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;
    iget-object v6, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 507
    .local v6, "trackOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    iget v13, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleIndex:I

    .line 508
    .local v13, "sampleIndex":I
    iget-object v7, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    iget-object v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->offsets:[J

    aget-wide v14, v7, v13

    .line 509
    .local v14, "position":J
    iget-object v7, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    iget-object v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->sizes:[I

    aget v7, v7, v13

    .line 510
    .local v7, "sampleSize":I
    sub-long v8, v14, v2

    iget v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesRead:I

    int-to-long v10, v10

    add-long/2addr v8, v10

    .line 511
    .local v8, "skipAmount":J
    const-wide/16 v10, 0x0

    cmp-long v10, v8, v10

    const/4 v11, 0x1

    if-ltz v10, :cond_a

    const-wide/32 v16, 0x40000

    cmp-long v10, v8, v16

    if-ltz v10, :cond_1

    move-wide/from16 v20, v2

    move/from16 v16, v11

    goto/16 :goto_3

    .line 515
    :cond_1
    iget-object v10, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->track:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    iget v10, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->sampleTransformation:I

    if-ne v10, v11, :cond_2

    .line 518
    const-wide/16 v16, 0x8

    add-long v8, v8, v16

    .line 519
    add-int/lit8 v7, v7, -0x8

    .line 521
    :cond_2
    long-to-int v10, v8

    invoke-interface {v1, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 522
    iget-object v10, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->track:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    iget v10, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->nalUnitLengthFieldLength:I

    const/4 v12, 0x0

    if-eqz v10, :cond_6

    .line 525
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->nalLength:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v10, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    .line 526
    .local v10, "nalLengthData":[B
    aput-byte v12, v10, v12

    .line 527
    aput-byte v12, v10, v11

    .line 528
    const/16 v16, 0x2

    aput-byte v12, v10, v16

    .line 529
    iget-object v11, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->track:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    iget v11, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->nalUnitLengthFieldLength:I

    .line 530
    .local v11, "nalUnitLengthFieldLength":I
    iget-object v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->track:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    iget v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->nalUnitLengthFieldLength:I

    const/4 v12, 0x4

    rsub-int/lit8 v5, v5, 0x4

    .line 534
    .local v5, "nalUnitLengthFieldLengthDiff":I
    :goto_0
    iget v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesWritten:I

    if-ge v12, v7, :cond_5

    .line 535
    iget v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleCurrentNalBytesRemaining:I

    if-nez v12, :cond_4

    .line 537
    invoke-interface {v1, v10, v5, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 538
    iget v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesRead:I

    add-int/2addr v12, v11

    iput v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesRead:I

    .line 539
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->nalLength:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    move-wide/from16 v20, v2

    const/4 v2, 0x0

    .end local v2    # "inputPosition":J
    .local v20, "inputPosition":J
    invoke-virtual {v12, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 540
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->nalLength:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v3

    .line 541
    .local v3, "nalLengthInt":I
    if-ltz v3, :cond_3

    .line 544
    iput v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleCurrentNalBytesRemaining:I

    .line 546
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->nalStartCode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v12, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 547
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->nalStartCode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v12, 0x4

    invoke-interface {v6, v2, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 548
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesWritten:I

    add-int/2addr v2, v12

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesWritten:I

    .line 549
    add-int/2addr v7, v5

    .line 550
    .end local v3    # "nalLengthInt":I
    move-wide/from16 v2, v20

    goto :goto_0

    .line 542
    .restart local v3    # "nalLengthInt":I
    :cond_3
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v12, "Invalid NAL length"

    invoke-direct {v2, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 552
    .end local v3    # "nalLengthInt":I
    .end local v20    # "inputPosition":J
    .restart local v2    # "inputPosition":J
    :cond_4
    move-wide/from16 v20, v2

    const/4 v12, 0x4

    .end local v2    # "inputPosition":J
    .restart local v20    # "inputPosition":J
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleCurrentNalBytesRemaining:I

    const/4 v3, 0x0

    invoke-interface {v6, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;IZ)I

    move-result v2

    .line 553
    .local v2, "writtenBytes":I
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesRead:I

    add-int/2addr v3, v2

    iput v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesRead:I

    .line 554
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesWritten:I

    add-int/2addr v3, v2

    iput v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesWritten:I

    .line 555
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleCurrentNalBytesRemaining:I

    sub-int/2addr v3, v2

    iput v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleCurrentNalBytesRemaining:I

    .line 556
    .end local v2    # "writtenBytes":I
    move-wide/from16 v2, v20

    goto :goto_0

    .line 534
    .end local v20    # "inputPosition":J
    .local v2, "inputPosition":J
    :cond_5
    move-wide/from16 v20, v2

    .line 558
    .end local v2    # "inputPosition":J
    .end local v5    # "nalUnitLengthFieldLengthDiff":I
    .end local v10    # "nalLengthData":[B
    .end local v11    # "nalUnitLengthFieldLength":I
    .restart local v20    # "inputPosition":J
    const/4 v3, 0x0

    move v10, v7

    goto :goto_2

    .line 559
    .end local v20    # "inputPosition":J
    .restart local v2    # "inputPosition":J
    :cond_6
    move-wide/from16 v20, v2

    .end local v2    # "inputPosition":J
    .restart local v20    # "inputPosition":J
    iget-object v2, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->track:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    const-string v3, "audio/ac4"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 560
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesWritten:I

    if-nez v2, :cond_7

    .line 561
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v7, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util;->getAc4SampleHeader(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    .line 562
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v3, 0x7

    invoke-interface {v6, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 563
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesWritten:I

    add-int/2addr v2, v3

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesWritten:I

    .line 565
    :cond_7
    add-int/lit8 v7, v7, 0x7

    .line 567
    :cond_8
    :goto_1
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesWritten:I

    if-ge v2, v7, :cond_9

    .line 568
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesWritten:I

    sub-int v2, v7, v2

    const/4 v3, 0x0

    invoke-interface {v6, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;IZ)I

    move-result v2

    .line 569
    .local v2, "writtenBytes":I
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesRead:I

    add-int/2addr v5, v2

    iput v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesRead:I

    .line 570
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesWritten:I

    add-int/2addr v5, v2

    iput v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesWritten:I

    .line 571
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleCurrentNalBytesRemaining:I

    sub-int/2addr v5, v2

    iput v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleCurrentNalBytesRemaining:I

    .line 572
    .end local v2    # "writtenBytes":I
    goto :goto_1

    .line 567
    :cond_9
    const/4 v3, 0x0

    move v10, v7

    .line 574
    .end local v7    # "sampleSize":I
    .local v10, "sampleSize":I
    :goto_2
    iget-object v2, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->timestampsUs:[J

    aget-wide v11, v2, v13

    iget-object v2, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->flags:[I

    aget v2, v2, v13

    move-wide/from16 v18, v8

    move-wide v7, v11

    .end local v8    # "skipAmount":J
    .local v18, "skipAmount":J
    const/4 v11, 0x0

    const/4 v12, 0x0

    move v9, v2

    const/16 v16, 0x1

    invoke-interface/range {v6 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleMetadata(JIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V

    .line 576
    iget v2, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleIndex:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleIndex:I

    .line 577
    const/4 v2, -0x1

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleTrackIndex:I

    .line 578
    iput v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesRead:I

    .line 579
    iput v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesWritten:I

    .line 580
    iput v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleCurrentNalBytesRemaining:I

    .line 581
    return v3

    .line 511
    .end local v10    # "sampleSize":I
    .end local v18    # "skipAmount":J
    .end local v20    # "inputPosition":J
    .local v2, "inputPosition":J
    .restart local v7    # "sampleSize":I
    .restart local v8    # "skipAmount":J
    :cond_a
    move-wide/from16 v20, v2

    move/from16 v16, v11

    .line 512
    .end local v2    # "inputPosition":J
    .restart local v20    # "inputPosition":J
    :goto_3
    move-object/from16 v2, p2

    iput-wide v14, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;->position:J

    .line 513
    return v16
.end method

.method private static shouldParseContainerAtom(I)Z
    .locals 1
    .param p0, "atom"    # I

    .line 799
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

    const v0, 0x65647473

    if-eq p0, v0, :cond_1

    const v0, 0x6d657461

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

    .line 777
    const v0, 0x6d646864

    if-eq p0, v0, :cond_1

    const v0, 0x6d766864

    if-eq p0, v0, :cond_1

    const v0, 0x68646c72    # 4.3148E24f

    if-eq p0, v0, :cond_1

    const v0, 0x73747364

    if-eq p0, v0, :cond_1

    const v0, 0x73747473

    if-eq p0, v0, :cond_1

    const v0, 0x73747373

    if-eq p0, v0, :cond_1

    const v0, 0x63747473

    if-eq p0, v0, :cond_1

    const v0, 0x656c7374

    if-eq p0, v0, :cond_1

    const v0, 0x73747363

    if-eq p0, v0, :cond_1

    const v0, 0x7374737a

    if-eq p0, v0, :cond_1

    const v0, 0x73747a32

    if-eq p0, v0, :cond_1

    const v0, 0x7374636f

    if-eq p0, v0, :cond_1

    const v0, 0x636f3634

    if-eq p0, v0, :cond_1

    const v0, 0x746b6864

    if-eq p0, v0, :cond_1

    const v0, 0x66747970

    if-eq p0, v0, :cond_1

    const v0, 0x75647461

    if-eq p0, v0, :cond_1

    const v0, 0x6b657973

    if-eq p0, v0, :cond_1

    const v0, 0x696c7374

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

.method private updateSampleIndices(J)V
    .locals 7
    .param p1, "timeUs"    # J

    .line 639
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->tracks:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 640
    .local v3, "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;
    iget-object v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    .line 641
    .local v4, "sampleTable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;
    invoke-virtual {v4, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->getIndexOfEarlierOrEqualSynchronizationSample(J)I

    move-result v5

    .line 642
    .local v5, "sampleIndex":I
    const/4 v6, -0x1

    if-ne v5, v6, :cond_0

    .line 644
    invoke-virtual {v4, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->getIndexOfLaterOrEqualSynchronizationSample(J)I

    move-result v5

    .line 646
    :cond_0
    iput v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleIndex:I

    .line 639
    .end local v3    # "track":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;
    .end local v4    # "sampleTable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;
    .end local v5    # "sampleIndex":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 648
    :cond_1
    return-void
.end method


# virtual methods
.method public getDurationUs()J
    .locals 2

    .line 208
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->durationUs:J

    return-wide v0
.end method

.method public getSeekPoints(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;
    .locals 17
    .param p1, "timeUs"    # J

    .line 213
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->tracks:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;

    array-length v3, v3

    if-nez v3, :cond_0

    .line 214
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;

    sget-object v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;->START:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;

    invoke-direct {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;)V

    return-object v3

    .line 219
    :cond_0
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 220
    .local v3, "secondTimeUs":J
    const-wide/16 v5, -0x1

    .line 223
    .local v5, "secondOffset":J
    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->firstVideoTrackIndex:I

    const/4 v8, -0x1

    if-eq v7, v8, :cond_3

    .line 224
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->tracks:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;

    iget v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->firstVideoTrackIndex:I

    aget-object v7, v7, v9

    iget-object v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    .line 225
    .local v7, "sampleTable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;
    invoke-static {v7, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->getSynchronizationSampleIndex(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;J)I

    move-result v9

    .line 226
    .local v9, "sampleIndex":I
    if-ne v9, v8, :cond_1

    .line 227
    new-instance v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;

    sget-object v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;->START:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;

    invoke-direct {v8, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;)V

    return-object v8

    .line 229
    :cond_1
    iget-object v10, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->timestampsUs:[J

    aget-wide v11, v10, v9

    .line 230
    .local v11, "sampleTimeUs":J
    move-wide v13, v11

    .line 231
    .local v13, "firstTimeUs":J
    iget-object v10, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->offsets:[J

    aget-wide v15, v10, v9

    .line 232
    .local v15, "firstOffset":J
    cmp-long v10, v11, v1

    if-gez v10, :cond_2

    iget v10, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->sampleCount:I

    add-int/lit8 v10, v10, -0x1

    if-ge v9, v10, :cond_2

    .line 233
    invoke-virtual {v7, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->getIndexOfLaterOrEqualSynchronizationSample(J)I

    move-result v10

    .line 234
    .local v10, "secondSampleIndex":I
    if-eq v10, v8, :cond_2

    if-eq v10, v9, :cond_2

    .line 235
    iget-object v8, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->timestampsUs:[J

    aget-wide v3, v8, v10

    .line 236
    iget-object v8, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;->offsets:[J

    aget-wide v5, v8, v10

    .line 239
    .end local v7    # "sampleTable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;
    .end local v9    # "sampleIndex":I
    .end local v10    # "secondSampleIndex":I
    .end local v11    # "sampleTimeUs":J
    :cond_2
    goto :goto_0

    .line 240
    .end local v13    # "firstTimeUs":J
    .end local v15    # "firstOffset":J
    :cond_3
    move-wide/from16 v13, p1

    .line 241
    .restart local v13    # "firstTimeUs":J
    const-wide v15, 0x7fffffffffffffffL

    .line 245
    .restart local v15    # "firstOffset":J
    :goto_0
    const/4 v7, 0x0

    move-wide v8, v15

    .end local v15    # "firstOffset":J
    .local v7, "i":I
    .local v8, "firstOffset":J
    :goto_1
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->tracks:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;

    array-length v10, v10

    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    if-ge v7, v10, :cond_5

    .line 246
    iget v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->firstVideoTrackIndex:I

    if-eq v7, v10, :cond_4

    .line 247
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->tracks:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;

    aget-object v10, v10, v7

    iget-object v10, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    .line 248
    .local v10, "sampleTable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;
    invoke-static {v10, v13, v14, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->maybeAdjustSeekOffset(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;JJ)J

    move-result-wide v8

    .line 249
    cmp-long v11, v3, v11

    if-eqz v11, :cond_4

    .line 250
    invoke-static {v10, v3, v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->maybeAdjustSeekOffset(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;JJ)J

    move-result-wide v5

    .line 245
    .end local v10    # "sampleTable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;
    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 255
    .end local v7    # "i":I
    :cond_5
    new-instance v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;

    invoke-direct {v7, v13, v14, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;-><init>(JJ)V

    .line 256
    .local v7, "firstSeekPoint":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;
    cmp-long v10, v3, v11

    if-nez v10, :cond_6

    .line 257
    new-instance v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;

    invoke-direct {v10, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;)V

    return-object v10

    .line 259
    :cond_6
    new-instance v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;

    invoke-direct {v10, v3, v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;-><init>(JJ)V

    .line 260
    .local v10, "secondSeekPoint":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;
    new-instance v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;

    invoke-direct {v11, v7, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;)V

    return-object v11
.end method

.method public init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;)V
    .locals 0
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 153
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->extractorOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    .line 154
    return-void
.end method

.method public isSeekable()Z
    .locals 1

    .line 203
    const/4 v0, 0x1

    return v0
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

    .line 180
    nop

    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->parserState:I

    packed-switch v0, :pswitch_data_0

    .line 194
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 192
    :pswitch_0
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->readSample(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result v0

    return v0

    .line 187
    :pswitch_1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->readAtomPayload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 188
    const/4 v0, 0x1

    return v0

    .line 182
    :pswitch_2
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->readAtomHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 183
    const/4 v0, -0x1

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public release()V
    .locals 0

    .line 174
    return-void
.end method

.method public seek(JJ)V
    .locals 2
    .param p1, "position"    # J
    .param p3, "timeUs"    # J

    .line 158
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->containerAtoms:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 159
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->atomHeaderBytesRead:I

    .line 160
    const/4 v1, -0x1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleTrackIndex:I

    .line 161
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesRead:I

    .line 162
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleBytesWritten:I

    .line 163
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->sampleCurrentNalBytesRemaining:I

    .line 164
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    .line 165
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->enterReadingAtomHeaderState()V

    goto :goto_0

    .line 166
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->tracks:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;

    if-eqz v0, :cond_1

    .line 167
    invoke-direct {p0, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;->updateSampleIndices(J)V

    .line 169
    :cond_1
    :goto_0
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

    .line 148
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Sniffer;->sniffUnfragmented(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v0

    return v0
.end method
