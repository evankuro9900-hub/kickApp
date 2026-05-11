.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;
.super Ljava/lang/Object;
.source "VorbisUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CodeBook;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$Mode;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "VorbisUtil"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 500
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 502
    return-void
.end method

.method public static iLog(I)I
    .locals 1
    .param p0, "x"    # I

    .line 109
    const/4 v0, 0x0

    .line 110
    .local v0, "val":I
    :goto_0
    if-lez p0, :cond_0

    .line 111
    add-int/lit8 v0, v0, 0x1

    .line 112
    ushr-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 114
    :cond_0
    return v0
.end method

.method private static mapType1QuantValues(JJ)J
    .locals 6
    .param p0, "entries"    # J
    .param p2, "dimension"    # J

    .line 497
    long-to-double v0, p0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    long-to-double v4, p2

    div-double/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-long v0, v0

    return-wide v0
.end method

.method private static readBook(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CodeBook;
    .locals 11
    .param p0, "bitArray"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 436
    const/16 v0, 0x18

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v1

    const v2, 0x564342

    if-ne v1, v2, :cond_b

    .line 440
    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v3

    .line 441
    .local v3, "dimensions":I
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v4

    .line 442
    .local v4, "entries":I
    new-array v5, v4, [J

    .line 444
    .local v5, "lengthMap":[J
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBit()Z

    move-result v7

    .line 445
    .local v7, "isOrdered":Z
    const/4 v0, 0x5

    const/4 v1, 0x1

    if-nez v7, :cond_3

    .line 446
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBit()Z

    move-result v2

    .line 447
    .local v2, "isSparse":Z
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    array-length v8, v5

    if-ge v6, v8, :cond_2

    .line 448
    if-eqz v2, :cond_1

    .line 449
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBit()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 450
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v8

    add-int/2addr v8, v1

    int-to-long v8, v8

    aput-wide v8, v5, v6

    goto :goto_1

    .line 452
    :cond_0
    const-wide/16 v8, 0x0

    aput-wide v8, v5, v6

    goto :goto_1

    .line 455
    :cond_1
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v8

    add-int/2addr v8, v1

    int-to-long v8, v8

    aput-wide v8, v5, v6

    .line 447
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 458
    .end local v2    # "isSparse":Z
    .end local v6    # "i":I
    :cond_2
    goto :goto_4

    .line 459
    :cond_3
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v0

    add-int/2addr v0, v1

    .line 460
    .local v0, "length":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_2
    array-length v6, v5

    if-ge v2, v6, :cond_5

    .line 461
    sub-int v6, v4, v2

    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->iLog(I)I

    move-result v6

    invoke-virtual {p0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v6

    .line 462
    .local v6, "num":I
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_3
    if-ge v8, v6, :cond_4

    array-length v9, v5

    if-ge v2, v9, :cond_4

    .line 463
    int-to-long v9, v0

    aput-wide v9, v5, v2

    .line 462
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 465
    .end local v8    # "j":I
    :cond_4
    nop

    .end local v6    # "num":I
    add-int/lit8 v0, v0, 0x1

    .line 466
    goto :goto_2

    .line 469
    .end local v0    # "length":I
    .end local v2    # "i":I
    :cond_5
    :goto_4
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v6

    .line 470
    .local v6, "lookupType":I
    const/4 v2, 0x2

    if-gt v6, v2, :cond_a

    .line 472
    if-eq v6, v1, :cond_6

    if-ne v6, v2, :cond_9

    .line 473
    :cond_6
    const/16 v2, 0x20

    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 474
    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 475
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v0

    add-int/2addr v0, v1

    .line 476
    .local v0, "valueBits":I
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 478
    if-ne v6, v1, :cond_8

    .line 479
    if-eqz v3, :cond_7

    .line 480
    int-to-long v1, v4

    int-to-long v8, v3

    invoke-static {v1, v2, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->mapType1QuantValues(JJ)J

    move-result-wide v1

    .local v1, "lookupValuesCount":J
    goto :goto_5

    .line 482
    .end local v1    # "lookupValuesCount":J
    :cond_7
    const-wide/16 v1, 0x0

    .restart local v1    # "lookupValuesCount":J
    goto :goto_5

    .line 485
    .end local v1    # "lookupValuesCount":J
    :cond_8
    int-to-long v1, v4

    int-to-long v8, v3

    mul-long/2addr v1, v8

    .line 488
    .restart local v1    # "lookupValuesCount":J
    :goto_5
    int-to-long v8, v0

    mul-long/2addr v8, v1

    long-to-int v8, v8

    invoke-virtual {p0, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 490
    .end local v0    # "valueBits":I
    .end local v1    # "lookupValuesCount":J
    :cond_9
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CodeBook;

    invoke-direct/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CodeBook;-><init>(II[JIZ)V

    return-object v2

    .line 471
    :cond_a
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "lookup type greater than 2 not decodable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 437
    .end local v3    # "dimensions":I
    .end local v4    # "entries":I
    .end local v5    # "lengthMap":[J
    .end local v6    # "lookupType":I
    .end local v7    # "isOrdered":Z
    :cond_b
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "expected code book to start with [0x56, 0x43, 0x42] at "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 438
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->getPosition()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static readFloors(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;)V
    .locals 15
    .param p0, "bitArray"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 382
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 383
    .local v1, "floorCount":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v1, :cond_8

    .line 384
    const/16 v4, 0x10

    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v5

    .line 385
    .local v5, "floorType":I
    const/4 v6, 0x4

    const/16 v7, 0x8

    packed-switch v5, :pswitch_data_0

    .line 430
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "floor type greater than 1 not decodable: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 398
    :pswitch_0
    const/4 v4, 0x5

    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v4

    .line 399
    .local v4, "partitions":I
    const/4 v8, -0x1

    .line 400
    .local v8, "maximumClass":I
    new-array v9, v4, [I

    .line 401
    .local v9, "partitionClassList":[I
    const/4 v10, 0x0

    .local v10, "j":I
    :goto_1
    if-ge v10, v4, :cond_1

    .line 402
    invoke-virtual {p0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v11

    aput v11, v9, v10

    .line 403
    aget v11, v9, v10

    if-le v11, v8, :cond_0

    .line 404
    aget v8, v9, v10

    .line 401
    :cond_0
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 407
    .end local v10    # "j":I
    :cond_1
    add-int/lit8 v10, v8, 0x1

    new-array v10, v10, [I

    .line 408
    .local v10, "classDimensions":[I
    const/4 v11, 0x0

    .local v11, "j":I
    :goto_2
    array-length v12, v10

    const/4 v13, 0x2

    if-ge v11, v12, :cond_4

    .line 409
    const/4 v12, 0x3

    invoke-virtual {p0, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v12

    add-int/2addr v12, v2

    aput v12, v10, v11

    .line 410
    invoke-virtual {p0, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v12

    .line 411
    .local v12, "classSubclasses":I
    if-lez v12, :cond_2

    .line 412
    invoke-virtual {p0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 414
    :cond_2
    const/4 v13, 0x0

    .local v13, "k":I
    :goto_3
    shl-int v14, v2, v12

    if-ge v13, v14, :cond_3

    .line 415
    invoke-virtual {p0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 414
    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    .line 408
    .end local v12    # "classSubclasses":I
    .end local v13    # "k":I
    :cond_3
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 418
    .end local v11    # "j":I
    :cond_4
    invoke-virtual {p0, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 419
    invoke-virtual {p0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v6

    .line 420
    .local v6, "rangeBits":I
    const/4 v7, 0x0

    .line 421
    .local v7, "count":I
    const/4 v11, 0x0

    .restart local v11    # "j":I
    const/4 v12, 0x0

    .local v12, "k":I
    :goto_4
    if-ge v11, v4, :cond_6

    .line 422
    aget v13, v9, v11

    .line 423
    .local v13, "idx":I
    aget v14, v10, v13

    add-int/2addr v7, v14

    .line 424
    :goto_5
    if-ge v12, v7, :cond_5

    .line 425
    invoke-virtual {p0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 424
    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    .line 421
    .end local v13    # "idx":I
    :cond_5
    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    .line 428
    .end local v11    # "j":I
    .end local v12    # "k":I
    :cond_6
    goto :goto_7

    .line 387
    .end local v4    # "partitions":I
    .end local v6    # "rangeBits":I
    .end local v7    # "count":I
    .end local v8    # "maximumClass":I
    .end local v9    # "partitionClassList":[I
    .end local v10    # "classDimensions":[I
    :pswitch_1
    invoke-virtual {p0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 388
    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 389
    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 390
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 391
    invoke-virtual {p0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 392
    invoke-virtual {p0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v4

    add-int/2addr v4, v2

    .line 393
    .local v4, "floorNumberOfBooks":I
    const/4 v6, 0x0

    .local v6, "j":I
    :goto_6
    if-ge v6, v4, :cond_7

    .line 394
    invoke-virtual {p0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 393
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 396
    .end local v6    # "j":I
    :cond_7
    nop

    .line 383
    .end local v4    # "floorNumberOfBooks":I
    .end local v5    # "floorType":I
    :goto_7
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 433
    .end local v3    # "i":I
    :cond_8
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static readMappings(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;)V
    .locals 10
    .param p0, "channels"    # I
    .param p1, "bitArray"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 310
    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 311
    .local v0, "mappingsCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_6

    .line 312
    const/16 v3, 0x10

    invoke-virtual {p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v3

    .line 313
    .local v3, "mappingType":I
    if-eqz v3, :cond_0

    .line 314
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mapping type other than 0 not supported: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "VorbisUtil"

    invoke-static {v5, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 315
    goto :goto_5

    .line 318
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBit()Z

    move-result v4

    const/4 v5, 0x4

    if-eqz v4, :cond_1

    .line 319
    invoke-virtual {p1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v4

    add-int/2addr v4, v1

    .local v4, "submaps":I
    goto :goto_1

    .line 321
    .end local v4    # "submaps":I
    :cond_1
    const/4 v4, 0x1

    .line 324
    .restart local v4    # "submaps":I
    :goto_1
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBit()Z

    move-result v6

    const/16 v7, 0x8

    if-eqz v6, :cond_2

    .line 325
    invoke-virtual {p1, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v6

    add-int/2addr v6, v1

    .line 326
    .local v6, "couplingSteps":I
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_2
    if-ge v8, v6, :cond_2

    .line 327
    add-int/lit8 v9, p0, -0x1

    invoke-static {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->iLog(I)I

    move-result v9

    invoke-virtual {p1, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 328
    add-int/lit8 v9, p0, -0x1

    invoke-static {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->iLog(I)I

    move-result v9

    invoke-virtual {p1, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 326
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 333
    .end local v6    # "couplingSteps":I
    .end local v8    # "j":I
    :cond_2
    const/4 v6, 0x2

    invoke-virtual {p1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v6

    if-nez v6, :cond_5

    .line 336
    if-le v4, v1, :cond_3

    .line 337
    const/4 v6, 0x0

    .local v6, "j":I
    :goto_3
    if-ge v6, p0, :cond_3

    .line 338
    invoke-virtual {p1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 337
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 341
    .end local v6    # "j":I
    :cond_3
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_4
    if-ge v5, v4, :cond_4

    .line 342
    invoke-virtual {p1, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 343
    invoke-virtual {p1, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 344
    invoke-virtual {p1, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 341
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 311
    .end local v3    # "mappingType":I
    .end local v4    # "submaps":I
    .end local v5    # "j":I
    :cond_4
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 334
    .restart local v3    # "mappingType":I
    .restart local v4    # "submaps":I
    :cond_5
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string/jumbo v5, "to reserved bits must be zero after mapping coupling steps"

    invoke-direct {v1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 347
    .end local v2    # "i":I
    .end local v3    # "mappingType":I
    .end local v4    # "submaps":I
    :cond_6
    return-void
.end method

.method private static readModes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$Mode;
    .locals 8
    .param p0, "bitArray"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;

    .line 296
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 297
    .local v0, "modeCount":I
    new-array v1, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$Mode;

    .line 298
    .local v1, "modes":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$Mode;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_0

    .line 299
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBit()Z

    move-result v3

    .line 300
    .local v3, "blockFlag":Z
    const/16 v4, 0x10

    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v5

    .line 301
    .local v5, "windowType":I
    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v4

    .line 302
    .local v4, "transformType":I
    const/16 v6, 0x8

    invoke-virtual {p0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v6

    .line 303
    .local v6, "mapping":I
    new-instance v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$Mode;

    invoke-direct {v7, v3, v5, v4, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$Mode;-><init>(ZIII)V

    aput-object v7, v1, v2

    .line 298
    .end local v3    # "blockFlag":Z
    .end local v4    # "transformType":I
    .end local v5    # "windowType":I
    .end local v6    # "mapping":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 305
    .end local v2    # "i":I
    :cond_0
    return-object v1
.end method

.method private static readResidues(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;)V
    .locals 12
    .param p0, "bitArray"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 350
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 351
    .local v1, "residueCount":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v1, :cond_6

    .line 352
    const/16 v4, 0x10

    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v4

    .line 353
    .local v4, "residueType":I
    const/4 v5, 0x2

    if-gt v4, v5, :cond_5

    .line 356
    const/16 v5, 0x18

    invoke-virtual {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 357
    invoke-virtual {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 358
    invoke-virtual {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 359
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v5

    add-int/2addr v5, v2

    .line 360
    .local v5, "classifications":I
    const/16 v6, 0x8

    invoke-virtual {p0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 361
    new-array v7, v5, [I

    .line 362
    .local v7, "cascade":[I
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_1
    if-ge v8, v5, :cond_1

    .line 363
    const/4 v9, 0x0

    .line 364
    .local v9, "highBits":I
    const/4 v10, 0x3

    invoke-virtual {p0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v10

    .line 365
    .local v10, "lowBits":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBit()Z

    move-result v11

    if-eqz v11, :cond_0

    .line 366
    const/4 v11, 0x5

    invoke-virtual {p0, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v9

    .line 368
    :cond_0
    mul-int/lit8 v11, v9, 0x8

    add-int/2addr v11, v10

    aput v11, v7, v8

    .line 362
    .end local v9    # "highBits":I
    .end local v10    # "lowBits":I
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 370
    .end local v8    # "j":I
    :cond_1
    const/4 v8, 0x0

    .restart local v8    # "j":I
    :goto_2
    if-ge v8, v5, :cond_4

    .line 371
    const/4 v9, 0x0

    .local v9, "k":I
    :goto_3
    if-ge v9, v6, :cond_3

    .line 372
    aget v10, v7, v8

    shl-int v11, v2, v9

    and-int/2addr v10, v11

    if-eqz v10, :cond_2

    .line 373
    invoke-virtual {p0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 371
    :cond_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 370
    .end local v9    # "k":I
    :cond_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 351
    .end local v4    # "residueType":I
    .end local v5    # "classifications":I
    .end local v7    # "cascade":[I
    .end local v8    # "j":I
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 354
    .restart local v4    # "residueType":I
    :cond_5
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v2, "residueType greater than 2 is not decodable"

    invoke-direct {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 379
    .end local v3    # "i":I
    .end local v4    # "residueType":I
    :cond_6
    return-void
.end method

.method public static readVorbisCommentHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;
    .locals 1
    .param p0, "headerData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 161
    const/4 v0, 0x1

    invoke-static {p0, v0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->readVorbisCommentHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ZZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;

    move-result-object v0

    return-object v0
.end method

.method public static readVorbisCommentHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ZZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;
    .locals 9
    .param p0, "headerData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "hasMetadataHeader"    # Z
    .param p2, "hasFramingBit"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 183
    if-eqz p1, :cond_0

    .line 184
    const/4 v0, 0x3

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->verifyVorbisHeaderCapturePattern(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Z)Z

    .line 186
    :cond_0
    const/4 v0, 0x7

    .line 188
    .local v0, "length":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLittleEndianUnsignedInt()J

    move-result-wide v1

    long-to-int v1, v1

    .line 189
    .local v1, "len":I
    add-int/lit8 v0, v0, 0x4

    .line 190
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readString(I)Ljava/lang/String;

    move-result-object v2

    .line 191
    .local v2, "vendor":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v0, v3

    .line 193
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLittleEndianUnsignedInt()J

    move-result-wide v3

    .line 194
    .local v3, "commentListLen":J
    long-to-int v5, v3

    new-array v5, v5, [Ljava/lang/String;

    .line 195
    .local v5, "comments":[Ljava/lang/String;
    add-int/lit8 v0, v0, 0x4

    .line 196
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    int-to-long v7, v6

    cmp-long v7, v7, v3

    if-gez v7, :cond_1

    .line 197
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLittleEndianUnsignedInt()J

    move-result-wide v7

    long-to-int v1, v7

    .line 198
    add-int/lit8 v0, v0, 0x4

    .line 199
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v6

    .line 200
    aget-object v7, v5, v6

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v0, v7

    .line 196
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 202
    .end local v6    # "i":I
    :cond_1
    if-eqz p2, :cond_3

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v6

    and-int/lit8 v6, v6, 0x1

    if-eqz v6, :cond_2

    goto :goto_1

    .line 203
    :cond_2
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v7, "framing bit expected to be set"

    invoke-direct {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 205
    :cond_3
    :goto_1
    add-int/lit8 v0, v0, 0x1

    .line 206
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;

    invoke-direct {v6, v2, v5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;-><init>(Ljava/lang/String;[Ljava/lang/String;I)V

    return-object v6
.end method

.method public static readVorbisIdentificationHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;
    .locals 17
    .param p0, "headerData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 129
    move-object/from16 v0, p0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->verifyVorbisHeaderCapturePattern(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Z)Z

    .line 131
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLittleEndianUnsignedInt()J

    move-result-wide v4

    .line 132
    .local v4, "version":J
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v6

    .line 133
    .local v6, "channels":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLittleEndianUnsignedInt()J

    move-result-wide v7

    .line 134
    .local v7, "sampleRate":J
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLittleEndianInt()I

    move-result v9

    .line 135
    .local v9, "bitrateMax":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLittleEndianInt()I

    move-result v10

    .line 136
    .local v10, "bitrateNominal":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLittleEndianInt()I

    move-result v11

    .line 138
    .local v11, "bitrateMin":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v3

    .line 139
    .local v3, "blockSize":I
    and-int/lit8 v12, v3, 0xf

    int-to-double v12, v12

    const-wide/high16 v14, 0x4000000000000000L    # 2.0

    invoke-static {v14, v15, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v12

    double-to-int v12, v12

    .line 140
    .local v12, "blockSize0":I
    and-int/lit16 v13, v3, 0xf0

    shr-int/lit8 v13, v13, 0x4

    move/from16 v16, v1

    int-to-double v1, v13

    invoke-static {v14, v15, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-int v13, v1

    .line 142
    .local v13, "blockSize1":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    and-int/lit8 v1, v1, 0x1

    if-lez v1, :cond_0

    move/from16 v14, v16

    goto :goto_0

    :cond_0
    const/4 v14, 0x0

    .line 144
    .local v14, "framingFlag":Z
    :goto_0
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v2

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v15

    .line 146
    .local v15, "data":[B
    move v1, v3

    .end local v3    # "blockSize":I
    .local v1, "blockSize":I
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;

    invoke-direct/range {v3 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;-><init>(JIJIIIIIZ[B)V

    return-object v3
.end method

.method public static readVorbisModes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$Mode;
    .locals 6
    .param p0, "headerData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "channels"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 267
    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->verifyVorbisHeaderCapturePattern(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Z)Z

    .line 269
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 271
    .local v0, "numberOfBooks":I
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;-><init>([B)V

    .line 272
    .local v1, "bitArray":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v2

    mul-int/lit8 v2, v2, 0x8

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->skipBits(I)V

    .line 274
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_0

    .line 275
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->readBook(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CodeBook;

    .line 274
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 278
    .end local v2    # "i":I
    :cond_0
    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    .line 279
    .local v2, "timeCount":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    if-ge v3, v2, :cond_2

    .line 280
    const/16 v4, 0x10

    invoke-virtual {v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBits(I)I

    move-result v4

    if-nez v4, :cond_1

    .line 279
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 281
    :cond_1
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v5, "placeholder of time domain transforms not zeroed out"

    invoke-direct {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 284
    .end local v3    # "i":I
    :cond_2
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->readFloors(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;)V

    .line 285
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->readResidues(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;)V

    .line 286
    invoke-static {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->readMappings(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;)V

    .line 288
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->readModes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$Mode;

    move-result-object v3

    .line 289
    .local v3, "modes":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$Mode;
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisBitArray;->readBit()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 292
    return-object v3

    .line 290
    :cond_3
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v5, "framing bit after modes not set as expected"

    invoke-direct {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v4
.end method

.method public static verifyVorbisHeaderCapturePattern(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Z)Z
    .locals 3
    .param p0, "headerType"    # I
    .param p1, "header"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "quiet"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
        }
    .end annotation

    .line 221
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v0

    const/4 v1, 0x7

    const/4 v2, 0x0

    if-ge v0, v1, :cond_1

    .line 222
    if-eqz p2, :cond_0

    .line 223
    return v2

    .line 225
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "too short header: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 229
    :cond_1
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    if-eq v0, p0, :cond_3

    .line 230
    if-eqz p2, :cond_2

    .line 231
    return v2

    .line 233
    :cond_2
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "expected header type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 237
    :cond_3
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    const/16 v1, 0x76

    if-ne v0, v1, :cond_5

    .line 238
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    const/16 v1, 0x6f

    if-ne v0, v1, :cond_5

    .line 239
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    const/16 v1, 0x72

    if-ne v0, v1, :cond_5

    .line 240
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    const/16 v1, 0x62

    if-ne v0, v1, :cond_5

    .line 241
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    const/16 v1, 0x69

    if-ne v0, v1, :cond_5

    .line 242
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    const/16 v1, 0x73

    if-eq v0, v1, :cond_4

    goto :goto_0

    .line 249
    :cond_4
    const/4 v0, 0x1

    return v0

    .line 243
    :cond_5
    :goto_0
    if-eqz p2, :cond_6

    .line 244
    return v2

    .line 246
    :cond_6
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v1, "expected characters \'vorbis\'"

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
