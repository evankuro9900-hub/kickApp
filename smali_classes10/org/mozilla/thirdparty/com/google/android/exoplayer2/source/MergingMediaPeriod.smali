.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;
.super Ljava/lang/Object;
.source "MergingMediaPeriod.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;


# instance fields
.field private callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

.field private final childrenPendingPreparation:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;",
            ">;"
        }
    .end annotation
.end field

.field private compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

.field private final compositeSequenceableLoaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;

.field private enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

.field public final periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

.field private final streamPeriodIndices:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;


# direct methods
.method public varargs constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 2
    .param p1, "compositeSequenceableLoaderFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;
    .param p2, "periods"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->compositeSequenceableLoaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;

    .line 48
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->childrenPendingPreparation:Ljava/util/ArrayList;

    .line 50
    const/4 v0, 0x0

    new-array v1, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    .line 51
    invoke-interface {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;->createCompositeSequenceableLoader([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    .line 52
    new-instance v1, Ljava/util/IdentityHashMap;

    invoke-direct {v1}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->streamPeriodIndices:Ljava/util/IdentityHashMap;

    .line 53
    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 54
    return-void
.end method


# virtual methods
.method public continueLoading(J)Z
    .locals 3
    .param p1, "positionUs"    # J

    .line 160
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->childrenPendingPreparation:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 162
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->childrenPendingPreparation:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 163
    .local v0, "childrenPendingPreparationSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 164
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->childrenPendingPreparation:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v2, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->continueLoading(J)Z

    .line 163
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 166
    .end local v1    # "i":I
    :cond_0
    const/4 v1, 0x0

    return v1

    .line 168
    .end local v0    # "childrenPendingPreparationSize":I
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;->continueLoading(J)Z

    move-result v0

    return v0
.end method

.method public discardBuffer(JZ)V
    .locals 4
    .param p1, "positionUs"    # J
    .param p3, "toKeyframe"    # Z

    .line 148
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 149
    .local v3, "period":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    invoke-interface {v3, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->discardBuffer(JZ)V

    .line 148
    .end local v3    # "period":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 151
    :cond_0
    return-void
.end method

.method public getAdjustedSeekPositionUs(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)J
    .locals 3
    .param p1, "positionUs"    # J
    .param p3, "seekParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 222
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v0, v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    aget-object v0, v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    aget-object v0, v0, v1

    .line 223
    .local v0, "queryPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    :goto_0
    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getAdjustedSeekPositionUs(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)J

    move-result-wide v1

    return-wide v1
.end method

.method public getBufferedPositionUs()J
    .locals 2

    .line 205
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;->getBufferedPositionUs()J

    move-result-wide v0

    return-wide v0
.end method

.method public getNextLoadPositionUs()J
    .locals 2

    .line 179
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;->getNextLoadPositionUs()J

    move-result-wide v0

    return-wide v0
.end method

.method public getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .locals 1

    .line 74
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    return-object v0
.end method

.method public isLoading()Z
    .locals 1

    .line 174
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;->isLoading()Z

    move-result v0

    return v0
.end method

.method public maybeThrowPrepareError()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 68
    .local v3, "period":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->maybeThrowPrepareError()V

    .line 67
    .end local v3    # "period":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 70
    :cond_0
    return-void
.end method

.method public onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 1
    .param p1, "ignored"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 253
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-interface {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    .line 254
    return-void
.end method

.method public bridge synthetic onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V
    .locals 0

    .line 32
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    return-void
.end method

.method public onPrepared(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 12
    .param p1, "preparedPeriod"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 230
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->childrenPendingPreparation:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 231
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->childrenPendingPreparation:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 232
    return-void

    .line 234
    :cond_0
    const/4 v0, 0x0

    .line 235
    .local v0, "totalTrackGroupCount":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    .line 236
    .local v5, "period":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    invoke-interface {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v6

    iget v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    add-int/2addr v0, v6

    .line 235
    .end local v5    # "period":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 238
    :cond_1
    new-array v1, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    .line 239
    .local v1, "trackGroupArray":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    const/4 v2, 0x0

    .line 240
    .local v2, "trackGroupIndex":I
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v5, v4

    :goto_1
    if-ge v3, v5, :cond_3

    aget-object v6, v4, v3

    .line 241
    .local v6, "period":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    invoke-interface {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v7

    .line 242
    .local v7, "periodTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    iget v8, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    .line 243
    .local v8, "periodTrackGroupCount":I
    const/4 v9, 0x0

    .local v9, "j":I
    :goto_2
    if-ge v9, v8, :cond_2

    .line 244
    add-int/lit8 v10, v2, 0x1

    .end local v2    # "trackGroupIndex":I
    .local v10, "trackGroupIndex":I
    invoke-virtual {v7, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v11

    aput-object v11, v1, v2

    .line 243
    add-int/lit8 v9, v9, 0x1

    move v2, v10

    goto :goto_2

    .line 240
    .end local v6    # "period":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    .end local v7    # "periodTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .end local v8    # "periodTrackGroupCount":I
    .end local v9    # "j":I
    .end local v10    # "trackGroupIndex":I
    .restart local v2    # "trackGroupIndex":I
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 247
    :cond_3
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    invoke-direct {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)V

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 248
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-interface {v3, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onPrepared(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    .line 249
    return-void
.end method

.method public prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;J)V
    .locals 4
    .param p1, "callback"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;
    .param p2, "positionUs"    # J

    .line 58
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    .line 59
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->childrenPendingPreparation:Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-static {v0, v1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 60
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 61
    .local v3, "period":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    invoke-interface {v3, p0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;J)V

    .line 60
    .end local v3    # "period":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 63
    :cond_0
    return-void
.end method

.method public readDiscontinuity()J
    .locals 9

    .line 184
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->readDiscontinuity()J

    move-result-wide v2

    .line 186
    .local v2, "positionUs":J
    const/4 v0, 0x1

    .local v0, "i":I
    :goto_0
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v4, v4

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    if-ge v0, v4, :cond_1

    .line 187
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    aget-object v4, v4, v0

    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->readDiscontinuity()J

    move-result-wide v7

    cmp-long v4, v7, v5

    if-nez v4, :cond_0

    .line 186
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 188
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v4, "Child reported discontinuity."

    invoke-direct {v1, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 192
    .end local v0    # "i":I
    :cond_1
    cmp-long v0, v2, v5

    if-eqz v0, :cond_4

    .line 193
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v4, v0

    move v5, v1

    :goto_1
    if-ge v5, v4, :cond_4

    aget-object v6, v0, v5

    .line 194
    .local v6, "enabledPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    aget-object v7, v7, v1

    if-eq v6, v7, :cond_3

    .line 195
    invoke-interface {v6, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->seekToUs(J)J

    move-result-wide v7

    cmp-long v7, v7, v2

    if-nez v7, :cond_2

    goto :goto_2

    .line 196
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unexpected child seekToUs result."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 193
    .end local v6    # "enabledPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    :cond_3
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 200
    :cond_4
    return-wide v2
.end method

.method public reevaluateBuffer(J)V
    .locals 1
    .param p1, "positionUs"    # J

    .line 155
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;->reevaluateBuffer(J)V

    .line 156
    return-void
.end method

.method public seekToUs(J)J
    .locals 3
    .param p1, "positionUs"    # J

    .line 210
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->seekToUs(J)J

    move-result-wide p1

    .line 212
    const/4 v0, 0x1

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 213
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    aget-object v1, v1, v0

    invoke-interface {v1, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->seekToUs(J)J

    move-result-wide v1

    cmp-long v1, v1, p1

    if-nez v1, :cond_0

    .line 212
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 214
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unexpected child seekToUs result."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 217
    .end local v0    # "i":I
    :cond_1
    return-wide p1
.end method

.method public selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;[Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;[ZJ)J
    .locals 19
    .param p1, "selections"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .param p2, "mayRetainStreamFlags"    # [Z
    .param p3, "streams"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    .param p4, "streamResetFlags"    # [Z
    .param p5, "positionUs"    # J

    .line 85
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    array-length v3, v1

    new-array v3, v3, [I

    .line 86
    .local v3, "streamChildIndices":[I
    array-length v4, v1

    new-array v4, v4, [I

    .line 87
    .local v4, "selectionChildIndices":[I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    array-length v6, v1

    if-ge v5, v6, :cond_3

    .line 88
    aget-object v6, v2, v5

    const/4 v7, -0x1

    if-nez v6, :cond_0

    move v6, v7

    goto :goto_1

    .line 89
    :cond_0
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->streamPeriodIndices:Ljava/util/IdentityHashMap;

    aget-object v8, v2, v5

    invoke-virtual {v6, v8}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    :goto_1
    aput v6, v3, v5

    .line 90
    aput v7, v4, v5

    .line 91
    aget-object v6, v1, v5

    if-eqz v6, :cond_2

    .line 92
    aget-object v6, v1, v5

    invoke-interface {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getTrackGroup()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v6

    .line 93
    .local v6, "trackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_2
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v9, v9

    if-ge v8, v9, :cond_2

    .line 94
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    aget-object v9, v9, v8

    invoke-interface {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v9

    invoke-virtual {v9, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->indexOf(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)I

    move-result v9

    if-eq v9, v7, :cond_1

    .line 95
    aput v8, v4, v5

    .line 96
    goto :goto_3

    .line 93
    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 87
    .end local v6    # "trackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .end local v8    # "j":I
    :cond_2
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 101
    .end local v5    # "i":I
    :cond_3
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->streamPeriodIndices:Ljava/util/IdentityHashMap;

    invoke-virtual {v5}, Ljava/util/IdentityHashMap;->clear()V

    .line 103
    array-length v5, v1

    new-array v5, v5, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 104
    .local v5, "newStreams":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    array-length v6, v1

    new-array v10, v6, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 105
    .local v10, "childStreams":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    array-length v6, v1

    new-array v8, v6, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 106
    .local v8, "childSelections":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    new-instance v6, Ljava/util/ArrayList;

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v7, v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 107
    .local v6, "enabledPeriodsList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;>;"
    const/4 v7, 0x0

    move-wide/from16 v12, p5

    move v14, v7

    .end local p5    # "positionUs":J
    .local v12, "positionUs":J
    .local v14, "i":I
    :goto_4
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    array-length v7, v7

    if-ge v14, v7, :cond_e

    .line 108
    const/4 v7, 0x0

    .local v7, "j":I
    :goto_5
    array-length v9, v1

    if-ge v7, v9, :cond_6

    .line 109
    aget v9, v3, v7

    const/4 v11, 0x0

    if-ne v9, v14, :cond_4

    aget-object v9, v2, v7

    goto :goto_6

    :cond_4
    move-object v9, v11

    :goto_6
    aput-object v9, v10, v7

    .line 110
    aget v9, v4, v7

    if-ne v9, v14, :cond_5

    aget-object v11, v1, v7

    :cond_5
    aput-object v11, v8, v7

    .line 108
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    .line 112
    .end local v7    # "j":I
    :cond_6
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    aget-object v7, v7, v14

    move-object/from16 v9, p2

    move-object/from16 v11, p4

    invoke-interface/range {v7 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;[Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;[ZJ)J

    move-result-wide v16

    .line 114
    .local v16, "selectPositionUs":J
    if-nez v14, :cond_7

    .line 115
    move-wide/from16 v11, v16

    move-wide v12, v11

    .end local v12    # "positionUs":J
    .local v11, "positionUs":J
    goto :goto_7

    .line 116
    .end local v11    # "positionUs":J
    .restart local v12    # "positionUs":J
    :cond_7
    cmp-long v7, v16, v12

    if-nez v7, :cond_d

    .line 119
    :goto_7
    const/4 v7, 0x0

    .line 120
    .local v7, "periodEnabled":Z
    const/4 v9, 0x0

    .local v9, "j":I
    :goto_8
    array-length v11, v1

    if-ge v9, v11, :cond_b

    .line 121
    aget v11, v4, v9

    if-ne v11, v14, :cond_9

    .line 123
    aget-object v11, v10, v9

    invoke-static {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 124
    .local v11, "childStream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    aget-object v18, v10, v9

    aput-object v18, v5, v9

    .line 125
    const/4 v7, 0x1

    .line 126
    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->streamPeriodIndices:Ljava/util/IdentityHashMap;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v15, v11, v1}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    .end local v11    # "childStream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    :cond_8
    goto :goto_a

    :cond_9
    aget v1, v3, v9

    if-ne v1, v14, :cond_8

    .line 129
    aget-object v1, v10, v9

    if-nez v1, :cond_a

    const/4 v1, 0x1

    goto :goto_9

    :cond_a
    const/4 v1, 0x0

    :goto_9
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 120
    :goto_a
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, p1

    goto :goto_8

    .line 132
    .end local v9    # "j":I
    :cond_b
    if-eqz v7, :cond_c

    .line 133
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->periods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    aget-object v1, v1, v14

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 107
    .end local v7    # "periodEnabled":Z
    .end local v16    # "selectPositionUs":J
    :cond_c
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p1

    goto :goto_4

    .line 117
    .restart local v16    # "selectPositionUs":J
    :cond_d
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v7, "Children enabled at different positions."

    invoke-direct {v1, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 137
    .end local v14    # "i":I
    .end local v16    # "selectPositionUs":J
    :cond_e
    array-length v1, v5

    const/4 v7, 0x0

    invoke-static {v5, v7, v2, v7, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 139
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 140
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 141
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->compositeSequenceableLoaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->enabledPeriods:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 142
    invoke-interface {v1, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;->createCompositeSequenceableLoader([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    move-result-object v1

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MergingMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    .line 143
    return-wide v12
.end method
