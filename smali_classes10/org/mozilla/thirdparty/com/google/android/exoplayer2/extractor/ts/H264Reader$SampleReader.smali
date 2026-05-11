.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;
.super Ljava/lang/Object;
.source "H264Reader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SampleReader"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;
    }
.end annotation


# static fields
.field private static final DEFAULT_BUFFER_SIZE:I = 0x80

.field private static final NAL_UNIT_TYPE_AUD:I = 0x9

.field private static final NAL_UNIT_TYPE_IDR:I = 0x5

.field private static final NAL_UNIT_TYPE_NON_IDR:I = 0x1

.field private static final NAL_UNIT_TYPE_PARTITION_A:I = 0x2


# instance fields
.field private final allowNonIdrKeyframes:Z

.field private final bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

.field private buffer:[B

.field private bufferLength:I

.field private final detectAccessUnits:Z

.field private isFilling:Z

.field private nalUnitStartPosition:J

.field private nalUnitTimeUs:J

.field private nalUnitType:I

.field private final output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

.field private final pps:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$PpsData;",
            ">;"
        }
    .end annotation
.end field

.field private previousSliceHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;

.field private readingSample:Z

.field private sampleIsKeyframe:Z

.field private samplePosition:J

.field private sampleTimeUs:J

.field private sliceHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;

