.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;
.super Ljava/lang/Object;
.source "Id3Decoder.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;
    }
.end annotation


# static fields
.field private static final FRAME_FLAG_V3_HAS_GROUP_IDENTIFIER:I = 0x20

.field private static final FRAME_FLAG_V3_IS_COMPRESSED:I = 0x80

.field private static final FRAME_FLAG_V3_IS_ENCRYPTED:I = 0x40

.field private static final FRAME_FLAG_V4_HAS_DATA_LENGTH:I = 0x1

.field private static final FRAME_FLAG_V4_HAS_GROUP_IDENTIFIER:I = 0x40

.field private static final FRAME_FLAG_V4_IS_COMPRESSED:I = 0x8

.field private static final FRAME_FLAG_V4_IS_ENCRYPTED:I = 0x4

.field private static final FRAME_FLAG_V4_IS_UNSYNCHRONIZED:I = 0x2

.field public static final ID3_HEADER_LENGTH:I = 0xa

.field public static final ID3_TAG:I = 0x494433

.field private static final ID3_TEXT_ENCODING_ISO_8859_1:I = 0x0

.field private static final ID3_TEXT_ENCODING_UTF_16:I = 0x1

.field private static final ID3_TEXT_ENCODING_UTF_16BE:I = 0x2

.field private static final ID3_TEXT_ENCODING_UTF_8:I = 0x3

.field public static final NO_FRAMES_PREDICATE:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;

.field private static final TAG:Ljava/lang/String; = "Id3Decoder"


# instance fields
.field private final framePredicate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 60
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->NO_FRAMES_PREDICATE:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 89
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)V

    .line 90
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)V
    .locals 0
    .param p1, "framePredicate"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->framePredicate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;

    .line 97
    return-void
.end method

