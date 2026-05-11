.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;
.source "MergingMediaSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource$IllegalMergeException;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# static fields
.field private static final PERIOD_COUNT_UNSET:I = -0x1


# instance fields
.field private final compositeSequenceableLoaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;

.field private final mediaSources:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

.field private mergeError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource$IllegalMergeException;

.field private final pendingTimelineSources:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;",
            ">;"
        }
    .end annotation
.end field

.field private periodCount:I

.field private final timelines:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;


# direct methods
.method public varargs constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V
    .locals 2
    .param p1, "compositeSequenceableLoaderFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;
    .param p2, "mediaSources"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 91
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;-><init>()V

    .line 92
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->mediaSources:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 93
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->compositeSequenceableLoaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;

    .line 94
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->pendingTimelineSources:Ljava/util/ArrayList;

    .line 95
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->periodCount:I

    .line 96
    array-length v0, p2

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->timelines:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 97
    return-void
.end method

.method public varargs constructor <init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V
    .locals 1
    .param p1, "mediaSources"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 81
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/DefaultCompositeSequenceableLoaderFactory;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/DefaultCompositeSequenceableLoaderFactory;-><init>()V

    invoke-direct {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V

    .line 82
    return-void
.end method

.method private checkTimelineMerges(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource$IllegalMergeException;
    .locals 2
    .param p1, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 176
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->periodCount:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 177
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodCount()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->periodCount:I

    goto :goto_0

    .line 178
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodCount()I

    move-result v0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->periodCount:I

    if-eq v0, v1, :cond_1

    .line 179
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource$IllegalMergeException;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource$IllegalMergeException;-><init>(I)V

    return-object v0

    .line 181
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    .locals 5
    .param p1, "id"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p2, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .param p3, "startPositionUs"    # J

    .line 123
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->mediaSources:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    array-length v0, v0

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 124
    .local v0, "periods":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->timelines:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v1

    .line 125
    .local v1, "periodIndex":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_0

    .line 126
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->timelines:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    aget-object v3, v3, v2

    .line 127
    invoke-virtual {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getUidOfPeriod(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->copyWithPeriodUid(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object v3

    .line 128
    .local v3, "childMediaPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->mediaSources:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    aget-object v4, v4, v2

    invoke-interface {v4, v3, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    move-result-object v4

    aput-object v4, v0, v2

    .line 125
    .end local v3    # "childMediaPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 130
    .end local v2    # "i":I
    :cond_0
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->compositeSequenceableLoaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;

    invoke-direct {v2, v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    return-object v2
.end method

.method protected getMediaPeriodIdForChildMediaPeriodId(Ljava/lang/Integer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .locals 1
    .param p1, "id"    # Ljava/lang/Integer;
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 171
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_0

    move-object v0, p2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method protected bridge synthetic getMediaPeriodIdForChildMediaPeriodId(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .locals 0

    .line 36
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->getMediaPeriodIdForChildMediaPeriodId(Ljava/lang/Integer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object p1

    return-object p1
.end method

.method public getTag()Ljava/lang/Object;
    .locals 2

    .line 102
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->mediaSources:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    array-length v0, v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->mediaSources:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->getTag()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public maybeThrowSourceInfoRefreshError()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->mergeError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource$IllegalMergeException;

    if-nez v0, :cond_0

    .line 118
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->maybeThrowSourceInfoRefreshError()V

    .line 119
    return-void

    .line 116
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->mergeError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource$IllegalMergeException;

    throw v0
.end method

.method protected onChildSourceInfoRefreshed(Ljava/lang/Integer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 2
    .param p1, "id"    # Ljava/lang/Integer;
    .param p2, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p3, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 154
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->mergeError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource$IllegalMergeException;

    if-nez v0, :cond_0

    .line 155
    invoke-direct {p0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->checkTimelineMerges(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource$IllegalMergeException;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->mergeError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource$IllegalMergeException;

    .line 157
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->mergeError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource$IllegalMergeException;

    if-eqz v0, :cond_1

    .line 158
    return-void

    .line 160
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->pendingTimelineSources:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 161
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->timelines:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    aput-object p3, v0, v1

    .line 162
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->pendingTimelineSources:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 163
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->timelines:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->refreshSourceInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    .line 165
    :cond_2
    return-void
.end method

.method protected bridge synthetic onChildSourceInfoRefreshed(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 0

    .line 36
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->onChildSourceInfoRefreshed(Ljava/lang/Integer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    return-void
.end method

.method protected prepareSourceInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V
    .locals 3
    .param p1, "mediaTransferListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    .line 107
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->prepareSourceInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 108
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->mediaSources:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 109
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->mediaSources:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    aget-object v2, v2, v0

    invoke-virtual {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->prepareChildSource(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V

    .line 108
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 111
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public releasePeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 4
    .param p1, "mediaPeriod"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 135
    move-object v0, p1

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;

    .line 136
    .local v0, "mergingPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->mediaSources:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    array-length v2, v2

    if-ge v1, v2, :cond_0

    .line 137
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->mediaSources:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    aget-object v2, v2, v1

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    aget-object v3, v3, v1

    invoke-interface {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->releasePeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    .line 136
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 139
    .end local v1    # "i":I
    :cond_0
    return-void
.end method

.method protected releaseSourceInternal()V
    .locals 2

    .line 143
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->releaseSourceInternal()V

    .line 144
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->timelines:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 145
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->periodCount:I

    .line 146
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->mergeError:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource$IllegalMergeException;

    .line 147
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->pendingTimelineSources:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 148
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->pendingTimelineSources:Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaSource;->mediaSources:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    invoke-static {v0, v1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 149
    return-void
.end method