.field private final sps:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;ZZ)V
    .locals 3
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    .param p2, "allowNonIdrKeyframes"    # Z
    .param p3, "detectAccessUnits"    # Z

    .line 275
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 276
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 277
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->allowNonIdrKeyframes:Z

    .line 278
    iput-boolean p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->detectAccessUnits:Z

    .line 279
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sps:Landroid/util/SparseArray;

    .line 280
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->pps:Landroid/util/SparseArray;

    .line 281
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$1;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->previousSliceHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;

    .line 282
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$1;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sliceHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;

    .line 283
    const/16 v0, 0x80

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->buffer:[B

    .line 284
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->buffer:[B

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;-><init>([BII)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    .line 285
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->reset()V

    .line 286
    return-void
.end method

.method private outputSample(I)V
    .locals 8
    .param p1, "offset"    # I

    .line 468
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sampleIsKeyframe:Z

    move v4, v0

    .line 469
    .local v4, "flags":I
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->nalUnitStartPosition:J

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->samplePosition:J

    sub-long/2addr v0, v2

    long-to-int v5, v0

    .line 470
    .local v5, "size":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sampleTimeUs:J

    const/4 v7, 0x0

    move v6, p1

    .end local p1    # "offset":I
    .local v6, "offset":I
    invoke-interface/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleMetadata(JIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V

    .line 471
    return-void
.end method


# virtual methods
.method public appendToNalUnit([BII)V
    .locals 24
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "limit"    # I

    .line 332
    move-object/from16 v0, p0

    move/from16 v1, p2

    iget-boolean v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->isFilling:Z

    if-nez v2, :cond_0

    .line 333
    return-void

    .line 335
    :cond_0
    sub-int v2, p3, v1

    .line 336
    .local v2, "readLength":I
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->buffer:[B

    array-length v3, v3

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bufferLength:I

    add-int/2addr v4, v2

    const/4 v5, 0x2

    if-ge v3, v4, :cond_1

    .line 337
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->buffer:[B

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bufferLength:I

    add-int/2addr v4, v2

    mul-int/2addr v4, v5

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v3

    iput-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->buffer:[B

    .line 339
    :cond_1
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->buffer:[B

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bufferLength:I

    move-object/from16 v6, p1

    invoke-static {v6, v1, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 340
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bufferLength:I

    add-int/2addr v3, v2

    iput v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bufferLength:I

    .line 342
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->buffer:[B

    iget v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bufferLength:I

    const/4 v8, 0x0

    invoke-virtual {v3, v4, v8, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->reset([BII)V

    .line 343
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->canReadBits(I)Z

    move-result v3

    if-nez v3, :cond_2

    .line 344
    return-void

    .line 346
    :cond_2
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBit()V

    .line 347
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v3, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBits(I)I

    move-result v11

    .line 348
    .local v11, "nalRefIdc":I
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBits(I)V

    .line 352
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->canReadExpGolombCodedNum()Z

    move-result v3

    if-nez v3, :cond_3

    .line 353
    return-void

    .line 355
    :cond_3
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 356
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->canReadExpGolombCodedNum()Z

    move-result v3

    if-nez v3, :cond_4

    .line 357
    return-void

    .line 359
    :cond_4
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v12

    .line 360
    .local v12, "sliceType":I
    iget-boolean v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->detectAccessUnits:Z

    if-nez v3, :cond_5

    .line 362
    iput-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->isFilling:Z

    .line 363
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sliceHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;

    invoke-virtual {v3, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;->setSliceType(I)V

    .line 364
    return-void

    .line 366
    :cond_5
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->canReadExpGolombCodedNum()Z

    move-result v3

    if-nez v3, :cond_6

    .line 367
    return-void

    .line 369
    :cond_6
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v14

    .line 370
    .local v14, "picParameterSetId":I
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->pps:Landroid/util/SparseArray;

    invoke-virtual {v3, v14}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v3

    if-gez v3, :cond_7

    .line 372
    iput-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->isFilling:Z

    .line 373
    return-void

    .line 375
    :cond_7
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->pps:Landroid/util/SparseArray;

    invoke-virtual {v3, v14}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$PpsData;

    .line 376
    .local v3, "ppsData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$PpsData;
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sps:Landroid/util/SparseArray;

    iget v9, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$PpsData;->seqParameterSetId:I

    invoke-virtual {v7, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    move-object v10, v7

    check-cast v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;

    .line 377
    .local v10, "spsData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;
    iget-boolean v7, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;->separateColorPlaneFlag:Z

    if-eqz v7, :cond_9

    .line 378
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v7, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->canReadBits(I)Z

    move-result v7

    if-nez v7, :cond_8

    .line 379
    return-void

    .line 381
    :cond_8
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v7, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBits(I)V

    .line 383
    :cond_9
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    iget v7, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;->frameNumLength:I

    invoke-virtual {v5, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->canReadBits(I)Z

    move-result v5

    if-nez v5, :cond_a

    .line 384
    return-void

    .line 386
    :cond_a
    const/4 v5, 0x0

    .line 387
    .local v5, "fieldPicFlag":Z
    const/4 v7, 0x0

    .line 388
    .local v7, "bottomFieldFlagPresent":Z
    const/4 v9, 0x0

    .line 389
    .local v9, "bottomFieldFlag":Z
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    iget v15, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;->frameNumLength:I

    invoke-virtual {v13, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBits(I)I

    move-result v13

    .line 390
    .local v13, "frameNum":I
    iget-boolean v15, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;->frameMbsOnlyFlag:Z

    const/4 v8, 0x1

    if-nez v15, :cond_e

    .line 391
    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v15, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->canReadBits(I)Z

    move-result v15

    if-nez v15, :cond_b

    .line 392
    return-void

    .line 394
    :cond_b
    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBit()Z

    move-result v5

    .line 395
    if-eqz v5, :cond_d

    .line 396
    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v15, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->canReadBits(I)Z

    move-result v15

    if-nez v15, :cond_c

    .line 397
    return-void

    .line 399
    :cond_c
    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBit()Z

    move-result v9

    .line 400
    const/4 v7, 0x1

    move v15, v5

    move/from16 v16, v7

    move/from16 v17, v9

    goto :goto_0

    .line 395
    :cond_d
    move v15, v5

    move/from16 v16, v7

    move/from16 v17, v9

    goto :goto_0

    .line 390
    :cond_e
    move v15, v5

    move/from16 v16, v7

    move/from16 v17, v9

    .line 403
    .end local v5    # "fieldPicFlag":Z
    .end local v7    # "bottomFieldFlagPresent":Z
    .end local v9    # "bottomFieldFlag":Z
    .local v15, "fieldPicFlag":Z
    .local v16, "bottomFieldFlagPresent":Z
    .local v17, "bottomFieldFlag":Z
    :goto_0
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->nalUnitType:I

    if-ne v5, v4, :cond_f

    move/from16 v18, v8

    goto :goto_1

    :cond_f
    const/16 v18, 0x0

    .line 404
    .local v18, "idrPicFlag":Z
    :goto_1
    const/4 v4, 0x0

    .line 405
    .local v4, "idrPicId":I
    if-eqz v18, :cond_11

    .line 406
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->canReadExpGolombCodedNum()Z

    move-result v5

    if-nez v5, :cond_10

    .line 407
    return-void

    .line 409
    :cond_10
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v4

    move/from16 v19, v4

    goto :goto_2

    .line 405
    :cond_11
    move/from16 v19, v4

    .line 411
    .end local v4    # "idrPicId":I
    .local v19, "idrPicId":I
    :goto_2
    const/4 v4, 0x0

    .line 412
    .local v4, "picOrderCntLsb":I
    const/4 v5, 0x0

    .line 413
    .local v5, "deltaPicOrderCntBottom":I
    const/4 v7, 0x0

    .line 414
    .local v7, "deltaPicOrderCnt0":I
    const/4 v9, 0x0

    .line 415
    .local v9, "deltaPicOrderCnt1":I
    iget v8, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;->picOrderCountType:I

    if-nez v8, :cond_14

    .line 416
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    iget v1, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;->picOrderCntLsbLength:I

    invoke-virtual {v8, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->canReadBits(I)Z

    move-result v1

    if-nez v1, :cond_12

    .line 417
    return-void

    .line 419
    :cond_12
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    iget v8, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;->picOrderCntLsbLength:I

    invoke-virtual {v1, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBits(I)I

    move-result v4

    .line 420
    iget-boolean v1, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$PpsData;->bottomFieldPicOrderInFramePresentFlag:Z

    if-eqz v1, :cond_17

    if-nez v15, :cond_17

    .line 421
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->canReadExpGolombCodedNum()Z

    move-result v1

    if-nez v1, :cond_13

    .line 422
    return-void

    .line 424
    :cond_13
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readSignedExpGolombCodedInt()I

    move-result v5

    move/from16 v20, v4

    move/from16 v21, v5

    move/from16 v22, v7

    move/from16 v23, v9

    goto :goto_3

    .line 426
    :cond_14
    iget v1, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;->picOrderCountType:I

    const/4 v8, 0x1

    if-ne v1, v8, :cond_17

    iget-boolean v1, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;->deltaPicOrderAlwaysZeroFlag:Z

    if-nez v1, :cond_17

    .line 428
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->canReadExpGolombCodedNum()Z

    move-result v1

    if-nez v1, :cond_15

    .line 429
    return-void

    .line 431
    :cond_15
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readSignedExpGolombCodedInt()I

    move-result v7

    .line 432
    iget-boolean v1, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$PpsData;->bottomFieldPicOrderInFramePresentFlag:Z

    if-eqz v1, :cond_17

    if-nez v15, :cond_17

    .line 433
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->canReadExpGolombCodedNum()Z

    move-result v1

    if-nez v1, :cond_16

    .line 434
    return-void

    .line 436
    :cond_16
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bitArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readSignedExpGolombCodedInt()I

    move-result v9

    move/from16 v20, v4

    move/from16 v21, v5

    move/from16 v22, v7

    move/from16 v23, v9

    goto :goto_3

    .line 439
    :cond_17
    move/from16 v20, v4

    move/from16 v21, v5

    move/from16 v22, v7

    move/from16 v23, v9

    .end local v4    # "picOrderCntLsb":I
    .end local v5    # "deltaPicOrderCntBottom":I
    .end local v7    # "deltaPicOrderCnt0":I
    .end local v9    # "deltaPicOrderCnt1":I
    .local v20, "picOrderCntLsb":I
    .local v21, "deltaPicOrderCntBottom":I
    .local v22, "deltaPicOrderCnt0":I
    .local v23, "deltaPicOrderCnt1":I
    :goto_3
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sliceHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;

    invoke-virtual/range {v9 .. v23}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;->setAll(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;IIIIZZZZIIIII)V

    .line 442
    const/4 v1, 0x0

    iput-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->isFilling:Z

    .line 443
    return-void
.end method

.method public endNalUnit(JIZZ)Z
    .locals 6
    .param p1, "position"    # J
    .param p3, "offset"    # I
    .param p4, "hasOutputFormat"    # Z
    .param p5, "randomAccessIndicator"    # Z

    .line 447
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->nalUnitType:I

    const/16 v1, 0x9

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->detectAccessUnits:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sliceHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->previousSliceHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;

    .line 448
    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 450
    :cond_0
    if-eqz p4, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->readingSample:Z

    if-eqz v0, :cond_1

    .line 451
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->nalUnitStartPosition:J

    sub-long v0, p1, v0

    long-to-int v0, v0

    .line 452
    .local v0, "nalUnitLength":I
    add-int v1, p3, v0

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->outputSample(I)V

    .line 454
    .end local v0    # "nalUnitLength":I
    :cond_1
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->nalUnitStartPosition:J

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->samplePosition:J

    .line 455
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->nalUnitTimeUs:J

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sampleTimeUs:J

    .line 456
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sampleIsKeyframe:Z

    .line 457
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->readingSample:Z

    .line 460
    :cond_2
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->allowNonIdrKeyframes:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sliceHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;->isISlice()Z

    move-result v0

    goto :goto_0

    :cond_3
    move v0, p5

    .line 461
    .local v0, "treatIFrameAsKeyframe":Z
    :goto_0
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sampleIsKeyframe:Z

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->nalUnitType:I

    const/4 v5, 0x5

    if-eq v4, v5, :cond_4

    if-eqz v0, :cond_5

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->nalUnitType:I

    if-ne v4, v3, :cond_5

    :cond_4
    move v2, v3

    :cond_5
    or-int/2addr v1, v2

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sampleIsKeyframe:Z

    .line 464
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sampleIsKeyframe:Z

    return v1
.end method

.method public needsSpsPps()Z
    .locals 1

    .line 289
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->detectAccessUnits:Z

    return v0
.end method

.method public putPps(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$PpsData;)V
    .locals 2
    .param p1, "ppsData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$PpsData;

    .line 297
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->pps:Landroid/util/SparseArray;

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$PpsData;->picParameterSetId:I

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 298
    return-void
.end method

.method public putSps(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;)V
    .locals 2
    .param p1, "spsData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;

    .line 293
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sps:Landroid/util/SparseArray;

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;->seqParameterSetId:I

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 294
    return-void
.end method

.method public reset()V
    .locals 1

    .line 301
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->isFilling:Z

    .line 302
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->readingSample:Z

    .line 303
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sliceHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;->clear()V

    .line 304
    return-void
.end method

.method public startNalUnit(JIJ)V
    .locals 3
    .param p1, "position"    # J
    .param p3, "type"    # I
    .param p4, "pesTimeUs"    # J

    .line 307
    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->nalUnitType:I

    .line 308
    iput-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->nalUnitTimeUs:J

    .line 309
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->nalUnitStartPosition:J

    .line 310
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->allowNonIdrKeyframes:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->nalUnitType:I

    if-eq v0, v1, :cond_1

    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->detectAccessUnits:Z

    if-eqz v0, :cond_2

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->nalUnitType:I

    const/4 v2, 0x5

    if-eq v0, v2, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->nalUnitType:I

    if-eq v0, v1, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->nalUnitType:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    .line 315
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->previousSliceHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;

    .line 316
    .local v0, "newSliceHeader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sliceHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->previousSliceHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;

    .line 317
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sliceHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;

    .line 318
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->sliceHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;->clear()V

    .line 319
    const/4 v2, 0x0

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->bufferLength:I

    .line 320
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->isFilling:Z

    .line 322
    .end local v0    # "newSliceHeader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader$SliceHeaderData;
    :cond_2
    return-void
.end method
