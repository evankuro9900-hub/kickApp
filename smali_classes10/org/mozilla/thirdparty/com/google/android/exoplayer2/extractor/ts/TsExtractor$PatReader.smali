.class Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PatReader;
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
    name = "PatReader"
.end annotation


# instance fields
.field private final patScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

.field final synthetic this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)V
    .locals 1

    .line 446
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PatReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 447
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v0, 0x4

    new-array v0, v0, [B

    invoke-direct {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;-><init>([B)V

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PatReader;->patScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    .line 448
    return-void
.end method


# virtual methods
.method public consume(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V
    .locals 10
    .param p1, "sectionData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 458
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 459
    .local v0, "tableId":I
    if-eqz v0, :cond_0

    .line 461
    return-void

    .line 466
    :cond_0
    const/4 v1, 0x7

    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 468
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v1

    const/4 v2, 0x4

    div-int/2addr v1, v2

    .line 469
    .local v1, "programCount":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v1, :cond_2

    .line 470
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PatReader;->patScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {p1, v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;I)V

    .line 471
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PatReader;->patScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    .line 472
    .local v4, "programNumber":I
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PatReader;->patScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v6, 0x3

    invoke-virtual {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 473
    nop

    .line 476
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PatReader;->patScratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    .line 473
    const/16 v6, 0xd

    if-nez v4, :cond_1

    .line 474
    invoke-virtual {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto :goto_1

    .line 476
    :cond_1
    invoke-virtual {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v5

    .line 477
    .local v5, "pid":I
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PatReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Landroid/util/SparseArray;

    move-result-object v6

    new-instance v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;

    new-instance v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;

    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PatReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-direct {v8, v9, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PmtReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;I)V

    invoke-direct {v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SectionPayloadReader;)V

    invoke-virtual {v6, v5, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 478
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PatReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$108(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)I

    .line 469
    .end local v4    # "programNumber":I
    .end local v5    # "pid":I
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 481
    .end local v3    # "i":I
    :cond_2
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PatReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_3

    .line 482
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor$PatReader;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;)Landroid/util/SparseArray;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->remove(I)V

    .line 484
    :cond_3
    return-void
.end method

.method public init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;)V
    .locals 0
    .param p1, "timestampAdjuster"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    .param p2, "extractorOutput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;
    .param p3, "idGenerator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;

    .line 454
    return-void
.end method
