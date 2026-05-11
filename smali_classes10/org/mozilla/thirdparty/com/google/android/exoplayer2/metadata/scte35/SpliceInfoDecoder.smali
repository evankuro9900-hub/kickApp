.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;
.super Ljava/lang/Object;
.source "SpliceInfoDecoder.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoder;


# static fields
.field private static final TYPE_PRIVATE_COMMAND:I = 0xff

.field private static final TYPE_SPLICE_INSERT:I = 0x5

.field private static final TYPE_SPLICE_NULL:I = 0x0

.field private static final TYPE_SPLICE_SCHEDULE:I = 0x4

.field private static final TYPE_TIME_SIGNAL:I = 0x6


# instance fields
.field private final sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final sectionHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

.field private timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 47
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    .line 48
    return-void
.end method


# virtual methods
.method public decode(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 11
    .param p1, "inputBuffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;

    .line 53
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 56
    .local v0, "buffer":Ljava/nio/ByteBuffer;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    if-eqz v1, :cond_0

    iget-wide v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->subsampleOffsetUs:J

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    .line 57
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->getTimestampOffsetUs()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1

    .line 58
    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->timeUs:J

    invoke-direct {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;-><init>(J)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    .line 59
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->timeUs:J

    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->subsampleOffsetUs:J

    sub-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;->adjustSampleTimestamp(J)J

    .line 62
    :cond_1
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    .line 63
    .local v1, "data":[B
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    .line 64
    .local v2, "size":I
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v3, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset([BI)V

    .line 65
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v3, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->reset([BI)V

    .line 68
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v4, 0x27

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 69
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v3

    int-to-long v5, v3

    .line 70
    .local v5, "ptsAdjustment":J
    const/16 v3, 0x20

    shl-long v7, v5, v3

    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v9, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v3

    int-to-long v9, v3

    or-long v5, v7, v9

    .line 72
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v7, 0x14

    invoke-virtual {v3, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 73
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v7, 0xc

    invoke-virtual {v3, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v3

    .line 74
    .local v3, "spliceCommandLength":I
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v8, 0x8

    invoke-virtual {v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v7

    .line 75
    .local v7, "spliceCommandType":I
    const/4 v8, 0x0

    .line 77
    .local v8, "command":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceCommand;
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v10, 0xe

    invoke-virtual {v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 78
    sparse-switch v7, :sswitch_data_0

    goto :goto_0

    .line 93
    :sswitch_0
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v9, v3, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;->parseFromSection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;

    move-result-object v8

    .line 94
    goto :goto_0

    .line 90
    :sswitch_1
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    invoke-static {v9, v5, v6, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/TimeSignalCommand;->parseFromSection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/TimeSignalCommand;

    move-result-object v8

    .line 91
    goto :goto_0

    .line 86
    :sswitch_2
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->timestampAdjuster:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    invoke-static {v9, v5, v6, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInsertCommand;->parseFromSection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInsertCommand;

    move-result-object v8

    .line 88
    goto :goto_0

    .line 83
    :sswitch_3
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceInfoDecoder;->sectionData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceScheduleCommand;->parseFromSection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceScheduleCommand;

    move-result-object v8

    .line 84
    goto :goto_0

    .line 80
    :sswitch_4
    new-instance v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceNullCommand;

    invoke-direct {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceNullCommand;-><init>()V

    move-object v8, v9

    .line 81
    nop

    .line 99
    :goto_0
    const/4 v9, 0x0

    if-nez v8, :cond_2

    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    new-array v9, v9, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-direct {v4, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;)V

    goto :goto_1

    :cond_2
    new-instance v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    new-array v4, v4, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    aput-object v8, v4, v9

    invoke-direct {v10, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;)V

    move-object v4, v10

    :goto_1
    return-object v4

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_4
        0x4 -> :sswitch_3
        0x5 -> :sswitch_2
        0x6 -> :sswitch_1
        0xff -> :sswitch_0
    .end sparse-switch
.end method
