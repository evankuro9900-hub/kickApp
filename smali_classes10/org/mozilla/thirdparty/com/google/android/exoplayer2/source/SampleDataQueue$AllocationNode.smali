.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;
.super Ljava/lang/Object;
.source "SampleDataQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AllocationNode"
.end annotation


# instance fields
.field public allocation:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;

.field public final endPosition:J

.field public next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

.field public final startPosition:J

.field public wasInitialized:Z


# direct methods
.method public constructor <init>(JI)V
    .locals 2
    .param p1, "startPosition"    # J
    .param p3, "allocationLength"    # I

    .line 432
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 433
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->startPosition:J

    .line 434
    int-to-long v0, p3

    add-long/2addr v0, p1

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->endPosition:J

    .line 435
    return-void
.end method


# virtual methods
.method public clear()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;
    .locals 2

    .line 466
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->allocation:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;

    .line 467
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 468
    .local v1, "temp":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 469
    return-object v1
.end method

.method public initialize(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;)V
    .locals 1
    .param p1, "allocation"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;
    .param p2, "next"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 444
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->allocation:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;

    .line 445
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;

    .line 446
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->wasInitialized:Z

    .line 447
    return-void
.end method

.method public translateOffset(J)I
    .locals 2
    .param p1, "absolutePosition"    # J

    .line 457
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->startPosition:J

    sub-long v0, p1, v0

    long-to-int v0, v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleDataQueue$AllocationNode;->allocation:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocation;->offset:I

    add-int/2addr v0, v1

    return v0
.end method
