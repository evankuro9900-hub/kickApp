.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;
.super Ljava/lang/Object;
.source "FlacStreamMetadata.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;
    }
.end annotation


# static fields
.field public static final NOT_IN_LOOKUP_TABLE:I = -0x1

.field private static final SEPARATOR:Ljava/lang/String; = "="

.field private static final TAG:Ljava/lang/String; = "FlacStreamMetadata"


# instance fields
.field public final bitsPerSample:I

.field public final bitsPerSampleLookupKey:I

.field public final channels:I

.field public final maxBlockSizeSamples:I

.field public final maxFrameSize:I

.field private final metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

.field public final minBlockSizeSamples:I

.field public final minFrameSize:I

.field public final sampleRate:I

.field public final sampleRateLookupKey:I

.field public final seekTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;

.field public final totalSamples:J


# direct methods
.method public constructor <init>(IIIIIIIJLjava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 12
    .param p1, "minBlockSizeSamples"    # I
    .param p2, "maxBlockSizeSamples"    # I
    .param p3, "minFrameSize"    # I
    .param p4, "maxFrameSize"    # I
    .param p5, "sampleRate"    # I
    .param p6, "channels"    # I
    .param p7, "bitsPerSample"    # I
    .param p8, "totalSamples"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIIIIJ",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;",
            ">;)V"
        }
    .end annotation

    .line 138
    .local p10, "vorbisComments":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local p11, "pictureFrames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;>;"
    nop

    .line 148
    invoke-static/range {p10 .. p11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->buildMetadata(Ljava/util/List;Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v11

    .line 138
    const/4 v10, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-wide/from16 v8, p8

    invoke-direct/range {v0 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;-><init>(IIIIIIIJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)V

    .line 149
    return-void
.end method

.method private constructor <init>(IIIIIIIJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)V
    .locals 1
    .param p1, "minBlockSizeSamples"    # I
    .param p2, "maxBlockSizeSamples"    # I
    .param p3, "minFrameSize"    # I
    .param p4, "maxFrameSize"    # I
    .param p5, "sampleRate"    # I
    .param p6, "channels"    # I
    .param p7, "bitsPerSample"    # I
    .param p8, "totalSamples"    # J
    .param p10, "seekTable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;
    .param p11, "metadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 162
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->minBlockSizeSamples:I

    .line 163
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->maxBlockSizeSamples:I

    .line 164
    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->minFrameSize:I

    .line 165
    iput p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->maxFrameSize:I

    .line 166
    iput p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->sampleRate:I

    .line 167
    invoke-static {p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->getSampleRateLookupKey(I)I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->sampleRateLookupKey:I

    .line 168
    iput p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->channels:I

    .line 169
    iput p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->bitsPerSample:I

    .line 170
    invoke-static {p7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->getBitsPerSampleLookupKey(I)I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->bitsPerSampleLookupKey:I

    .line 171
    iput-wide p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->totalSamples:J

    .line 172
    iput-object p10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->seekTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;

    .line 173
    iput-object p11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 174
    return-void
.end method

.method public constructor <init>([BI)V
    .locals 3
    .param p1, "data"    # [B
    .param p2, "offset"    # I

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;-><init>([B)V

    .line 111
    .local v0, "scratch":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    mul-int/lit8 v1, p2, 0x8

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->setPosition(I)V

    .line 112
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v2

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->minBlockSizeSamples:I

    .line 113
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->maxBlockSizeSamples:I

    .line 114
    const/16 v1, 0x18

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v2

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->minFrameSize:I

    .line 115
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->maxFrameSize:I

    .line 116
    const/16 v1, 0x14

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->sampleRate:I

    .line 117
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->sampleRate:I

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->getSampleRateLookupKey(I)I

    move-result v1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->sampleRateLookupKey:I

    .line 118
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->channels:I

    .line 119
    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->bitsPerSample:I

    .line 120
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->bitsPerSample:I

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->getBitsPerSampleLookupKey(I)I

    move-result v1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->bitsPerSampleLookupKey:I

    .line 121
    const/16 v1, 0x24

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBitsToLong(I)J

    move-result-wide v1

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->totalSamples:J

    .line 122
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->seekTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;

    .line 123
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 124
    return-void
.end method

.method private static buildMetadata(Ljava/util/List;Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;"
        }
    .end annotation

    .line 365
    .local p0, "vorbisComments":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p1, "pictureFrames":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;>;"
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 366
    return-object v1

    .line 369
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 370
    .local v0, "metadataEntries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 371
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 372
    .local v3, "vorbisComment":Ljava/lang/String;
    const-string v4, "="

    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->splitAtFirst(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 373
    .local v4, "keyAndValue":[Ljava/lang/String;
    array-length v5, v4

    const/4 v6, 0x2

    if-eq v5, v6, :cond_1

    .line 374
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to parse Vorbis comment: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "FlacStreamMetadata"

    invoke-static {v6, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 376
    :cond_1
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/VorbisComment;

    const/4 v6, 0x0

    aget-object v6, v4, v6

    const/4 v7, 0x1

    aget-object v7, v4, v7

    invoke-direct {v5, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/VorbisComment;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    .local v5, "entry":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/VorbisComment;
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 370
    .end local v3    # "vorbisComment":Ljava/lang/String;
    .end local v4    # "keyAndValue":[Ljava/lang/String;
    .end local v5    # "entry":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/VorbisComment;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 380
    .end local v2    # "i":I
    :cond_2
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 382
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;-><init>(Ljava/util/List;)V

    :goto_2
    return-object v1
.end method

.method private static getBitsPerSampleLookupKey(I)I
    .locals 1
    .param p0, "bitsPerSample"    # I

    .line 346
    sparse-switch p0, :sswitch_data_0

    .line 358
    const/4 v0, -0x1

    return v0

    .line 356
    :sswitch_0
    const/4 v0, 0x6

    return v0

    .line 354
    :sswitch_1
    const/4 v0, 0x5

    return v0

    .line 352
    :sswitch_2
    const/4 v0, 0x4

    return v0

    .line 350
    :sswitch_3
    const/4 v0, 0x2

    return v0

    .line 348
    :sswitch_4
    const/4 v0, 0x1

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x8 -> :sswitch_4
        0xc -> :sswitch_3
        0x10 -> :sswitch_2
        0x14 -> :sswitch_1
        0x18 -> :sswitch_0
    .end sparse-switch
.end method

.method private static getSampleRateLookupKey(I)I
    .locals 1
    .param p0, "sampleRate"    # I

    .line 317
    sparse-switch p0, :sswitch_data_0

    .line 341
    const/4 v0, -0x1

    return v0

    .line 323
    :sswitch_0
    const/4 v0, 0x3

    return v0

    .line 321
    :sswitch_1
    const/4 v0, 0x2

    return v0

    .line 339
    :sswitch_2
    const/16 v0, 0xb

    return v0

    .line 319
    :sswitch_3
    const/4 v0, 0x1

    return v0

    .line 337
    :sswitch_4
    const/16 v0, 0xa

    return v0

    .line 335
    :sswitch_5
    const/16 v0, 0x9

    return v0

    .line 333
    :sswitch_6
    const/16 v0, 0x8

    return v0

    .line 331
    :sswitch_7
    const/4 v0, 0x7

    return v0

    .line 329
    :sswitch_8
    const/4 v0, 0x6

    return v0

    .line 327
    :sswitch_9
    const/4 v0, 0x5

    return v0

    .line 325
    :sswitch_a
    const/4 v0, 0x4

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x1f40 -> :sswitch_a
        0x3e80 -> :sswitch_9
        0x5622 -> :sswitch_8
        0x5dc0 -> :sswitch_7
        0x7d00 -> :sswitch_6
        0xac44 -> :sswitch_5
        0xbb80 -> :sswitch_4
        0x15888 -> :sswitch_3
        0x17700 -> :sswitch_2
        0x2b110 -> :sswitch_1
        0x2ee00 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method public copyWithPictureFrames(Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;"
        }
    .end annotation

    .line 300
    .local p1, "pictureFrames":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;>;"
    nop

    .line 302
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->buildMetadata(Ljava/util/List;Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v0

    .line 301
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->getMetadataCopyWithAppendedEntriesFrom(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v12

    .line 303
    .local v12, "appendedMetadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->minBlockSizeSamples:I

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->maxBlockSizeSamples:I

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->minFrameSize:I

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->maxFrameSize:I

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->sampleRate:I

    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->channels:I

    iget v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->bitsPerSample:I

    iget-wide v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->totalSamples:J

    iget-object v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->seekTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;

    invoke-direct/range {v1 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;-><init>(IIIIIIIJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)V

    return-object v1
.end method

.method public copyWithSeekTable(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;
    .locals 12
    .param p1, "seekTable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;

    .line 265
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->minBlockSizeSamples:I

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->maxBlockSizeSamples:I

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->minFrameSize:I

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->maxFrameSize:I

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->sampleRate:I

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->channels:I

    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->bitsPerSample:I

    iget-wide v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->totalSamples:J

    iget-object v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-object v10, p1

    .end local p1    # "seekTable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;
    .local v10, "seekTable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;
    invoke-direct/range {v0 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;-><init>(IIIIIIIJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)V

    return-object v0
.end method

.method public copyWithVorbisComments(Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;"
        }
    .end annotation

    .line 281
    .local p1, "vorbisComments":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    nop

    .line 283
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->buildMetadata(Ljava/util/List;Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v0

    .line 282
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->getMetadataCopyWithAppendedEntriesFrom(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v12

    .line 284
    .local v12, "appendedMetadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->minBlockSizeSamples:I

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->maxBlockSizeSamples:I

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->minFrameSize:I

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->maxFrameSize:I

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->sampleRate:I

    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->channels:I

    iget v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->bitsPerSample:I

    iget-wide v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->totalSamples:J

    iget-object v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->seekTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;

    invoke-direct/range {v1 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;-><init>(IIIIIIIJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)V

    return-object v1
.end method

.method public getApproxBytesPerFrame()J
    .locals 6

    .line 208
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->maxFrameSize:I

    if-lez v0, :cond_0

    .line 209
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->maxFrameSize:I

    int-to-long v0, v0

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->minFrameSize:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    const-wide/16 v2, 0x2

    div-long/2addr v0, v2

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    .local v0, "approxBytesPerFrame":J
    goto :goto_1

    .line 214
    .end local v0    # "approxBytesPerFrame":J
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->minBlockSizeSamples:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->maxBlockSizeSamples:I

    if-ne v0, v1, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->minBlockSizeSamples:I

    if-lez v0, :cond_1

    .line 215
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->minBlockSizeSamples:I

    int-to-long v0, v0

    goto :goto_0

    .line 216
    :cond_1
    const-wide/16 v0, 0x1000

    :goto_0
    nop

    .line 217
    .local v0, "blockSizeSamples":J
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->channels:I

    int-to-long v2, v2

    mul-long/2addr v2, v0

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->bitsPerSample:I

    int-to-long v4, v4

    mul-long/2addr v2, v4

    const-wide/16 v4, 0x8

    div-long/2addr v2, v4

    const-wide/16 v4, 0x40

    add-long/2addr v2, v4

    move-wide v0, v2

    .line 219
    .local v0, "approxBytesPerFrame":J
    :goto_1
    return-wide v0
.end method

.method public getBitRate()I
    .locals 2

    .line 183
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->bitsPerSample:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->sampleRate:I

    mul-int/2addr v0, v1

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->channels:I

    mul-int/2addr v0, v1

    return v0
.end method

.method public getDurationUs()J
    .locals 4

    .line 191
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->totalSamples:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->totalSamples:J

    const-wide/32 v2, 0xf4240

    mul-long/2addr v0, v2

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->sampleRate:I

    int-to-long v2, v2

    div-long/2addr v0, v2

    :goto_0
    return-wide v0
.end method

.method public getFormat([BLorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 17
    .param p1, "streamMarkerAndInfoBlock"    # [B
    .param p2, "id3Metadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 235
    move-object/from16 v0, p0

    const/4 v1, 0x4

    const/16 v2, -0x80

    aput-byte v2, p1, v1

    .line 236
    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->maxFrameSize:I

    if-lez v1, :cond_0

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->maxFrameSize:I

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    :goto_0
    move v6, v1

    .line 237
    .local v6, "maxInputSize":I
    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->getMetadataCopyWithAppendedEntriesFrom(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v16

    .line 239
    .local v16, "metadataWithId3":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    nop

    .line 243
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->getBitRate()I

    move-result v5

    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->channels:I

    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->sampleRate:I

    .line 250
    invoke-static/range {p1 .. p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v12

    .line 239
    const/4 v2, 0x0

    const-string v3, "audio/flac"

    const/4 v4, 0x0

    const/4 v9, -0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v2 .. v16}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createAudioSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIIIILjava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;ILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v2

    return-object v2
.end method

.method public getMaxDecodedFrameSize()I
    .locals 2

    .line 178
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->maxBlockSizeSamples:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->channels:I

    mul-int/2addr v0, v1

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->bitsPerSample:I

    div-int/lit8 v1, v1, 0x8

    mul-int/2addr v0, v1

    return v0
.end method

.method public getMetadataCopyWithAppendedEntriesFrom(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 1
    .param p1, "other"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 260
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    if-nez v0, :cond_0

    move-object v0, p1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->copyWithAppendedEntriesFrom(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public getSampleNumber(J)J
    .locals 10
    .param p1, "timeUs"    # J

    .line 201
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->sampleRate:I

    int-to-long v0, v0

    mul-long/2addr v0, p1

    const-wide/32 v2, 0xf4240

    div-long v4, v0, v2

    .line 202
    .local v4, "sampleNumber":J
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->totalSamples:J

    const-wide/16 v2, 0x1

    sub-long v8, v0, v2

    const-wide/16 v6, 0x0

    invoke-static/range {v4 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(JJJ)J

    move-result-wide v0

    return-wide v0
.end method