.method private static copyOfRangeIfValid([BII)[B
    .locals 1
    .param p0, "data"    # [B
    .param p1, "from"    # I
    .param p2, "to"    # I

    .line 802
    if-gt p2, p1, :cond_0

    .line 804
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->EMPTY_BYTE_ARRAY:[B

    return-object v0

    .line 806
    :cond_0
    invoke-static {p0, p1, p2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    return-object v0
.end method

.method private static decodeApicFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ApicFrame;
    .locals 12
    .param p0, "id3Data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "frameSize"    # I
    .param p2, "majorVersion"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 530
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 531
    .local v0, "encoding":I
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getCharsetName(I)Ljava/lang/String;

    move-result-object v1

    .line 533
    .local v1, "charset":Ljava/lang/String;
    add-int/lit8 v2, p1, -0x1

    new-array v2, v2, [B

    .line 534
    .local v2, "data":[B
    add-int/lit8 v3, p1, -0x1

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 538
    const/4 v3, 0x2

    const-string v5, "image/"

    const-string v6, "ISO-8859-1"

    if-ne p2, v3, :cond_0

    .line 539
    const/4 v3, 0x2

    .line 540
    .local v3, "mimeTypeEndIndex":I
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    new-instance v7, Ljava/lang/String;

    const/4 v8, 0x3

    invoke-direct {v7, v2, v4, v8, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->toLowerInvariant(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 541
    .local v4, "mimeType":Ljava/lang/String;
    const-string v5, "image/jpg"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 542
    const-string v4, "image/jpeg"

    goto :goto_0

    .line 545
    .end local v3    # "mimeTypeEndIndex":I
    .end local v4    # "mimeType":Ljava/lang/String;
    :cond_0
    invoke-static {v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result v3

    .line 546
    .restart local v3    # "mimeTypeEndIndex":I
    new-instance v7, Ljava/lang/String;

    invoke-direct {v7, v2, v4, v3, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->toLowerInvariant(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 547
    .restart local v4    # "mimeType":Ljava/lang/String;
    const/16 v6, 0x2f

    invoke-virtual {v4, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    const/4 v7, -0x1

    if-ne v6, v7, :cond_1

    .line 548
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 552
    :cond_1
    :goto_0
    add-int/lit8 v5, v3, 0x1

    aget-byte v5, v2, v5

    and-int/lit16 v5, v5, 0xff

    .line 554
    .local v5, "pictureType":I
    add-int/lit8 v6, v3, 0x2

    .line 555
    .local v6, "descriptionStartIndex":I
    invoke-static {v2, v6, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfEos([BII)I

    move-result v7

    .line 556
    .local v7, "descriptionEndIndex":I
    new-instance v8, Ljava/lang/String;

    sub-int v9, v7, v6

    invoke-direct {v8, v2, v6, v9, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 559
    .local v8, "description":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->delimiterLength(I)I

    move-result v9

    add-int/2addr v9, v7

    .line 560
    .local v9, "pictureDataStartIndex":I
    array-length v10, v2

    invoke-static {v2, v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->copyOfRangeIfValid([BII)[B

    move-result-object v10

    .line 562
    .local v10, "pictureData":[B
    new-instance v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ApicFrame;

    invoke-direct {v11, v4, v8, v5, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ApicFrame;-><init>(Ljava/lang/String;Ljava/lang/String;I[B)V

    return-object v11
.end method

.method private static decodeBinaryFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/BinaryFrame;
    .locals 2
    .param p0, "id3Data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "frameSize"    # I
    .param p2, "id"    # Ljava/lang/String;

    .line 707
    new-array v0, p1, [B

    .line 708
    .local v0, "frame":[B
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 710
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/BinaryFrame;

    invoke-direct {v1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/BinaryFrame;-><init>(Ljava/lang/String;[B)V

    return-object v1
.end method

.method private static decodeChapterFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIZILorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ChapterFrame;
    .locals 17
    .param p0, "id3Data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "frameSize"    # I
    .param p2, "majorVersion"    # I
    .param p3, "unsignedIntFrameSizeHack"    # Z
    .param p4, "frameHeaderSize"    # I
    .param p5, "framePredicate"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 601
    move-object/from16 v0, p0

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v1

    .line 602
    .local v1, "framePosition":I
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-static {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result v2

    .line 603
    .local v2, "chapterIdEndIndex":I
    new-instance v3, Ljava/lang/String;

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    sub-int v5, v2, v1

    const-string v6, "ISO-8859-1"

    invoke-direct {v3, v4, v1, v5, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    move-object v8, v3

    .line 605
    .local v8, "chapterId":Ljava/lang/String;
    add-int/lit8 v3, v2, 0x1

    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 607
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v9

    .line 608
    .local v9, "startTime":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v10

    .line 609
    .local v10, "endTime":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v3

    .line 610
    .local v3, "startOffset":J
    const-wide v5, 0xffffffffL

    cmp-long v7, v3, v5

    if-nez v7, :cond_0

    .line 611
    const-wide/16 v3, -0x1

    move-wide v11, v3

    goto :goto_0

    .line 610
    :cond_0
    move-wide v11, v3

    .line 613
    .end local v3    # "startOffset":J
    .local v11, "startOffset":J
    :goto_0
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v3

    .line 614
    .local v3, "endOffset":J
    cmp-long v5, v3, v5

    if-nez v5, :cond_1

    .line 615
    const-wide/16 v3, -0x1

    move-wide v13, v3

    goto :goto_1

    .line 614
    :cond_1
    move-wide v13, v3

    .line 618
    .end local v3    # "endOffset":J
    .local v13, "endOffset":J
    :goto_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 619
    .local v3, "subFrames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;>;"
    add-int v4, v1, p1

    .line 620
    .local v4, "limit":I
    :goto_2
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v5

    if-ge v5, v4, :cond_3

    .line 621
    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move-object/from16 v15, p5

    move/from16 v16, v1

    .end local v1    # "framePosition":I
    .local v16, "framePosition":I
    invoke-static {v5, v0, v6, v7, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeFrame(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ZILorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;

    move-result-object v1

    .line 623
    .local v1, "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    if-eqz v1, :cond_2

    .line 624
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 626
    .end local v1    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    :cond_2
    move/from16 v1, v16

    goto :goto_2

    .line 628
    .end local v16    # "framePosition":I
    .local v1, "framePosition":I
    :cond_3
    move/from16 v16, v1

    .end local v1    # "framePosition":I
    .restart local v16    # "framePosition":I
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;

    .line 629
    .local v1, "subFrameArray":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 630
    new-instance v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ChapterFrame;

    move-object v15, v1

    .end local v1    # "subFrameArray":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    .local v15, "subFrameArray":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    invoke-direct/range {v7 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ChapterFrame;-><init>(Ljava/lang/String;IIJJ[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;)V

    return-object v7
.end method

.method private static decodeChapterTOCFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIZILorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ChapterTocFrame;
    .locals 16
    .param p0, "id3Data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "frameSize"    # I
    .param p2, "majorVersion"    # I
    .param p3, "unsignedIntFrameSizeHack"    # Z
    .param p4, "frameHeaderSize"    # I
    .param p5, "framePredicate"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 641
    move-object/from16 v0, p0

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v1

    .line 642
    .local v1, "framePosition":I
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-static {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result v2

    .line 643
    .local v2, "elementIdEndIndex":I
    new-instance v3, Ljava/lang/String;

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    sub-int v5, v2, v1

    const-string v6, "ISO-8859-1"

    invoke-direct {v3, v4, v1, v5, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    move-object v8, v3

    .line 645
    .local v8, "elementId":Ljava/lang/String;
    add-int/lit8 v3, v2, 0x1

    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 647
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v3

    .line 648
    .local v3, "ctocFlags":I
    and-int/lit8 v4, v3, 0x2

    const/4 v5, 0x0

    const/4 v7, 0x1

    if-eqz v4, :cond_0

    move v9, v7

    goto :goto_0

    :cond_0
    move v9, v5

    .line 649
    .local v9, "isRoot":Z
    :goto_0
    and-int/lit8 v4, v3, 0x1

    if-eqz v4, :cond_1

    move v10, v7

    goto :goto_1

    :cond_1
    move v10, v5

    .line 651
    .local v10, "isOrdered":Z
    :goto_1
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v4

    .line 652
    .local v4, "childCount":I
    new-array v11, v4, [Ljava/lang/String;

    .line 653
    .local v11, "children":[Ljava/lang/String;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_2
    if-ge v5, v4, :cond_2

    .line 654
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v7

    .line 655
    .local v7, "startIndex":I
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-static {v12, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result v12

    .line 656
    .local v12, "endIndex":I
    new-instance v13, Ljava/lang/String;

    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    sub-int v15, v12, v7

    invoke-direct {v13, v14, v7, v15, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    aput-object v13, v11, v5

    .line 657
    add-int/lit8 v13, v12, 0x1

    invoke-virtual {v0, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 653
    .end local v7    # "startIndex":I
    .end local v12    # "endIndex":I
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 660
    .end local v5    # "i":I
    :cond_2
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 661
    .local v5, "subFrames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;>;"
    add-int v6, v1, p1

    .line 662
    .local v6, "limit":I
    :goto_3
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v7

    if-ge v7, v6, :cond_4

    .line 663
    move/from16 v13, p2

    move/from16 v14, p3

    move/from16 v15, p4

    move-object/from16 v7, p5

    invoke-static {v13, v0, v14, v15, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeFrame(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ZILorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;

    move-result-object v12

    .line 665
    .local v12, "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    if-eqz v12, :cond_3

    .line 666
    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 668
    .end local v12    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    :cond_3
    goto :goto_3

    .line 670
    :cond_4
    move/from16 v13, p2

    move/from16 v14, p3

    move/from16 v15, p4

    move-object/from16 v7, p5

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v12

    new-array v12, v12, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;

    .line 671
    .local v12, "subFrameArray":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 672
    new-instance v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ChapterTocFrame;

    invoke-direct/range {v7 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ChapterTocFrame;-><init>(Ljava/lang/String;ZZ[Ljava/lang/String;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;)V

    return-object v7
.end method

.method private static decodeCommentFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/CommentFrame;
    .locals 10
    .param p0, "id3Data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "frameSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 568
    const/4 v0, 0x4

    if-ge p1, v0, :cond_0

    .line 570
    const/4 v0, 0x0

    return-object v0

    .line 573
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 574
    .local v0, "encoding":I
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getCharsetName(I)Ljava/lang/String;

    move-result-object v1

    .line 576
    .local v1, "charset":Ljava/lang/String;
    const/4 v2, 0x3

    new-array v3, v2, [B

    .line 577
    .local v3, "data":[B
    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 578
    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v3, v4, v2}, Ljava/lang/String;-><init>([BII)V

    .line 580
    .local v5, "language":Ljava/lang/String;
    add-int/lit8 v2, p1, -0x4

    new-array v2, v2, [B

    .line 581
    .end local v3    # "data":[B
    .local v2, "data":[B
    add-int/lit8 v3, p1, -0x4

    invoke-virtual {p0, v2, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 583
    invoke-static {v2, v4, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfEos([BII)I

    move-result v3

    .line 584
    .local v3, "descriptionEndIndex":I
    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v2, v4, v3, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 586
    .local v6, "description":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->delimiterLength(I)I

    move-result v4

    add-int/2addr v4, v3

    .line 587
    .local v4, "textStartIndex":I
    invoke-static {v2, v4, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfEos([BII)I

    move-result v7

    .line 588
    .local v7, "textEndIndex":I
    invoke-static {v2, v4, v7, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeStringIfValid([BIILjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 590
    .local v8, "text":Ljava/lang/String;
    new-instance v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/CommentFrame;

    invoke-direct {v9, v5, v6, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/CommentFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v9
.end method

.method private static decodeFrame(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ZILorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    .locals 20
    .param p0, "majorVersion"    # I
    .param p1, "id3Data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "unsignedIntFrameSizeHack"    # Z
    .param p3, "frameHeaderSize"    # I
    .param p4, "framePredicate"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;

    .line 280
    move/from16 v3, p0

    move-object/from16 v7, p1

    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    .line 281
    .local v1, "frameId0":I
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v4

    .line 282
    .local v4, "frameId1":I
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v5

    .line 283
    .local v5, "frameId2":I
    const/4 v8, 0x3

    if-lt v3, v8, :cond_0

    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v2

    move v6, v2

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    .line 286
    .local v6, "frameId3":I
    :goto_0
    const/4 v9, 0x4

    if-ne v3, v9, :cond_2

    .line 287
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v2

    .line 288
    .local v2, "frameSize":I
    if-nez p2, :cond_1

    .line 289
    and-int/lit16 v10, v2, 0xff

    shr-int/lit8 v11, v2, 0x8

    and-int/lit16 v11, v11, 0xff

    shl-int/lit8 v11, v11, 0x7

    or-int/2addr v10, v11

    shr-int/lit8 v11, v2, 0x10

    and-int/lit16 v11, v11, 0xff

    shl-int/lit8 v11, v11, 0xe

    or-int/2addr v10, v11

    shr-int/lit8 v11, v2, 0x18

    and-int/lit16 v11, v11, 0xff

    shl-int/lit8 v11, v11, 0x15

    or-int v2, v10, v11

    move v10, v2

    goto :goto_1

    .line 288
    :cond_1
    move v10, v2

    goto :goto_1

    .line 292
    .end local v2    # "frameSize":I
    :cond_2
    if-ne v3, v8, :cond_3

    .line 293
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v2

    move v10, v2

    .restart local v2    # "frameSize":I
    goto :goto_1

    .line 295
    .end local v2    # "frameSize":I
    :cond_3
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v2

    move v10, v2

    .line 298
    .local v10, "frameSize":I
    :goto_1
    if-lt v3, v8, :cond_4

    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v2

    goto :goto_2

    :cond_4
    const/4 v2, 0x0

    :goto_2
    move v11, v2

    .line 299
    .local v11, "flags":I
    const/4 v12, 0x0

    if-nez v1, :cond_5

    if-nez v4, :cond_5

    if-nez v5, :cond_5

    if-nez v6, :cond_5

    if-nez v10, :cond_5

    if-nez v11, :cond_5

    .line 302
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v0

    invoke-virtual {v7, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 303
    return-object v12

    .line 306
    :cond_5
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v2

    add-int v13, v2, v10

    .line 307
    .local v13, "nextFramePosition":I
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v2

    const-string v14, "Id3Decoder"

    if-le v13, v2, :cond_6

    .line 308
    const-string v0, "Frame size exceeds remaining tag data"

    invoke-static {v14, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 309
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v0

    invoke-virtual {v7, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 310
    return-object v12

    .line 313
    :cond_6
    if-eqz p4, :cond_7

    .line 314
    move v2, v3

    move v3, v1

    move-object/from16 v1, p4

    .end local v1    # "frameId0":I
    .local v3, "frameId0":I
    invoke-interface/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;->evaluate(IIIII)Z

    move-result v15

    move v1, v3

    move v3, v2

    move v2, v4

    move v4, v5

    move v5, v6

    .end local v3    # "frameId0":I
    .end local v6    # "frameId3":I
    .restart local v1    # "frameId0":I
    .local v2, "frameId1":I
    .local v4, "frameId2":I
    .local v5, "frameId3":I
    if-nez v15, :cond_8

    .line 316
    invoke-virtual {v7, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 317
    return-object v12

    .line 313
    .end local v2    # "frameId1":I
    .local v4, "frameId1":I
    .local v5, "frameId2":I
    .restart local v6    # "frameId3":I
    :cond_7
    move v2, v4

    move v4, v5

    move v5, v6

    .line 321
    .end local v6    # "frameId3":I
    .restart local v2    # "frameId1":I
    .local v4, "frameId2":I
    .local v5, "frameId3":I
    :cond_8
    const/4 v6, 0x0

    .line 322
    .local v6, "isCompressed":Z
    const/4 v15, 0x0

    .line 323
    .local v15, "isEncrypted":Z
    const/16 v16, 0x0

    .line 324
    .local v16, "isUnsynchronized":Z
    const/16 v17, 0x0

    .line 325
    .local v17, "hasDataLength":Z
    const/16 v18, 0x0

    .line 326
    .local v18, "hasGroupIdentifier":Z
    const/4 v0, 0x1

    if-ne v3, v8, :cond_c

    .line 327
    and-int/lit16 v8, v11, 0x80

    if-eqz v8, :cond_9

    move v8, v0

    goto :goto_3

    :cond_9
    const/4 v8, 0x0

    :goto_3
    move v6, v8

    .line 328
    and-int/lit8 v8, v11, 0x40

    if-eqz v8, :cond_a

    move v8, v0

    goto :goto_4

    :cond_a
    const/4 v8, 0x0

    :goto_4
    move v15, v8

    .line 329
    and-int/lit8 v8, v11, 0x20

    if-eqz v8, :cond_b

    move/from16 v19, v0

    goto :goto_5

    :cond_b
    const/16 v19, 0x0

    :goto_5
    move/from16 v18, v19

    .line 331
    move/from16 v17, v6

    move v8, v6

    goto :goto_b

    .line 332
    :cond_c
    if-ne v3, v9, :cond_12

    .line 333
    and-int/lit8 v8, v11, 0x40

    if-eqz v8, :cond_d

    move v8, v0

    goto :goto_6

    :cond_d
    const/4 v8, 0x0

    :goto_6
    move/from16 v18, v8

    .line 334
    and-int/lit8 v8, v11, 0x8

    if-eqz v8, :cond_e

    move v8, v0

    goto :goto_7

    :cond_e
    const/4 v8, 0x0

    :goto_7
    move v6, v8

    .line 335
    and-int/lit8 v8, v11, 0x4

    if-eqz v8, :cond_f

    move v8, v0

    goto :goto_8

    :cond_f
    const/4 v8, 0x0

    :goto_8
    move v15, v8

    .line 336
    and-int/lit8 v8, v11, 0x2

    if-eqz v8, :cond_10

    move v8, v0

    goto :goto_9

    :cond_10
    const/4 v8, 0x0

    :goto_9
    move/from16 v16, v8

    .line 337
    and-int/lit8 v8, v11, 0x1

    if-eqz v8, :cond_11

    move/from16 v19, v0

    goto :goto_a

    :cond_11
    const/16 v19, 0x0

    :goto_a
    move/from16 v17, v19

    move v8, v6

    goto :goto_b

    .line 332
    :cond_12
    move v8, v6

    .line 340
    .end local v6    # "isCompressed":Z
    .local v8, "isCompressed":Z
    :goto_b
    if-nez v8, :cond_28

    if-eqz v15, :cond_13

    move-object v9, v7

    move v7, v1

    move-object v1, v9

    move v9, v5

    move-object/from16 v19, v12

    move v12, v2

    goto/16 :goto_12

    .line 346
    :cond_13
    if-eqz v18, :cond_14

    .line 347
    add-int/lit8 v10, v10, -0x1

    .line 348
    invoke-virtual {v7, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 350
    :cond_14
    if-eqz v17, :cond_15

    .line 351
    add-int/lit8 v10, v10, -0x4

    .line 352
    invoke-virtual {v7, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 354
    :cond_15
    if-eqz v16, :cond_16

    .line 355
    invoke-static {v7, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->removeUnsynchronization(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)I

    move-result v10

    .line 360
    :cond_16
    const/16 v0, 0x54

    const/4 v6, 0x2

    const/16 v9, 0x58

    if-ne v1, v0, :cond_18

    if-ne v2, v9, :cond_18

    if-ne v4, v9, :cond_18

    if-eq v3, v6, :cond_17

    if-ne v5, v9, :cond_18

    .line 362
    :cond_17
    :try_start_0
    invoke-static {v7, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeTxxxFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v0

    move-object v9, v7

    move v7, v1

    move-object v1, v9

    move v9, v5

    move-object/from16 v19, v12

    move v12, v2

    move v2, v10

    move v10, v4

    .local v0, "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    goto/16 :goto_e

    .line 363
    .end local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    :cond_18
    if-ne v1, v0, :cond_19

    .line 364
    invoke-static {v3, v1, v2, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getFrameId(IIIII)Ljava/lang/String;

    move-result-object v0

    .line 365
    .local v0, "id":Ljava/lang/String;
    invoke-static {v7, v10, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeTextInformationFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v6
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v6

    .line 366
    .local v0, "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    move-object v9, v7

    move v7, v1

    move-object v1, v9

    move v9, v5

    move-object/from16 v19, v12

    move v12, v2

    move v2, v10

    move v10, v4

    goto/16 :goto_e

    .line 405
    .end local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    :catchall_0
    move-exception v0

    move-object v9, v7

    move v7, v1

    move-object v1, v9

    move v12, v2

    move v9, v5

    move v2, v10

    move v10, v4

    goto/16 :goto_11

    .line 401
    :catch_0
    move-exception v0

    move-object v9, v7

    move v7, v1

    move-object v1, v9

    move v9, v5

    move-object/from16 v19, v12

    move v12, v2

    :goto_c
    move v2, v10

    move v10, v4

    goto/16 :goto_10

    .line 366
    :cond_19
    move-object/from16 v19, v12

    const/16 v12, 0x57

    if-ne v1, v12, :cond_1b

    if-ne v2, v9, :cond_1b

    if-ne v4, v9, :cond_1b

    if-eq v3, v6, :cond_1a

    if-ne v5, v9, :cond_1b

    .line 368
    :cond_1a
    :try_start_1
    invoke-static {v7, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeWxxxFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/UrlLinkFrame;

    move-result-object v0

    move-object v9, v7

    move v7, v1

    move-object v1, v9

    move v12, v2

    move v9, v5

    move v2, v10

    move v10, v4

    .restart local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    goto/16 :goto_e

    .line 369
    .end local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    :cond_1b
    if-ne v1, v12, :cond_1c

    .line 370
    invoke-static {v3, v1, v2, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getFrameId(IIIII)Ljava/lang/String;

    move-result-object v0

    .line 371
    .local v0, "id":Ljava/lang/String;
    invoke-static {v7, v10, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeUrlLinkFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/UrlLinkFrame;

    move-result-object v6

    move-object v0, v6

    .line 372
    .local v0, "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    move-object v9, v7

    move v7, v1

    move-object v1, v9

    move v12, v2

    move v9, v5

    move v2, v10

    move v10, v4

    goto/16 :goto_e

    .line 401
    .end local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    :catch_1
    move-exception v0

    move-object v9, v7

    move v7, v1

    move-object v1, v9

    move v12, v2

    move v9, v5

    goto :goto_c

    .line 372
    :cond_1c
    const/16 v9, 0x49

    const/16 v12, 0x50

    if-ne v1, v12, :cond_1d

    const/16 v0, 0x52

    if-ne v2, v0, :cond_1d

    if-ne v4, v9, :cond_1d

    const/16 v0, 0x56

    if-ne v5, v0, :cond_1d

    .line 373
    invoke-static {v7, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodePrivFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/PrivFrame;

    move-result-object v0

    move-object v9, v7

    move v7, v1

    move-object v1, v9

    move v12, v2

    move v9, v5

    move v2, v10

    move v10, v4

    .restart local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    goto/16 :goto_e

    .line 374
    .end local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    :cond_1d
    const/16 v0, 0x47

    const/16 v9, 0x4f

    if-ne v1, v0, :cond_1f

    const/16 v0, 0x45

    if-ne v2, v0, :cond_1f

    if-ne v4, v9, :cond_1f

    const/16 v0, 0x42

    if-eq v5, v0, :cond_1e

    if-ne v3, v6, :cond_1f

    .line 376
    :cond_1e
    invoke-static {v7, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeGeobFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/GeobFrame;

    move-result-object v0

    move-object v9, v7

    move v7, v1

    move-object v1, v9

    move v12, v2

    move v9, v5

    move v2, v10

    move v10, v4

    .restart local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    goto/16 :goto_e

    .line 377
    .end local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    :cond_1f
    const/16 v0, 0x41

    const/16 v9, 0x43

    if-ne v3, v6, :cond_20

    if-ne v1, v12, :cond_21

    const/16 v6, 0x49

    if-ne v2, v6, :cond_21

    if-ne v4, v9, :cond_21

    goto :goto_d

    :cond_20
    if-ne v1, v0, :cond_21

    if-ne v2, v12, :cond_21

    const/16 v6, 0x49

    if-ne v4, v6, :cond_21

    if-ne v5, v9, :cond_21

    .line 379
    :goto_d
    invoke-static {v7, v10, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeApicFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ApicFrame;

    move-result-object v0

    move-object v9, v7

    move v7, v1

    move-object v1, v9

    move v12, v2

    move v9, v5

    move v2, v10

    move v10, v4

    .restart local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    goto/16 :goto_e

    .line 380
    .end local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    :cond_21
    const/16 v6, 0x4d

    if-ne v1, v9, :cond_23

    const/16 v12, 0x4f

    if-ne v2, v12, :cond_23

    if-ne v4, v6, :cond_23

    if-eq v5, v6, :cond_22

    const/4 v12, 0x2

    if-ne v3, v12, :cond_23

    .line 382
    :cond_22
    invoke-static {v7, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeCommentFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/CommentFrame;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v9, v7

    move v7, v1

    move-object v1, v9

    move v12, v2

    move v9, v5

    move v2, v10

    move v10, v4

    .restart local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    goto/16 :goto_e

    .line 383
    .end local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    :cond_23
    if-ne v1, v9, :cond_24

    const/16 v12, 0x48

    if-ne v2, v12, :cond_24

    if-ne v4, v0, :cond_24

    const/16 v0, 0x50

    if-ne v5, v0, :cond_24

    .line 384
    move-object v6, v7

    move v7, v1

    move-object v1, v6

    move-object/from16 v6, p4

    move v12, v2

    move v9, v5

    move v2, v10

    move/from16 v5, p3

    move v10, v4

    move/from16 v4, p2

    .end local v1    # "frameId0":I
    .end local v4    # "frameId2":I
    .end local v5    # "frameId3":I
    .local v2, "frameSize":I
    .local v7, "frameId0":I
    .local v9, "frameId3":I
    .local v10, "frameId2":I
    .local v12, "frameId1":I
    :try_start_2
    invoke-static/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeChapterFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIZILorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ChapterFrame;

    move-result-object v0
    :try_end_2
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move/from16 v3, p0

    move-object/from16 v1, p1

    .restart local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    goto :goto_e

    .line 405
    .end local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    :catchall_1
    move-exception v0

    move/from16 v3, p0

    move-object/from16 v1, p1

    goto/16 :goto_11

    .line 401
    :catch_2
    move-exception v0

    move/from16 v3, p0

    move-object/from16 v1, p1

    goto/16 :goto_10

    .line 383
    .end local v7    # "frameId0":I
    .end local v9    # "frameId3":I
    .end local v12    # "frameId1":I
    .restart local v1    # "frameId0":I
    .local v2, "frameId1":I
    .restart local v4    # "frameId2":I
    .restart local v5    # "frameId3":I
    .local v10, "frameSize":I
    :cond_24
    move v7, v1

    move v12, v2

    move v1, v5

    move v2, v10

    move v10, v4

    .line 386
    .end local v4    # "frameId2":I
    .end local v5    # "frameId3":I
    .local v1, "frameId3":I
    .local v2, "frameSize":I
    .restart local v7    # "frameId0":I
    .local v10, "frameId2":I
    .restart local v12    # "frameId1":I
    if-ne v7, v9, :cond_25

    const/16 v0, 0x54

    if-ne v12, v0, :cond_25

    const/16 v0, 0x4f

    if-ne v10, v0, :cond_25

    if-ne v1, v9, :cond_25

    .line 387
    move/from16 v3, p0

    move/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v6, p4

    move v9, v1

    move-object/from16 v1, p1

    .end local v1    # "frameId3":I
    .restart local v9    # "frameId3":I
    :try_start_3
    invoke-static/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeChapterTOCFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIZILorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/ChapterTocFrame;

    move-result-object v0

    .restart local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    goto :goto_e

    .line 386
    .end local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    .end local v9    # "frameId3":I
    .restart local v1    # "frameId3":I
    :cond_25
    move/from16 v3, p0

    move v9, v1

    move-object/from16 v1, p1

    .line 389
    .end local v1    # "frameId3":I
    .restart local v9    # "frameId3":I
    if-ne v7, v6, :cond_26

    const/16 v0, 0x4c

    if-ne v12, v0, :cond_26

    if-ne v10, v0, :cond_26

    const/16 v0, 0x54

    if-ne v9, v0, :cond_26

    .line 390
    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeMlltFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/MlltFrame;

    move-result-object v0

    .restart local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    goto :goto_e

    .line 392
    .end local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    :cond_26
    invoke-static {v3, v7, v12, v10, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getFrameId(IIIII)Ljava/lang/String;

    move-result-object v0

    .line 393
    .local v0, "id":Ljava/lang/String;
    invoke-static {v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeBinaryFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/BinaryFrame;

    move-result-object v4

    move-object v0, v4

    .line 395
    .local v0, "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    :goto_e
    if-nez v0, :cond_27

    .line 396
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to decode frame: id="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 397
    invoke-static {v3, v7, v12, v10, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getFrameId(IIIII)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", frameSize="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 396
    invoke-static {v14, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_f

    .line 401
    .end local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    :catch_3
    move-exception v0

    goto :goto_10

    .line 400
    .restart local v0    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    :cond_27
    :goto_f
    nop

    .line 405
    invoke-virtual {v1, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 400
    return-object v0

    .line 402
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    :goto_10
    :try_start_4
    const-string v4, "Unsupported character encoding"

    invoke-static {v14, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 403
    nop

    .line 405
    invoke-virtual {v1, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 403
    return-object v19

    .line 405
    .end local v0    # "e":Ljava/io/UnsupportedEncodingException;
    :catchall_2
    move-exception v0

    :goto_11
    invoke-virtual {v1, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 406
    throw v0

    .line 340
    .end local v7    # "frameId0":I
    .end local v9    # "frameId3":I
    .end local v12    # "frameId1":I
    .local v1, "frameId0":I
    .local v2, "frameId1":I
    .restart local v4    # "frameId2":I
    .restart local v5    # "frameId3":I
    .local v10, "frameSize":I
    :cond_28
    move-object v9, v7

    move v7, v1

    move-object v1, v9

    move v9, v5

    move-object/from16 v19, v12

    move v12, v2

    .line 341
    .end local v1    # "frameId0":I
    .end local v2    # "frameId1":I
    .end local v5    # "frameId3":I
    .restart local v7    # "frameId0":I
    .restart local v9    # "frameId3":I
    .restart local v12    # "frameId1":I
    :goto_12
    const-string v0, "Skipping unsupported compressed or encrypted frame"

    invoke-static {v14, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    invoke-virtual {v1, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 343
    return-object v19
.end method

.method private static decodeGeobFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/GeobFrame;
    .locals 14
    .param p0, "id3Data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "frameSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 504
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 505
    .local v0, "encoding":I
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getCharsetName(I)Ljava/lang/String;

    move-result-object v1

    .line 507
    .local v1, "charset":Ljava/lang/String;
    add-int/lit8 v2, p1, -0x1

    new-array v2, v2, [B

    .line 508
    .local v2, "data":[B
    add-int/lit8 v3, p1, -0x1

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 510
    invoke-static {v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result v3

    .line 511
    .local v3, "mimeTypeEndIndex":I
    new-instance v5, Ljava/lang/String;

    const-string v6, "ISO-8859-1"

    invoke-direct {v5, v2, v4, v3, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 513
    .local v5, "mimeType":Ljava/lang/String;
    add-int/lit8 v4, v3, 0x1

    .line 514
    .local v4, "filenameStartIndex":I
    invoke-static {v2, v4, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfEos([BII)I

    move-result v6

    .line 515
    .local v6, "filenameEndIndex":I
    invoke-static {v2, v4, v6, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeStringIfValid([BIILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 517
    .local v7, "filename":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->delimiterLength(I)I

    move-result v8

    add-int/2addr v8, v6

    .line 518
    .local v8, "descriptionStartIndex":I
    invoke-static {v2, v8, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfEos([BII)I

    move-result v9

    .line 519
    .local v9, "descriptionEndIndex":I
    nop

    .line 520
    invoke-static {v2, v8, v9, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeStringIfValid([BIILjava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 522
    .local v10, "description":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->delimiterLength(I)I

    move-result v11

    add-int/2addr v11, v9

    .line 523
    .local v11, "objectDataStartIndex":I
    array-length v12, v2

    invoke-static {v2, v11, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->copyOfRangeIfValid([BII)[B

    move-result-object v12

    .line 525
    .local v12, "objectData":[B
    new-instance v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/GeobFrame;

    invoke-direct {v13, v5, v7, v10, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/GeobFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V

    return-object v13
.end method

.method private static decodeHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;
    .locals 10
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 160
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v0

    const/16 v1, 0xa

    const/4 v2, 0x0

    const-string v3, "Id3Decoder"

    if-ge v0, v1, :cond_0

    .line 161
    const-string v0, "Data too short to be an ID3 tag"

    invoke-static {v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    return-object v2

    .line 165
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v0

    .line 166
    .local v0, "id":I
    const v1, 0x494433

    if-eq v0, v1, :cond_1

    .line 167
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unexpected first three bytes of ID3 tag header: 0x"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "%06X"

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    return-object v2

    .line 171
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    .line 172
    .local v1, "majorVersion":I
    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 173
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v5

    .line 174
    .local v5, "flags":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readSynchSafeInt()I

    move-result v6

    .line 176
    .local v6, "framesSize":I
    const/4 v7, 0x2

    const/4 v8, 0x4

    const/4 v9, 0x0

    if-ne v1, v7, :cond_4

    .line 177
    and-int/lit8 v7, v5, 0x40

    if-eqz v7, :cond_2

    move v7, v4

    goto :goto_0

    :cond_2
    move v7, v9

    .line 178
    .local v7, "isCompressed":Z
    :goto_0
    if-eqz v7, :cond_3

    .line 179
    const-string v4, "Skipped ID3 tag with majorVersion=2 and undefined compression scheme"

    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    return-object v2

    .line 182
    .end local v7    # "isCompressed":Z
    :cond_3
    goto :goto_4

    :cond_4
    const/4 v7, 0x3

    if-ne v1, v7, :cond_7

    .line 183
    and-int/lit8 v2, v5, 0x40

    if-eqz v2, :cond_5

    move v2, v4

    goto :goto_1

    :cond_5
    move v2, v9

    .line 184
    .local v2, "hasExtendedHeader":Z
    :goto_1
    if-eqz v2, :cond_6

    .line 185
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v3

    .line 186
    .local v3, "extendedHeaderSize":I
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 187
    add-int/lit8 v7, v3, 0x4

    sub-int/2addr v6, v7

    .line 189
    .end local v2    # "hasExtendedHeader":Z
    .end local v3    # "extendedHeaderSize":I
    :cond_6
    goto :goto_4

    :cond_7
    if-ne v1, v8, :cond_d

    .line 190
    and-int/lit8 v2, v5, 0x40

    if-eqz v2, :cond_8

    move v2, v4

    goto :goto_2

    :cond_8
    move v2, v9

    .line 191
    .restart local v2    # "hasExtendedHeader":Z
    :goto_2
    if-eqz v2, :cond_9

    .line 192
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readSynchSafeInt()I

    move-result v3

    .line 193
    .restart local v3    # "extendedHeaderSize":I
    add-int/lit8 v7, v3, -0x4

    invoke-virtual {p0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 194
    sub-int/2addr v6, v3

    .line 196
    .end local v3    # "extendedHeaderSize":I
    :cond_9
    and-int/lit8 v3, v5, 0x10

    if-eqz v3, :cond_a

    move v3, v4

    goto :goto_3

    :cond_a
    move v3, v9

    .line 197
    .local v3, "hasFooter":Z
    :goto_3
    if-eqz v3, :cond_b

    .line 198
    add-int/lit8 v6, v6, -0xa

    .line 200
    .end local v2    # "hasExtendedHeader":Z
    .end local v3    # "hasFooter":Z
    :cond_b
    nop

    .line 206
    :goto_4
    if-ge v1, v8, :cond_c

    and-int/lit16 v2, v5, 0x80

    if-eqz v2, :cond_c

    goto :goto_5

    :cond_c
    move v4, v9

    .line 207
    .local v4, "isUnsynchronized":Z
    :goto_5
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;

    invoke-direct {v2, v1, v4, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;-><init>(IZI)V

    return-object v2

    .line 201
    .end local v4    # "isUnsynchronized":Z
    :cond_d
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Skipped ID3 tag with unsupported majorVersion="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    return-object v2
.end method

.method private static decodeMlltFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/MlltFrame;
    .locals 14
    .param p0, "id3Data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "frameSize"    # I

    .line 677
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v1

    .line 678
    .local v1, "mpegFramesBetweenReference":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v2

    .line 679
    .local v2, "bytesBetweenReference":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v3

    .line 680
    .local v3, "millisecondsBetweenReference":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v6

    .line 681
    .local v6, "bitsForBytesDeviation":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v7

    .line 683
    .local v7, "bitsForMillisecondsDeviation":I
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;-><init>()V

    move-object v8, v0

    .line 684
    .local v8, "references":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    invoke-virtual {v8, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->reset(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    .line 685
    add-int/lit8 v0, p1, -0xa

    mul-int/lit8 v9, v0, 0x8

    .line 686
    .local v9, "referencesBits":I
    add-int v10, v6, v7

    .line 687
    .local v10, "bitsPerReference":I
    div-int v11, v9, v10

    .line 688
    .local v11, "referencesCount":I
    new-array v4, v11, [I

    .line 689
    .local v4, "bytesDeviations":[I
    new-array v5, v11, [I

    .line 690
    .local v5, "millisecondsDeviations":[I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, v11, :cond_0

    .line 691
    invoke-virtual {v8, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v12

    .line 692
    .local v12, "bytesDeviation":I
    invoke-virtual {v8, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v13

    .line 693
    .local v13, "millisecondsDeviation":I
    aput v12, v4, v0

    .line 694
    aput v13, v5, v0

    .line 690
    .end local v12    # "bytesDeviation":I
    .end local v13    # "millisecondsDeviation":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 697
    .end local v0    # "i":I
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/MlltFrame;

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/MlltFrame;-><init>(III[I[I)V

    return-object v0
.end method

.method private static decodePrivFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/PrivFrame;
    .locals 6
    .param p0, "id3Data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "frameSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 490
    new-array v0, p1, [B

    .line 491
    .local v0, "data":[B
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 493
    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result v2

    .line 494
    .local v2, "ownerEndIndex":I
    new-instance v3, Ljava/lang/String;

    const-string v4, "ISO-8859-1"

    invoke-direct {v3, v0, v1, v2, v4}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 496
    .local v3, "owner":Ljava/lang/String;
    add-int/lit8 v1, v2, 0x1

    .line 497
    .local v1, "privateDataStartIndex":I
    array-length v4, v0

    invoke-static {v0, v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->copyOfRangeIfValid([BII)[B

    move-result-object v4

    .line 499
    .local v4, "privateData":[B
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/PrivFrame;

    invoke-direct {v5, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/PrivFrame;-><init>(Ljava/lang/String;[B)V

    return-object v5
.end method

.method private static decodeStringIfValid([BIILjava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "data"    # [B
    .param p1, "from"    # I
    .param p2, "to"    # I
    .param p3, "charsetName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 822
    if-le p2, p1, :cond_1

    array-length v0, p0

    if-le p2, v0, :cond_0

    goto :goto_0

    .line 825
    :cond_0
    new-instance v0, Ljava/lang/String;

    sub-int v1, p2, p1

    invoke-direct {v0, p0, p1, v1, p3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    return-object v0

    .line 823
    :cond_1
    :goto_0
    const-string v0, ""

    return-object v0
.end method

.method private static decodeTextInformationFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/TextInformationFrame;
    .locals 7
    .param p0, "id3Data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "frameSize"    # I
    .param p2, "id"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 436
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ge p1, v0, :cond_0

    .line 438
    return-object v1

    .line 441
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 442
    .local v0, "encoding":I
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getCharsetName(I)Ljava/lang/String;

    move-result-object v2

    .line 444
    .local v2, "charset":Ljava/lang/String;
    add-int/lit8 v3, p1, -0x1

    new-array v3, v3, [B

    .line 445
    .local v3, "data":[B
    add-int/lit8 v4, p1, -0x1

    const/4 v5, 0x0

    invoke-virtual {p0, v3, v5, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 447
    invoke-static {v3, v5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfEos([BII)I

    move-result v4

    .line 448
    .local v4, "valueEndIndex":I
    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v3, v5, v4, v2}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 450
    .local v6, "value":Ljava/lang/String;
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    invoke-direct {v5, p2, v1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/TextInformationFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v5
.end method

.method private static decodeTxxxFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/TextInformationFrame;
    .locals 10
    .param p0, "id3Data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "frameSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 412
    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    .line 414
    const/4 v0, 0x0

    return-object v0

    .line 417
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 418
    .local v0, "encoding":I
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getCharsetName(I)Ljava/lang/String;

    move-result-object v1

    .line 420
    .local v1, "charset":Ljava/lang/String;
    add-int/lit8 v2, p1, -0x1

    new-array v2, v2, [B

    .line 421
    .local v2, "data":[B
    add-int/lit8 v3, p1, -0x1

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 423
    invoke-static {v2, v4, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfEos([BII)I

    move-result v3

    .line 424
    .local v3, "descriptionEndIndex":I
    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v2, v4, v3, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 426
    .local v5, "description":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->delimiterLength(I)I

    move-result v4

    add-int/2addr v4, v3

    .line 427
    .local v4, "valueStartIndex":I
    invoke-static {v2, v4, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfEos([BII)I

    move-result v6

    .line 428
    .local v6, "valueEndIndex":I
    invoke-static {v2, v4, v6, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeStringIfValid([BIILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 430
    .local v7, "value":Ljava/lang/String;
    new-instance v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    const-string v9, "TXXX"

    invoke-direct {v8, v9, v5, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/TextInformationFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v8
.end method

.method private static decodeUrlLinkFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/UrlLinkFrame;
    .locals 5
    .param p0, "id3Data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "frameSize"    # I
    .param p2, "id"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 479
    new-array v0, p1, [B

    .line 480
    .local v0, "data":[B
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 482
    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result v2

    .line 483
    .local v2, "urlEndIndex":I
    new-instance v3, Ljava/lang/String;

    const-string v4, "ISO-8859-1"

    invoke-direct {v3, v0, v1, v2, v4}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 485
    .local v3, "url":Ljava/lang/String;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/UrlLinkFrame;

    const/4 v4, 0x0

    invoke-direct {v1, p2, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/UrlLinkFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method private static decodeWxxxFrame(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/UrlLinkFrame;
    .locals 10
    .param p0, "id3Data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "frameSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 456
    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    .line 458
    const/4 v0, 0x0

    return-object v0

    .line 461
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 462
    .local v0, "encoding":I
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->getCharsetName(I)Ljava/lang/String;

    move-result-object v1

    .line 464
    .local v1, "charset":Ljava/lang/String;
    add-int/lit8 v2, p1, -0x1

    new-array v2, v2, [B

    .line 465
    .local v2, "data":[B
    add-int/lit8 v3, p1, -0x1

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 467
    invoke-static {v2, v4, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfEos([BII)I

    move-result v3

    .line 468
    .local v3, "descriptionEndIndex":I
    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v2, v4, v3, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 470
    .local v5, "description":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->delimiterLength(I)I

    move-result v4

    add-int/2addr v4, v3

    .line 471
    .local v4, "urlStartIndex":I
    invoke-static {v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result v6

    .line 472
    .local v6, "urlEndIndex":I
    const-string v7, "ISO-8859-1"

    invoke-static {v2, v4, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeStringIfValid([BIILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 474
    .local v7, "url":Ljava/lang/String;
    new-instance v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/UrlLinkFrame;

    const-string v9, "WXXX"

    invoke-direct {v8, v9, v5, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/UrlLinkFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v8
.end method

.method private static delimiterLength(I)I
    .locals 1
    .param p0, "encodingByte"    # I

    .line 789
    if-eqz p0, :cond_1

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    goto :goto_0

    .line 790
    :cond_0
    const/4 v0, 0x2

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 789
    :goto_1
    return v0
.end method

.method private static getCharsetName(I)Ljava/lang/String;
    .locals 1
    .param p0, "encodingByte"    # I

    .line 741
    packed-switch p0, :pswitch_data_0

    .line 750
    const-string v0, "ISO-8859-1"

    return-object v0

    .line 747
    :pswitch_0
    const-string v0, "UTF-8"

    return-object v0

    .line 745
    :pswitch_1
    const-string v0, "UTF-16BE"

    return-object v0

    .line 743
    :pswitch_2
    const-string v0, "UTF-16"

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getFrameId(IIIII)Ljava/lang/String;
    .locals 5
    .param p0, "majorVersion"    # I
    .param p1, "frameId0"    # I
    .param p2, "frameId1"    # I
    .param p3, "frameId2"    # I
    .param p4, "frameId3"    # I

    .line 756
    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%c%c%c"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 757
    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%c%c%c%c"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 756
    :goto_0
    return-object v0
.end method

.method private static indexOfEos([BII)I
    .locals 2
    .param p0, "data"    # [B
    .param p1, "fromIndex"    # I
    .param p2, "encoding"    # I

    .line 761
    invoke-static {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result v0

    .line 764
    .local v0, "terminationPos":I
    if-eqz p2, :cond_3

    const/4 v1, 0x3

    if-ne p2, v1, :cond_0

    goto :goto_1

    .line 769
    :cond_0
    :goto_0
    array-length v1, p0

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_2

    .line 770
    rem-int/lit8 v1, v0, 0x2

    if-nez v1, :cond_1

    add-int/lit8 v1, v0, 0x1

    aget-byte v1, p0, v1

    if-nez v1, :cond_1

    .line 771
    return v0

    .line 773
    :cond_1
    add-int/lit8 v1, v0, 0x1

    invoke-static {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->indexOfZeroByte([BI)I

    move-result v0

    goto :goto_0

    .line 776
    :cond_2
    array-length v1, p0

    return v1

    .line 765
    :cond_3
    :goto_1
    return v0
.end method

.method private static indexOfZeroByte([BI)I
    .locals 2
    .param p0, "data"    # [B
    .param p1, "fromIndex"    # I

    .line 780
    move v0, p1

    .local v0, "i":I
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    .line 781
    aget-byte v1, p0, v0

    if-nez v1, :cond_0

    .line 782
    return v0

    .line 780
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 785
    .end local v0    # "i":I
    :cond_1
    array-length v0, p0

    return v0
.end method

.method static synthetic lambda$static$0(IIIII)Z
    .locals 1
    .param p0, "majorVersion"    # I
    .param p1, "id0"    # I
    .param p2, "id1"    # I
    .param p3, "id2"    # I
    .param p4, "id3"    # I

    .line 61
    const/4 v0, 0x0

    return v0
.end method

.method private static removeUnsynchronization(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)I
    .locals 7
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "length"    # I

    .line 722
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    .line 723
    .local v0, "bytes":[B
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v1

    .line 724
    .local v1, "startPosition":I
    move v2, v1

    .local v2, "i":I
    :goto_0
    add-int/lit8 v3, v2, 0x1

    add-int v4, v1, p1

    if-ge v3, v4, :cond_1

    .line 725
    aget-byte v3, v0, v2

    const/16 v4, 0xff

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_0

    add-int/lit8 v3, v2, 0x1

    aget-byte v3, v0, v3

    if-nez v3, :cond_0

    .line 726
    sub-int v3, v2, v1

    .line 727
    .local v3, "relativePosition":I
    add-int/lit8 v4, v2, 0x2

    add-int/lit8 v5, v2, 0x1

    sub-int v6, p1, v3

    add-int/lit8 v6, v6, -0x2

    invoke-static {v0, v4, v0, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 728
    add-int/lit8 p1, p1, -0x1

    .line 724
    .end local v3    # "relativePosition":I
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 731
    .end local v2    # "i":I
    :cond_1
    return p1
.end method

.method private static validateFrames(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIZ)Z
    .locals 19
    .param p0, "id3Data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "majorVersion"    # I
    .param p2, "frameHeaderSize"    # I
    .param p3, "unsignedIntFrameSizeHack"    # Z

    .line 212
    move-object/from16 v1, p0

    move/from16 v2, p1

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v3

    .line 214
    .local v3, "startPosition":I
    :goto_0
    :try_start_0
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v4, 0x1

    move/from16 v5, p2

    if-lt v0, v5, :cond_e

    .line 219
    const/4 v0, 0x3

    if-lt v2, v0, :cond_0

    .line 220
    :try_start_1
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v6

    .line 221
    .local v6, "id":I
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v7

    .line 222
    .local v7, "frameSize":J
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v9

    .local v9, "flags":I
    goto :goto_1

    .line 224
    .end local v6    # "id":I
    .end local v7    # "frameSize":J
    .end local v9    # "flags":I
    :cond_0
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v6

    .line 225
    .restart local v6    # "id":I
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    int-to-long v7, v7

    .line 226
    .restart local v7    # "frameSize":J
    const/4 v9, 0x0

    .line 229
    .restart local v9    # "flags":I
    :goto_1
    const-wide/16 v10, 0x0

    if-nez v6, :cond_1

    cmp-long v12, v7, v10

    if-nez v12, :cond_1

    if-nez v9, :cond_1

    .line 231
    nop

    .line 269
    invoke-virtual {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 231
    return v4

    .line 233
    :cond_1
    const/4 v12, 0x4

    const/4 v13, 0x0

    if-ne v2, v12, :cond_3

    if-nez p3, :cond_3

    .line 235
    const-wide/32 v14, 0x808080

    and-long/2addr v14, v7

    cmp-long v10, v14, v10

    if-eqz v10, :cond_2

    .line 236
    nop

    .line 269
    invoke-virtual {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 236
    return v13

    .line 238
    :cond_2
    const-wide/16 v10, 0xff

    and-long v14, v7, v10

    const/16 v16, 0x8

    shr-long v16, v7, v16

    and-long v16, v16, v10

    const/16 v18, 0x7

    shl-long v16, v16, v18

    or-long v14, v14, v16

    const/16 v16, 0x10

    shr-long v16, v7, v16

    and-long v16, v16, v10

    const/16 v18, 0xe

    shl-long v16, v16, v18

    or-long v14, v14, v16

    const/16 v16, 0x18

    shr-long v16, v7, v16

    and-long v10, v16, v10

    const/16 v16, 0x15

    shl-long v10, v10, v16

    or-long v7, v14, v10

    .line 241
    :cond_3
    const/4 v10, 0x0

    .line 242
    .local v10, "hasGroupIdentifier":Z
    const/4 v11, 0x0

    .line 243
    .local v11, "hasDataLength":Z
    if-ne v2, v12, :cond_6

    .line 244
    and-int/lit8 v0, v9, 0x40

    if-eqz v0, :cond_4

    move v0, v4

    goto :goto_2

    :cond_4
    move v0, v13

    :goto_2
    move v10, v0

    .line 245
    and-int/lit8 v0, v9, 0x1

    if-eqz v0, :cond_5

    goto :goto_3

    :cond_5
    move v4, v13

    :goto_3
    move v11, v4

    goto :goto_6

    .line 246
    :cond_6
    if-ne v2, v0, :cond_9

    .line 247
    and-int/lit8 v0, v9, 0x20

    if-eqz v0, :cond_7

    move v0, v4

    goto :goto_4

    :cond_7
    move v0, v13

    :goto_4
    move v10, v0

    .line 249
    and-int/lit16 v0, v9, 0x80

    if-eqz v0, :cond_8

    goto :goto_5

    :cond_8
    move v4, v13

    :goto_5
    move v11, v4

    .line 251
    :cond_9
    :goto_6
    const/4 v0, 0x0

    .line 252
    .local v0, "minimumFrameSize":I
    if-eqz v10, :cond_a

    .line 253
    add-int/lit8 v0, v0, 0x1

    .line 255
    :cond_a
    if-eqz v11, :cond_b

    .line 256
    add-int/lit8 v0, v0, 0x4

    .line 258
    :cond_b
    int-to-long v14, v0

    cmp-long v4, v7, v14

    if-gez v4, :cond_c

    .line 259
    nop

    .line 269
    invoke-virtual {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 259
    return v13

    .line 261
    :cond_c
    :try_start_2
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    int-to-long v14, v4

    cmp-long v4, v14, v7

    if-gez v4, :cond_d

    .line 262
    nop

    .line 269
    invoke-virtual {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 262
    return v13

    .line 264
    :cond_d
    long-to-int v4, v7

    :try_start_3
    invoke-virtual {v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 266
    .end local v0    # "minimumFrameSize":I
    .end local v6    # "id":I
    .end local v7    # "frameSize":J
    .end local v9    # "flags":I
    .end local v10    # "hasGroupIdentifier":Z
    .end local v11    # "hasDataLength":Z
    goto/16 :goto_0

    .line 269
    :catchall_0
    move-exception v0

    goto :goto_7

    .line 267
    :cond_e
    nop

    .line 269
    invoke-virtual {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 267
    return v4

    .line 269
    :catchall_1
    move-exception v0

    move/from16 v5, p2

    :goto_7
    invoke-virtual {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 270
    throw v0
.end method


# virtual methods
.method public decode(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 3
    .param p1, "inputBuffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;

    .line 103
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 104
    .local v0, "buffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decode([BI)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v1

    return-object v1
.end method

.method public decode([BI)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 10
    .param p1, "data"    # [B
    .param p2, "size"    # I

    .line 117
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 118
    .local v0, "id3Frames":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;>;"
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v1, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([BI)V

    .line 120
    .local v1, "id3Data":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;

    move-result-object v2

    .line 121
    .local v2, "id3Header":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;
    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 122
    return-object v3

    .line 125
    :cond_0
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v4

    .line 126
    .local v4, "startPosition":I
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_1

    const/4 v5, 0x6

    goto :goto_0

    :cond_1
    const/16 v5, 0xa

    .line 127
    .local v5, "frameHeaderSize":I
    :goto_0
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)I

    move-result v6

    .line 128
    .local v6, "framesSize":I
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 129
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)I

    move-result v7

    invoke-static {v1, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->removeUnsynchronization(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)I

    move-result v6

    .line 131
    :cond_2
    add-int v7, v4, v6

    invoke-virtual {v1, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setLimit(I)V

    .line 133
    const/4 v7, 0x0

    .line 134
    .local v7, "unsignedIntFrameSizeHack":Z
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)I

    move-result v8

    const/4 v9, 0x0

    invoke-static {v1, v8, v5, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->validateFrames(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIZ)Z

    move-result v8

    if-nez v8, :cond_4

    .line 135
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)I

    move-result v8

    const/4 v9, 0x4

    if-ne v8, v9, :cond_3

    const/4 v8, 0x1

    invoke-static {v1, v9, v5, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->validateFrames(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IIZ)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 136
    const/4 v7, 0x1

    goto :goto_1

    .line 138
    :cond_3
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Failed to validate ID3 tag with majorVersion="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "Id3Decoder"

    invoke-static {v9, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    return-object v3

    .line 143
    :cond_4
    :goto_1
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v3

    if-lt v3, v5, :cond_6

    .line 144
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)I

    move-result v3

    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->framePredicate:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;

    invoke-static {v3, v1, v7, v5, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->decodeFrame(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ZILorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;

    move-result-object v3

    .line 146
    .local v3, "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    if-eqz v3, :cond_5

    .line 147
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 149
    .end local v3    # "frame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Frame;
    :cond_5
    goto :goto_1

    .line 151
    :cond_6
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    invoke-direct {v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;-><init>(Ljava/util/List;)V

    return-object v3
.end method
