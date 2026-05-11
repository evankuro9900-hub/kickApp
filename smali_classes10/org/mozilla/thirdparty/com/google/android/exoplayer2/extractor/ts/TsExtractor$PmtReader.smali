.class Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;
.super Ljava/lang/Object;
.source "TsExtractor.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionPayloadReader;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PmtReader"
.end annotation


# static fields
.field private static final TS_PMT_DESC_AC3:I = 0x6a

.field private static final TS_PMT_DESC_DTS:I = 0x7b

.field private static final TS_PMT_DESC_DVBSUBS:I = 0x59

.field private static final TS_PMT_DESC_DVB_EXT:I = 0x7f

.field private static final TS_PMT_DESC_DVB_EXT_AC4:I = 0x15

.field private static final TS_PMT_DESC_EAC3:I = 0x7a

.field private static final TS_PMT_DESC_ISO639_LANG:I = 0xa

.field private static final TS_PMT_DESC_REGISTRATION:I = 0x5


# instance fields
.field private final pid:I

.field private final pmtScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

.field final synthetic this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

.field private final trackIdToPidScratch:Landroid/util/SparseIntArray;

.field private final trackIdToReaderScratch:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;I)V
    .locals 1
    .param p2, "pid"    # I

    .line 508
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 509
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v0, 0x5

    new-array v0, v0, [B

    invoke-direct {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;-><init>([B)V

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->pmtScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    .line 510
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->trackIdToReaderScratch:Landroid/util/SparseArray;

    .line 511
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->trackIdToPidScratch:Landroid/util/SparseIntArray;

    .line 512
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->pid:I

    .line 513
    return-void
.end method

.method private readEsInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;
    .locals 15
    .param p1, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "length"    # I

    .line 640
    move-object/from16 v0, p1

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v1

    .line 641
    .local v1, "descriptorsStartPosition":I
    add-int v2, v1, p2

    .line 642
    .local v2, "descriptorsEndPosition":I
    const/4 v3, -0x1

    .line 643
    .local v3, "streamType":I
    const/4 v4, 0x0

    .line 644
    .local v4, "language":Ljava/lang/String;
    const/4 v5, 0x0

    .line 645
    .local v5, "dvbSubtitleInfos":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$DvbSubtitleInfo;>;"
    :goto_0
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v6

    if-ge v6, v2, :cond_d

    .line 646
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v6

    .line 647
    .local v6, "descriptorTag":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v7

    .line 648
    .local v7, "descriptorLength":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v8

    add-int/2addr v8, v7

    .line 649
    .local v8, "positionOfNextDescriptor":I
    const/4 v9, 0x5

    if-ne v6, v9, :cond_4

    .line 650
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v9

    .line 651
    .local v9, "formatIdentifier":J
    const-wide/32 v11, 0x41432d33

    cmp-long v11, v9, v11

    if-nez v11, :cond_0

    .line 652
    const/16 v3, 0x81

    goto :goto_1

    .line 653
    :cond_0
    const-wide/32 v11, 0x45414333

    cmp-long v11, v9, v11

    if-nez v11, :cond_1

    .line 654
    const/16 v3, 0x87

    goto :goto_1

    .line 655
    :cond_1
    const-wide/32 v11, 0x41432d34

    cmp-long v11, v9, v11

    if-nez v11, :cond_2

    .line 656
    const/16 v3, 0xac

    goto :goto_1

    .line 657
    :cond_2
    const-wide/32 v11, 0x48455643

    cmp-long v11, v9, v11

    if-nez v11, :cond_3

    .line 658
    const/16 v3, 0x24

    .line 660
    .end local v9    # "formatIdentifier":J
    :cond_3
    :goto_1
    goto :goto_3

    :cond_4
    const/16 v9, 0x6a

    if-ne v6, v9, :cond_5

    .line 661
    const/16 v3, 0x81

    goto :goto_3

    .line 662
    :cond_5
    const/16 v9, 0x7a

    if-ne v6, v9, :cond_6

    .line 663
    const/16 v3, 0x87

    goto :goto_3

    .line 664
    :cond_6
    const/16 v9, 0x7f

    if-ne v6, v9, :cond_8

    .line 666
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v9

    .line 667
    .local v9, "descriptorTagExt":I
    const/16 v10, 0x15

    if-ne v9, v10, :cond_7

    .line 669
    const/16 v3, 0xac

    .line 671
    .end local v9    # "descriptorTagExt":I
    :cond_7
    goto :goto_3

    :cond_8
    const/16 v9, 0x7b

    if-ne v6, v9, :cond_9

    .line 672
    const/16 v3, 0x8a

    goto :goto_3

    .line 673
    :cond_9
    const/16 v9, 0xa

    const/4 v10, 0x3

    if-ne v6, v9, :cond_a

    .line 674
    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    .line 676
    :cond_a
    const/16 v9, 0x59

    if-ne v6, v9, :cond_c

    .line 677
    const/16 v3, 0x59

    .line 678
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 679
    .end local v5    # "dvbSubtitleInfos":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$DvbSubtitleInfo;>;"
    .local v9, "dvbSubtitleInfos":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$DvbSubtitleInfo;>;"
    :goto_2
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v5

    if-ge v5, v8, :cond_b

    .line 680
    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 681
    .local v5, "dvbLanguage":Ljava/lang/String;
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v11

    .line 682
    .local v11, "dvbSubtitlingType":I
    const/4 v12, 0x4

    new-array v13, v12, [B

    .line 683
    .local v13, "initializationData":[B
    const/4 v14, 0x0

    invoke-virtual {v0, v13, v14, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 684
    new-instance v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$DvbSubtitleInfo;

    invoke-direct {v12, v5, v11, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$DvbSubtitleInfo;-><init>(Ljava/lang/String;I[B)V

    invoke-interface {v9, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 686
    .end local v5    # "dvbLanguage":Ljava/lang/String;
    .end local v11    # "dvbSubtitlingType":I
    .end local v13    # "initializationData":[B
    goto :goto_2

    .line 679
    :cond_b
    move-object v5, v9

    .line 689
    .end local v9    # "dvbSubtitleInfos":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$DvbSubtitleInfo;>;"
    .local v5, "dvbSubtitleInfos":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$DvbSubtitleInfo;>;"
    :cond_c
    :goto_3
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v9

    sub-int v9, v8, v9

    invoke-virtual {v0, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 690
    .end local v6    # "descriptorTag":I
    .end local v7    # "descriptorLength":I
    .end local v8    # "positionOfNextDescriptor":I
    goto/16 :goto_0

    .line 691
    :cond_d
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 692
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    .line 693
    invoke-static {v7, v1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    invoke-direct {v6, v3, v4, v5, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;-><init>(ILjava/lang/String;Ljava/util/List;[B)V

    .line 692
    return-object v6
.end method


# virtual methods
.method public consume(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V
    .locals 16
    .param p1, "sectionData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 523
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v2

    .line 524
    .local v2, "tableId":I
    const/4 v3, 0x2

    if-eq v2, v3, :cond_0

    .line 526
    return-void

    .line 530
    :cond_0
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eq v4, v6, :cond_2

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)I

    move-result v4

    if-eq v4, v3, :cond_2

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)I

    move-result v4

    if-ne v4, v6, :cond_1

    goto :goto_0

    .line 533
    :cond_1
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    .line 534
    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->getFirstSampleTimestampUs()J

    move-result-wide v7

    invoke-direct {v4, v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;-><init>(J)V

    .line 535
    .local v4, "timestampAdjuster":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 531
    .end local v4    # "timestampAdjuster":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    :cond_2
    :goto_0
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    .line 539
    .restart local v4    # "timestampAdjuster":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    :goto_1
    invoke-virtual {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 540
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v7

    .line 545
    .local v7, "programNumber":I
    const/4 v8, 0x3

    invoke-virtual {v1, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 547
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->pmtScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v1, v9, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;I)V

    .line 549
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->pmtScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v9, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 550
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->pmtScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v11, 0xd

    invoke-virtual {v10, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v10

    invoke-static {v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$402(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;I)I

    .line 553
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->pmtScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v1, v9, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;I)V

    .line 554
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->pmtScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v10, 0x4

    invoke-virtual {v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 555
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->pmtScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v12, 0xc

    invoke-virtual {v9, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v9

    .line 558
    .local v9, "programInfoLength":I
    invoke-virtual {v1, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 560
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)I

    move-result v13

    const/16 v14, 0x2000

    const/16 v15, 0x15

    if-ne v13, v3, :cond_3

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;

    move-result-object v13

    if-nez v13, :cond_3

    .line 563
    new-instance v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;

    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->EMPTY_BYTE_ARRAY:[B

    const/4 v6, 0x0

    invoke-direct {v13, v15, v6, v6, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;-><init>(ILjava/lang/String;Ljava/util/List;[B)V

    .line 564
    .local v13, "dummyEsInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$600(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$Factory;

    move-result-object v6

    invoke-interface {v6, v15, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$Factory;->createPayloadReader(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;

    move-result-object v6

    invoke-static {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$502(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;

    .line 565
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;

    move-result-object v5

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    move-result-object v6

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;

    invoke-direct {v3, v7, v15, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;-><init>(III)V

    invoke-interface {v5, v4, v6, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;->init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;)V

    .line 569
    .end local v13    # "dummyEsInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;
    :cond_3
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->trackIdToReaderScratch:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->clear()V

    .line 570
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->trackIdToPidScratch:Landroid/util/SparseIntArray;

    invoke-virtual {v3}, Landroid/util/SparseIntArray;->clear()V

    .line 571
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v3

    .line 572
    .local v3, "remainingEntriesLength":I
    :goto_2
    if-lez v3, :cond_a

    .line 573
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->pmtScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v6, 0x5

    invoke-virtual {v1, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;I)V

    .line 574
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->pmtScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v5

    .line 575
    .local v5, "streamType":I
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->pmtScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v6, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 576
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->pmtScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v6, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v6

    .line 577
    .local v6, "elementaryPid":I
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->pmtScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v13, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 578
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->pmtScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v13, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v13

    .line 579
    .local v13, "esInfoLength":I
    invoke-direct {v0, v1, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->readEsInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;

    move-result-object v8

    .line 580
    .local v8, "esInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;
    const/4 v10, 0x6

    if-ne v5, v10, :cond_4

    .line 581
    iget v5, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;->streamType:I

    .line 583
    :cond_4
    add-int/lit8 v10, v13, 0x5

    sub-int/2addr v3, v10

    .line 585
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)I

    move-result v10

    const/4 v11, 0x2

    if-ne v10, v11, :cond_5

    move v10, v5

    goto :goto_3

    :cond_5
    move v10, v6

    .line 586
    .local v10, "trackId":I
    :goto_3
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$800(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Landroid/util/SparseBooleanArray;

    move-result-object v11

    invoke-virtual {v11, v10}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 587
    goto :goto_5

    .line 590
    :cond_6
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)I

    move-result v11

    const/4 v12, 0x2

    if-ne v11, v12, :cond_7

    if-ne v5, v15, :cond_7

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;

    move-result-object v11

    goto :goto_4

    .line 591
    :cond_7
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$600(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$Factory;

    move-result-object v11

    invoke-interface {v11, v5, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$Factory;->createPayloadReader(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;

    move-result-object v11

    :goto_4
    nop

    .line 592
    .local v11, "reader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)I

    move-result v12

    const/4 v15, 0x2

    if-ne v12, v15, :cond_8

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->trackIdToPidScratch:Landroid/util/SparseIntArray;

    .line 593
    invoke-virtual {v12, v10, v14}, Landroid/util/SparseIntArray;->get(II)I

    move-result v12

    if-ge v6, v12, :cond_9

    .line 594
    :cond_8
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->trackIdToPidScratch:Landroid/util/SparseIntArray;

    invoke-virtual {v12, v10, v6}, Landroid/util/SparseIntArray;->put(II)V

    .line 595
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->trackIdToReaderScratch:Landroid/util/SparseArray;

    invoke-virtual {v12, v10, v11}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 597
    .end local v5    # "streamType":I
    .end local v6    # "elementaryPid":I
    .end local v8    # "esInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$EsInfo;
    .end local v10    # "trackId":I
    .end local v11    # "reader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;
    .end local v13    # "esInfoLength":I
    :cond_9
    nop

    .line 572
    :goto_5
    const/4 v8, 0x3

    const/4 v10, 0x4

    const/16 v11, 0xd

    const/16 v12, 0xc

    const/16 v15, 0x15

    goto/16 :goto_2

    .line 599
    :cond_a
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->trackIdToPidScratch:Landroid/util/SparseIntArray;

    invoke-virtual {v5}, Landroid/util/SparseIntArray;->size()I

    move-result v5

    .line 600
    .local v5, "trackIdCount":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_6
    if-ge v6, v5, :cond_d

    .line 601
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->trackIdToPidScratch:Landroid/util/SparseIntArray;

    invoke-virtual {v8, v6}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v8

    .line 602
    .local v8, "trackId":I
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->trackIdToPidScratch:Landroid/util/SparseIntArray;

    invoke-virtual {v10, v6}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v10

    .line 603
    .local v10, "trackPid":I
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$800(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Landroid/util/SparseBooleanArray;

    move-result-object v11

    const/4 v12, 0x1

    invoke-virtual {v11, v8, v12}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 604
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$900(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Landroid/util/SparseBooleanArray;

    move-result-object v11

    invoke-virtual {v11, v10, v12}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 605
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->trackIdToReaderScratch:Landroid/util/SparseArray;

    invoke-virtual {v11, v6}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;

    .line 606
    .restart local v11    # "reader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;
    if-eqz v11, :cond_c

    .line 607
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;

    move-result-object v12

    if-eq v11, v12, :cond_b

    .line 608
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    move-result-object v12

    new-instance v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;

    invoke-direct {v13, v7, v8, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;-><init>(III)V

    invoke-interface {v11, v4, v12, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;->init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;)V

    .line 611
    :cond_b
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Landroid/util/SparseArray;

    move-result-object v12

    invoke-virtual {v12, v10, v11}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 600
    .end local v8    # "trackId":I
    .end local v10    # "trackPid":I
    .end local v11    # "reader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader;
    :cond_c
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 615
    .end local v6    # "i":I
    :cond_d
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)I

    move-result v6

    .line 622
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    .line 615
    const/4 v15, 0x2

    if-ne v6, v15, :cond_e

    .line 616
    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$1000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Z

    move-result v6

    if-nez v6, :cond_10

    .line 617
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    move-result-object v6

    invoke-interface {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->endTracks()V

    .line 618
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    const/4 v10, 0x0

    invoke-static {v6, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$102(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;I)I

    .line 619
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    const/4 v12, 0x1

    invoke-static {v6, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$1002(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;Z)Z

    goto :goto_8

    .line 622
    :cond_e
    const/4 v10, 0x0

    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Landroid/util/SparseArray;

    move-result-object v6

    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->pid:I

    invoke-virtual {v6, v8}, Landroid/util/SparseArray;->remove(I)V

    .line 623
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)I

    move-result v8

    const/4 v12, 0x1

    if-ne v8, v12, :cond_f

    move v8, v10

    goto :goto_7

    :cond_f
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)I

    move-result v8

    sub-int/2addr v8, v12

    :goto_7
    invoke-static {v6, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$102(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;I)I

    .line 624
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)I

    move-result v6

    if-nez v6, :cond_10

    .line 625
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;

    move-result-object v6

    invoke-interface {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->endTracks()V

    .line 626
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    const/4 v12, 0x1

    invoke-static {v6, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$1002(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;Z)Z

    .line 629
    :cond_10
    :goto_8
    return-void
.end method

.method public init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;)V
    .locals 0
    .param p1, "timestampAdjuster"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    .param p2, "extractorOutput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;
    .param p3, "idGenerator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;

    .line 519
    return-void
.end method
