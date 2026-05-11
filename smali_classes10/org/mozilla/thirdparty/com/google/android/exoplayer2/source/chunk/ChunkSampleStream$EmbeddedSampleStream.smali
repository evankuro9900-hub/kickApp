.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;
.super Ljava/lang/Object;
.source "ChunkSampleStream.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "EmbeddedSampleStream"
.end annotation


# instance fields
.field private final index:I

.field private notifiedDownstreamFormat:Z

.field public final parent:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final sampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

.field final synthetic this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;I)V
    .locals 0
    .param p1, "this$0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;
    .param p3, "sampleQueue"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;
    .param p4, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<",
            "TT;>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;",
            "I)V"
        }
    .end annotation

    .line 727
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>.EmbeddedSampleStream;"
    .local p2, "parent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>;"
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 728
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->parent:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    .line 729
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->sampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    .line 730
    iput p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->index:I

    .line 731
    return-void
.end method

.method private maybeNotifyDownstreamFormat()V
    .locals 8

    .line 779
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>.EmbeddedSampleStream;"
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->notifiedDownstreamFormat:Z

    if-nez v0, :cond_0

    .line 780
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    move-result-object v1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    .line 781
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;)[I

    move-result-object v0

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->index:I

    aget v2, v0, v2

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    .line 782
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->index:I

    aget-object v3, v0, v3

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    .line 785
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;)J

    move-result-wide v6

    .line 780
    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->downstreamFormatChanged(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;J)V

    .line 786
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->notifiedDownstreamFormat:Z

    .line 788
    :cond_0
    return-void
.end method


# virtual methods
.method public isReady()Z
    .locals 2

    .line 735
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>.EmbeddedSampleStream;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->isPendingReset()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->sampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    iget-boolean v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loadingFinished:Z

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->isReady(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public maybeThrowError()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 756
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>.EmbeddedSampleStream;"
    return-void
.end method

.method public readData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I
    .locals 8
    .param p1, "formatHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .param p2, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .param p3, "formatRequired"    # Z

    .line 761
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>.EmbeddedSampleStream;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->isPendingReset()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 762
    const/4 v0, -0x3

    return v0

    .line 764
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->maybeNotifyDownstreamFormat()V

    .line 765
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->sampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    iget-boolean v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loadingFinished:Z

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    iget-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->decodeOnlyUntilPositionUs:J

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    .end local p1    # "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .end local p2    # "buffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .end local p3    # "formatRequired":Z
    .local v2, "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .local v3, "buffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .local v4, "formatRequired":Z
    invoke-virtual/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->read(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;ZZJ)I

    move-result p1

    return p1
.end method

.method public release()V
    .locals 3

    .line 774
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>.EmbeddedSampleStream;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;)[Z

    move-result-object v0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->index:I

    aget-boolean v0, v0, v1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 775
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;)[Z

    move-result-object v0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->index:I

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    .line 776
    return-void
.end method

.method public skipData(J)I
    .locals 2
    .param p1, "positionUs"    # J

    .line 740
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream<TT;>.EmbeddedSampleStream;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->isPendingReset()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 741
    const/4 v0, 0x0

    return v0

    .line 743
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->maybeNotifyDownstreamFormat()V

    .line 745
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;

    iget-boolean v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream;->loadingFinished:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->sampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->getLargestQueuedTimestampUs()J

    move-result-wide v0

    cmp-long v0, p1, v0

    if-lez v0, :cond_1

    .line 746
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->sampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->advanceToEnd()I

    move-result v0

    .local v0, "skipCount":I
    goto :goto_0

    .line 748
    .end local v0    # "skipCount":I
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkSampleStream$EmbeddedSampleStream;->sampleQueue:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleQueue;->advanceTo(J)I

    move-result v0

    .line 750
    .restart local v0    # "skipCount":I
    :goto_0
    return v0
.end method
