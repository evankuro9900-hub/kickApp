.class Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;
.super Ljava/lang/Object;
.source "SampleDataQueue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;
    }
.end annotation


# static fields
.field private static final INITIAL_SCRATCH_SIZE:I = 0x20


# instance fields
.field private final allocationLength:I

.field private final allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

.field private firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

.field private readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

.field private final scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private totalBytesWritten:J

.field private writeAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;)V
    .locals 4
    .param p1, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

    .line 52
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;->getIndividualAllocationLength()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->allocationLength:I

    .line 53
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 54
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    const-wide/16 v1, 0x0

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->allocationLength:I

    invoke-direct {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;-><init>(JI)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 55
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 56
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->writeAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 57
    return-void
.end method

.method private advanceReadTo(J)V
    .locals 2
    .param p1, "absolutePosition"    # J

    .line 351
    nop

    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->endPosition:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    .line 352
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    goto :goto_0

    .line 354
    :cond_0
    return-void
.end method

.method private clearAllocationNodes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;)V
    .locals 5
    .param p1, "fromNode"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 362
    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->wasInitialized:Z

    if-nez v0, :cond_0

    .line 363
    return-void

    .line 369
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->writeAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-boolean v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->wasInitialized:Z

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->writeAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-wide v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->startPosition:J

    iget-wide v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->startPosition:J

    sub-long/2addr v1, v3

    long-to-int v1, v1

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->allocationLength:I

    div-int/2addr v1, v2

    add-int/2addr v0, v1

    .line 372
    .local v0, "allocationCount":I
    new-array v1, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;

    .line 373
    .local v1, "allocationsToRelease":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;
    move-object v2, p1

    .line 374
    .local v2, "currentNode":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, v1

    if-ge v3, v4, :cond_1

    .line 375
    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->allocation:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;

    aput-object v4, v1, v3

    .line 376
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->clear()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    move-result-object v2

    .line 374
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 378
    .end local v3    # "i":I
    :cond_1
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

    invoke-interface {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;->release([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;)V

    .line 379
    return-void
.end method

.method private postAppend(I)V
    .locals 4
    .param p1, "length"    # I

    .line 404
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->totalBytesWritten:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->totalBytesWritten:J

    .line 405
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->totalBytesWritten:J

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->writeAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-wide v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->endPosition:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 406
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->writeAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->writeAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 408
    :cond_0
    return-void
.end method

.method private preAppend(I)I
    .locals 6
    .param p1, "length"    # I

    .line 390
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->writeAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-boolean v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->wasInitialized:Z

    if-nez v0, :cond_0

    .line 391
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->writeAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

    .line 392
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;->allocate()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;

    move-result-object v1

    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->writeAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-wide v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->endPosition:J

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->allocationLength:I

    invoke-direct {v2, v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;-><init>(JI)V

    .line 391
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->initialize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;)V

    .line 395
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->writeAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->endPosition:J

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->totalBytesWritten:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method private readData(JLjava/nio/ByteBuffer;I)V
    .locals 5
    .param p1, "absolutePosition"    # J
    .param p3, "target"    # Ljava/nio/ByteBuffer;
    .param p4, "length"    # I

    .line 304
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->advanceReadTo(J)V

    .line 305
    move v0, p4

    .line 306
    .local v0, "remaining":I
    :goto_0
    if-lez v0, :cond_1

    .line 307
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-wide v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->endPosition:J

    sub-long/2addr v1, p1

    long-to-int v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 308
    .local v1, "toCopy":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->allocation:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;

    .line 309
    .local v2, "allocation":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;
    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;->data:[B

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    invoke-virtual {v4, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->translateOffset(J)I

    move-result v4

    invoke-virtual {p3, v3, v4, v1}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 310
    sub-int/2addr v0, v1

    .line 311
    int-to-long v3, v1

    add-long/2addr p1, v3

    .line 312
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-wide v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->endPosition:J

    cmp-long v3, p1, v3

    if-nez v3, :cond_0

    .line 313
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 315
    .end local v1    # "toCopy":I
    .end local v2    # "allocation":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;
    :cond_0
    goto :goto_0

    .line 316
    :cond_1
    return-void
.end method

.method private readData(J[BI)V
    .locals 6
    .param p1, "absolutePosition"    # J
    .param p3, "target"    # [B
    .param p4, "length"    # I

    .line 326
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->advanceReadTo(J)V

    .line 327
    move v0, p4

    .line 328
    .local v0, "remaining":I
    :goto_0
    if-lez v0, :cond_1

    .line 329
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-wide v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->endPosition:J

    sub-long/2addr v1, p1

    long-to-int v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 330
    .local v1, "toCopy":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->allocation:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;

    .line 331
    .local v2, "allocation":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;
    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;->data:[B

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 333
    invoke-virtual {v4, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->translateOffset(J)I

    move-result v4

    sub-int v5, p4, v0

    .line 331
    invoke-static {v3, v4, p3, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 337
    sub-int/2addr v0, v1

    .line 338
    int-to-long v3, v1

    add-long/2addr p1, v3

    .line 339
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-wide v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->endPosition:J

    cmp-long v3, p1, v3

    if-nez v3, :cond_0

    .line 340
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 342
    .end local v1    # "toCopy":I
    .end local v2    # "allocation":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;
    :cond_0
    goto :goto_0

    .line 343
    :cond_1
    return-void
.end method

.method private readEncryptionData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;)V
    .locals 18
    .param p1, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .param p2, "extrasHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;

    .line 222
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-wide v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->offset:J

    .line 225
    .local v2, "offset":J
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 226
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-direct {v0, v2, v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readData(J[BI)V

    .line 227
    const-wide/16 v6, 0x1

    add-long/2addr v2, v6

    .line 228
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v6, 0x0

    aget-byte v4, v4, v6

    .line 229
    .local v4, "signalByte":B
    and-int/lit16 v7, v4, 0x80

    if-eqz v7, :cond_0

    goto :goto_0

    :cond_0
    move v5, v6

    .line 230
    .local v5, "subsampleEncryption":Z
    :goto_0
    and-int/lit8 v7, v4, 0x7f

    .line 233
    .local v7, "ivSize":I
    move-object/from16 v8, p1

    iget-object v9, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->cryptoInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/CryptoInfo;

    .line 234
    .local v9, "cryptoInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/CryptoInfo;
    iget-object v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/CryptoInfo;->iv:[B

    if-nez v10, :cond_1

    .line 235
    const/16 v10, 0x10

    new-array v10, v10, [B

    iput-object v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/CryptoInfo;->iv:[B

    goto :goto_1

    .line 238
    :cond_1
    iget-object v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/CryptoInfo;->iv:[B

    invoke-static {v10, v6}, Ljava/util/Arrays;->fill([BB)V

    .line 240
    :goto_1
    iget-object v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/CryptoInfo;->iv:[B

    invoke-direct {v0, v2, v3, v10, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readData(J[BI)V

    .line 241
    int-to-long v10, v7

    add-long/2addr v2, v10

    .line 245
    if-eqz v5, :cond_2

    .line 246
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v11, 0x2

    invoke-virtual {v10, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 247
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v10, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-direct {v0, v2, v3, v10, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readData(J[BI)V

    .line 248
    const-wide/16 v10, 0x2

    add-long/2addr v2, v10

    .line 249
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v10

    .local v10, "subsampleCount":I
    goto :goto_2

    .line 251
    .end local v10    # "subsampleCount":I
    :cond_2
    const/4 v10, 0x1

    .line 255
    .restart local v10    # "subsampleCount":I
    :goto_2
    iget-object v11, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/CryptoInfo;->numBytesOfClearData:[I

    .line 256
    .local v11, "clearDataSizes":[I
    if-eqz v11, :cond_3

    array-length v12, v11

    if-ge v12, v10, :cond_4

    .line 257
    :cond_3
    new-array v11, v10, [I

    .line 259
    :cond_4
    iget-object v12, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/CryptoInfo;->numBytesOfEncryptedData:[I

    .line 260
    .local v12, "encryptedDataSizes":[I
    if-eqz v12, :cond_5

    array-length v13, v12

    if-ge v13, v10, :cond_6

    .line 261
    :cond_5
    new-array v12, v10, [I

    .line 263
    :cond_6
    if-eqz v5, :cond_8

    .line 264
    mul-int/lit8 v13, v10, 0x6

    .line 265
    .local v13, "subsampleDataLength":I
    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v14, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 266
    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v14, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-direct {v0, v2, v3, v14, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readData(J[BI)V

    .line 267
    int-to-long v14, v13

    add-long/2addr v2, v14

    .line 268
    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v14, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 269
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_3
    if-ge v6, v10, :cond_7

    .line 270
    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v14

    aput v14, v11, v6

    .line 271
    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v14

    aput v14, v12, v6

    .line 269
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 273
    .end local v6    # "i":I
    .end local v13    # "subsampleDataLength":I
    :cond_7
    goto :goto_4

    .line 274
    :cond_8
    aput v6, v11, v6

    .line 275
    iget v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->size:I

    iget-wide v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->offset:J

    sub-long v14, v2, v14

    long-to-int v14, v14

    sub-int/2addr v13, v14

    aput v13, v12, v6

    .line 279
    :goto_4
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->cryptoData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    .line 280
    .local v6, "cryptoData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;
    iget-object v13, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;->encryptionKey:[B

    iget-object v14, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/CryptoInfo;->iv:[B

    iget v15, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;->cryptoMode:I

    iget v0, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;->encryptedBlocks:I

    move/from16 v16, v0

    iget v0, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;->clearBlocks:I

    move/from16 v17, v0

    invoke-virtual/range {v9 .. v17}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/CryptoInfo;->set(I[I[I[B[BIII)V

    .line 291
    iget-wide v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->offset:J

    sub-long v13, v2, v13

    long-to-int v0, v13

    .line 292
    .local v0, "bytesRead":I
    iget-wide v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->offset:J

    move-wide v15, v2

    .end local v2    # "offset":J
    .local v15, "offset":J
    int-to-long v2, v0

    add-long/2addr v13, v2

    iput-wide v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->offset:J

    .line 293
    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->size:I

    sub-int/2addr v2, v0

    iput v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->size:I

    .line 294
    return-void
.end method


# virtual methods
.method public discardDownstreamTo(J)V
    .locals 4
    .param p1, "absolutePosition"    # J

    .line 157
    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    .line 158
    return-void

    .line 160
    :cond_0
    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->endPosition:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_1

    .line 163
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->allocation:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;->release(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;)V

    .line 164
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->clear()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    goto :goto_0

    .line 166
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->startPosition:J

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-wide v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->startPosition:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_2

    .line 169
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 171
    :cond_2
    return-void
.end method

.method public discardUpstreamSampleBytes(J)V
    .locals 6
    .param p1, "totalBytesWritten"    # J

    .line 78
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->totalBytesWritten:J

    .line 79
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->totalBytesWritten:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_3

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->totalBytesWritten:J

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-wide v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->startPosition:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    goto :goto_2

    .line 87
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 88
    .local v0, "lastNodeToKeep":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;
    :goto_0
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->totalBytesWritten:J

    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->endPosition:J

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    .line 89
    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    goto :goto_0

    .line 92
    :cond_1
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 93
    .local v1, "firstNodeToDiscard":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->clearAllocationNodes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;)V

    .line 95
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->endPosition:J

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->allocationLength:I

    invoke-direct {v2, v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;-><init>(JI)V

    iput-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 97
    nop

    .line 98
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->totalBytesWritten:J

    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->endPosition:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_2

    .line 99
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    goto :goto_1

    .line 100
    :cond_2
    move-object v2, v0

    :goto_1
    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->writeAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 101
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    if-ne v2, v1, :cond_4

    .line 102
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    goto :goto_3

    .line 81
    .end local v0    # "lastNodeToKeep":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;
    .end local v1    # "firstNodeToDiscard":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;
    :cond_3
    :goto_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->clearAllocationNodes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;)V

    .line 82
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->totalBytesWritten:J

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->allocationLength:I

    invoke-direct {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;-><init>(JI)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 83
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 84
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->writeAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 105
    :cond_4
    :goto_3
    return-void
.end method

.method public getTotalBytesWritten()J
    .locals 2

    .line 176
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->totalBytesWritten:J

    return-wide v0
.end method

.method public readToBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;)V
    .locals 6
    .param p1, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .param p2, "extrasHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;

    .line 122
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isEncrypted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 123
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readEncryptionData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;)V

    .line 126
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->hasSupplementalData()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 128
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset(I)V

    .line 129
    iget-wide v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->offset:J

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    invoke-direct {p0, v2, v3, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readData(J[BI)V

    .line 130
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->scratch:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v0

    .line 131
    .local v0, "sampleSize":I
    iget-wide v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->offset:J

    const-wide/16 v4, 0x4

    add-long/2addr v2, v4

    iput-wide v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->offset:J

    .line 132
    iget v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->size:I

    sub-int/2addr v2, v1

    iput v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->size:I

    .line 135
    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->ensureSpaceForWrite(I)V

    .line 136
    iget-wide v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->offset:J

    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-direct {p0, v1, v2, v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readData(JLjava/nio/ByteBuffer;I)V

    .line 137
    iget-wide v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->offset:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->offset:J

    .line 138
    iget v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->size:I

    sub-int/2addr v1, v0

    iput v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->size:I

    .line 141
    iget v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->size:I

    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->resetSupplementalData(I)V

    .line 142
    iget-wide v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->offset:J

    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->supplementalData:Ljava/nio/ByteBuffer;

    iget v4, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->size:I

    invoke-direct {p0, v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readData(JLjava/nio/ByteBuffer;I)V

    .line 143
    .end local v0    # "sampleSize":I
    goto :goto_0

    .line 145
    :cond_1
    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->size:I

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->ensureSpaceForWrite(I)V

    .line 146
    iget-wide v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->offset:J

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    iget v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue$SampleExtrasHolder;->size:I

    invoke-direct {p0, v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readData(JLjava/nio/ByteBuffer;I)V

    .line 148
    :goto_0
    return-void
.end method

.method public reset()V
    .locals 4

    .line 63
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->clearAllocationNodes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;)V

    .line 64
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->allocationLength:I

    const-wide/16 v2, 0x0

    invoke-direct {v0, v2, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;-><init>(JI)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 65
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 66
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->writeAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 67
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->totalBytesWritten:J

    .line 68
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;->trim()V

    .line 69
    return-void
.end method

.method public rewind()V
    .locals 1

    .line 111
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->firstAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->readAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 112
    return-void
.end method

.method public sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;IZ)I
    .locals 4
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "length"    # I
    .param p3, "allowEndOfInput"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 181
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->preAppend(I)I

    move-result p2

    .line 182
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->writeAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->allocation:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;->data:[B

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->writeAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->totalBytesWritten:J

    .line 185
    invoke-virtual {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->translateOffset(J)I

    move-result v1

    .line 183
    invoke-interface {p1, v0, v1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->read([BII)I

    move-result v0

    .line 187
    .local v0, "bytesAppended":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 188
    if-eqz p3, :cond_0

    .line 189
    return v1

    .line 191
    :cond_0
    new-instance v1, Ljava/io/EOFException;

    invoke-direct {v1}, Ljava/io/EOFException;-><init>()V

    throw v1

    .line 193
    :cond_1
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->postAppend(I)V

    .line 194
    return v0
.end method

.method public sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V
    .locals 5
    .param p1, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "length"    # I

    .line 198
    nop

    :goto_0
    if-lez p2, :cond_0

    .line 199
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->preAppend(I)I

    move-result v0

    .line 200
    .local v0, "bytesAppended":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->writeAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->allocation:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;->data:[B

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->writeAllocationNode:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->totalBytesWritten:J

    .line 202
    invoke-virtual {v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->translateOffset(J)I

    move-result v2

    .line 200
    invoke-virtual {p1, v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 204
    sub-int/2addr p2, v0

    .line 205
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;->postAppend(I)V

    .line 206
    .end local v0    # "bytesAppended":I
    goto :goto_0

    .line 207
    :cond_0
    return-void
.end method
