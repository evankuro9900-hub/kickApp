.class abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
.source "AbstractConcatenatedTimeline.java"


# instance fields
.field private final childCount:I

.field private final isAtomic:Z

.field private final shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;


# direct methods
.method public constructor <init>(ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;)V
    .locals 1
    .param p1, "isAtomic"    # Z
    .param p2, "shuffleOrder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    .line 72
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;-><init>()V

    .line 73
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->isAtomic:Z

    .line 74
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    .line 75
    invoke-interface {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->getLength()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->childCount:I

    .line 76
    return-void
.end method

.method public static getChildPeriodUidFromConcatenatedUid(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "concatenatedUid"    # Ljava/lang/Object;

    .line 50
    move-object v0, p0

    check-cast v0, Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    return-object v0
.end method

.method public static getChildTimelineUidFromConcatenatedUid(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "concatenatedUid"    # Ljava/lang/Object;

    .line 39
    move-object v0, p0

    check-cast v0, Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    return-object v0
.end method

.method public static getConcatenatedUid(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "childTimelineUid"    # Ljava/lang/Object;
    .param p1, "childPeriodOrWindowUid"    # Ljava/lang/Object;

    .line 61
    invoke-static {p0, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0
.end method

.method private getNextChildIndex(IZ)I
    .locals 1
    .param p1, "childIndex"    # I
    .param p2, "shuffleModeEnabled"    # Z

    .line 317
    if-eqz p2, :cond_0

    .line 318
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->getNextIndex(I)I

    move-result v0

    goto :goto_0

    .line 319
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->childCount:I

    add-int/lit8 v0, v0, -0x1

    if-ge p1, v0, :cond_1

    add-int/lit8 v0, p1, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    .line 317
    :goto_0
    return v0
.end method

.method private getPreviousChildIndex(IZ)I
    .locals 1
    .param p1, "childIndex"    # I
    .param p2, "shuffleModeEnabled"    # Z

    .line 323
    if-eqz p2, :cond_0

    .line 324
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->getPreviousIndex(I)I

    move-result v0

    goto :goto_0

    .line 325
    :cond_0
    if-lez p1, :cond_1

    add-int/lit8 v0, p1, -0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    .line 323
    :goto_0
    return v0
.end method


# virtual methods
.method protected abstract getChildIndexByChildUid(Ljava/lang/Object;)I
.end method

.method protected abstract getChildIndexByPeriodIndex(I)I
.end method

.method protected abstract getChildIndexByWindowIndex(I)I
.end method

.method protected abstract getChildUidByChildIndex(I)Ljava/lang/Object;
.end method

.method protected abstract getFirstPeriodIndexByChildIndex(I)I
.end method

.method public getFirstWindowIndex(Z)I
    .locals 3
    .param p1, "shuffleModeEnabled"    # Z

    .line 174
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->childCount:I

    const/4 v1, -0x1

    if-nez v0, :cond_0

    .line 175
    return v1

    .line 177
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->isAtomic:Z

    if-eqz v0, :cond_1

    .line 178
    const/4 p1, 0x0

    .line 181
    :cond_1
    if-eqz p1, :cond_2

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->getFirstIndex()I

    move-result v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 182
    .local v0, "firstChildIndex":I
    :cond_3
    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getTimelineByChildIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v2

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 183
    invoke-direct {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getNextChildIndex(IZ)I

    move-result v0

    .line 184
    if-ne v0, v1, :cond_3

    .line 186
    return v1

    .line 189
    :cond_4
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getFirstWindowIndexByChildIndex(I)I

    move-result v1

    .line 190
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getTimelineByChildIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v2

    invoke-virtual {v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getFirstWindowIndex(Z)I

    move-result v2

    add-int/2addr v1, v2

    .line 189
    return v1
.end method

.method protected abstract getFirstWindowIndexByChildIndex(I)I
.end method

.method public final getIndexOfPeriod(Ljava/lang/Object;)I
    .locals 5
    .param p1, "uid"    # Ljava/lang/Object;

    .line 241
    instance-of v0, p1, Landroid/util/Pair;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    .line 242
    return v1

    .line 244
    :cond_0
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getChildTimelineUidFromConcatenatedUid(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 245
    .local v0, "childUid":Ljava/lang/Object;
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getChildPeriodUidFromConcatenatedUid(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 246
    .local v2, "periodUid":Ljava/lang/Object;
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getChildIndexByChildUid(Ljava/lang/Object;)I

    move-result v3

    .line 247
    .local v3, "childIndex":I
    if-ne v3, v1, :cond_1

    .line 248
    return v1

    .line 250
    :cond_1
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getTimelineByChildIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v4

    invoke-virtual {v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v4

    .line 251
    .local v4, "periodIndexInChild":I
    if-ne v4, v1, :cond_2

    .line 252
    goto :goto_0

    .line 253
    :cond_2
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getFirstPeriodIndexByChildIndex(I)I

    move-result v1

    add-int/2addr v1, v4

    .line 251
    :goto_0
    return v1
.end method

.method public getLastWindowIndex(Z)I
    .locals 3
    .param p1, "shuffleModeEnabled"    # Z

    .line 153
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->childCount:I

    const/4 v1, -0x1

    if-nez v0, :cond_0

    .line 154
    return v1

    .line 156
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->isAtomic:Z

    if-eqz v0, :cond_1

    .line 157
    const/4 p1, 0x0

    .line 160
    :cond_1
    if-eqz p1, :cond_2

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->getLastIndex()I

    move-result v0

    goto :goto_0

    :cond_2
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->childCount:I

    add-int/lit8 v0, v0, -0x1

    .line 161
    .local v0, "lastChildIndex":I
    :cond_3
    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getTimelineByChildIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v2

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 162
    invoke-direct {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getPreviousChildIndex(IZ)I

    move-result v0

    .line 163
    if-ne v0, v1, :cond_3

    .line 165
    return v1

    .line 168
    :cond_4
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getFirstWindowIndexByChildIndex(I)I

    move-result v1

    .line 169
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getTimelineByChildIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v2

    invoke-virtual {v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getLastWindowIndex(Z)I

    move-result v2

    add-int/2addr v1, v2

    .line 168
    return v1
.end method

.method public getNextWindowIndex(IIZ)I
    .locals 7
    .param p1, "windowIndex"    # I
    .param p2, "repeatMode"    # I
    .param p3, "shuffleModeEnabled"    # Z

    .line 81
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->isAtomic:Z

    const/4 v1, 0x2

    if-eqz v0, :cond_1

    .line 83
    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, p2

    :goto_0
    move p2, v0

    .line 84
    const/4 p3, 0x0

    .line 87
    :cond_1
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getChildIndexByWindowIndex(I)I

    move-result v0

    .line 88
    .local v0, "childIndex":I
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getFirstWindowIndexByChildIndex(I)I

    move-result v2

    .line 89
    .local v2, "firstWindowIndexInChild":I
    nop

    .line 90
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getTimelineByChildIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v3

    sub-int v4, p1, v2

    .line 93
    if-ne p2, v1, :cond_2

    const/4 v5, 0x0

    goto :goto_1

    :cond_2
    move v5, p2

    .line 91
    :goto_1
    invoke-virtual {v3, v4, v5, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getNextWindowIndex(IIZ)I

    move-result v3

    .line 95
    .local v3, "nextWindowIndexInChild":I
    const/4 v4, -0x1

    if-eq v3, v4, :cond_3

    .line 96
    add-int v1, v2, v3

    return v1

    .line 99
    :cond_3
    invoke-direct {p0, v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getNextChildIndex(IZ)I

    move-result v5

    .line 100
    .local v5, "nextChildIndex":I
    :goto_2
    if-eq v5, v4, :cond_4

    invoke-virtual {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getTimelineByChildIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v6

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 101
    invoke-direct {p0, v5, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getNextChildIndex(IZ)I

    move-result v5

    goto :goto_2

    .line 103
    :cond_4
    if-eq v5, v4, :cond_5

    .line 104
    invoke-virtual {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getFirstWindowIndexByChildIndex(I)I

    move-result v1

    .line 105
    invoke-virtual {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getTimelineByChildIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v4

    invoke-virtual {v4, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getFirstWindowIndex(Z)I

    move-result v4

    add-int/2addr v1, v4

    .line 104
    return v1

    .line 108
    :cond_5
    if-ne p2, v1, :cond_6

    .line 109
    invoke-virtual {p0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getFirstWindowIndex(Z)I

    move-result v1

    return v1

    .line 111
    :cond_6
    return v4
.end method

.method public final getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .locals 5
    .param p1, "periodIndex"    # I
    .param p2, "period"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .param p3, "setIds"    # Z

    .line 225
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getChildIndexByPeriodIndex(I)I

    move-result v0

    .line 226
    .local v0, "childIndex":I
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getFirstWindowIndexByChildIndex(I)I

    move-result v1

    .line 227
    .local v1, "firstWindowIndexInChild":I
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getFirstPeriodIndexByChildIndex(I)I

    move-result v2

    .line 228
    .local v2, "firstPeriodIndexInChild":I
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getTimelineByChildIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v3

    sub-int v4, p1, v2

    .line 229
    invoke-virtual {v3, v4, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 230
    iget v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    add-int/2addr v3, v1

    iput v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    .line 231
    if-eqz p3, :cond_0

    .line 232
    nop

    .line 234
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getChildUidByChildIndex(I)Ljava/lang/Object;

    move-result-object v3

    iget-object v4, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->uid:Ljava/lang/Object;

    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 233
    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getConcatenatedUid(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->uid:Ljava/lang/Object;

    .line 236
    :cond_0
    return-object p2
.end method

.method public final getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .locals 5
    .param p1, "uid"    # Ljava/lang/Object;
    .param p2, "period"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 213
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getChildTimelineUidFromConcatenatedUid(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 214
    .local v0, "childUid":Ljava/lang/Object;
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getChildPeriodUidFromConcatenatedUid(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 215
    .local v1, "periodUid":Ljava/lang/Object;
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getChildIndexByChildUid(Ljava/lang/Object;)I

    move-result v2

    .line 216
    .local v2, "childIndex":I
    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getFirstWindowIndexByChildIndex(I)I

    move-result v3

    .line 217
    .local v3, "firstWindowIndexInChild":I
    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getTimelineByChildIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v4

    invoke-virtual {v4, v1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 218
    iget v4, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    add-int/2addr v4, v3

    iput v4, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    .line 219
    iput-object p1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->uid:Ljava/lang/Object;

    .line 220
    return-object p2
.end method

.method public getPreviousWindowIndex(IIZ)I
    .locals 7
    .param p1, "windowIndex"    # I
    .param p2, "repeatMode"    # I
    .param p3, "shuffleModeEnabled"    # Z

    .line 117
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->isAtomic:Z

    const/4 v1, 0x2

    if-eqz v0, :cond_1

    .line 119
    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, p2

    :goto_0
    move p2, v0

    .line 120
    const/4 p3, 0x0

    .line 123
    :cond_1
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getChildIndexByWindowIndex(I)I

    move-result v0

    .line 124
    .local v0, "childIndex":I
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getFirstWindowIndexByChildIndex(I)I

    move-result v2

    .line 125
    .local v2, "firstWindowIndexInChild":I
    nop

    .line 126
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getTimelineByChildIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v3

    sub-int v4, p1, v2

    .line 129
    if-ne p2, v1, :cond_2

    const/4 v5, 0x0

    goto :goto_1

    :cond_2
    move v5, p2

    .line 127
    :goto_1
    invoke-virtual {v3, v4, v5, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPreviousWindowIndex(IIZ)I

    move-result v3

    .line 131
    .local v3, "previousWindowIndexInChild":I
    const/4 v4, -0x1

    if-eq v3, v4, :cond_3

    .line 132
    add-int v1, v2, v3

    return v1

    .line 135
    :cond_3
    invoke-direct {p0, v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getPreviousChildIndex(IZ)I

    move-result v5

    .line 136
    .local v5, "previousChildIndex":I
    :goto_2
    if-eq v5, v4, :cond_4

    .line 137
    invoke-virtual {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getTimelineByChildIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v6

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 138
    invoke-direct {p0, v5, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getPreviousChildIndex(IZ)I

    move-result v5

    goto :goto_2

    .line 140
    :cond_4
    if-eq v5, v4, :cond_5

    .line 141
    invoke-virtual {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getFirstWindowIndexByChildIndex(I)I

    move-result v1

    .line 142
    invoke-virtual {p0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getTimelineByChildIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v4

    invoke-virtual {v4, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getLastWindowIndex(Z)I

    move-result v4

    add-int/2addr v1, v4

    .line 141
    return v1

    .line 145
    :cond_5
    if-ne p2, v1, :cond_6

    .line 146
    invoke-virtual {p0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getLastWindowIndex(Z)I

    move-result v1

    return v1

    .line 148
    :cond_6
    return v4
.end method

.method protected abstract getTimelineByChildIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
.end method

.method public final getUidOfPeriod(I)Ljava/lang/Object;
    .locals 4
    .param p1, "periodIndex"    # I

    .line 258
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getChildIndexByPeriodIndex(I)I

    move-result v0

    .line 259
    .local v0, "childIndex":I
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getFirstPeriodIndexByChildIndex(I)I

    move-result v1

    .line 260
    .local v1, "firstPeriodIndexInChild":I
    nop

    .line 261
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getTimelineByChildIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v2

    sub-int v3, p1, v1

    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getUidOfPeriod(I)Ljava/lang/Object;

    move-result-object v2

    .line 262
    .local v2, "periodUidInChild":Ljava/lang/Object;
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getChildUidByChildIndex(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getConcatenatedUid(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    return-object v3
.end method

.method public final getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .locals 6
    .param p1, "windowIndex"    # I
    .param p2, "window"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .param p3, "defaultPositionProjectionUs"    # J

    .line 195
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getChildIndexByWindowIndex(I)I

    move-result v0

    .line 196
    .local v0, "childIndex":I
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getFirstWindowIndexByChildIndex(I)I

    move-result v1

    .line 197
    .local v1, "firstWindowIndexInChild":I
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getFirstPeriodIndexByChildIndex(I)I

    move-result v2

    .line 198
    .local v2, "firstPeriodIndexInChild":I
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getTimelineByChildIndex(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v3

    sub-int v4, p1, v1

    .line 199
    invoke-virtual {v3, v4, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    .line 200
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getChildUidByChildIndex(I)Ljava/lang/Object;

    move-result-object v3

    .line 202
    .local v3, "childUid":Ljava/lang/Object;
    nop

    .line 203
    sget-object v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->SINGLE_WINDOW_UID:Ljava/lang/Object;

    iget-object v5, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->uid:Ljava/lang/Object;

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 204
    move-object v4, v3

    goto :goto_0

    .line 205
    :cond_0
    iget-object v4, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->uid:Ljava/lang/Object;

    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/AbstractConcatenatedTimeline;->getConcatenatedUid(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    :goto_0
    iput-object v4, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->uid:Ljava/lang/Object;

    .line 206
    iget v4, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->firstPeriodIndex:I

    add-int/2addr v4, v2

    iput v4, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->firstPeriodIndex:I

    .line 207
    iget v4, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->lastPeriodIndex:I

    add-int/2addr v4, v2

    iput v4, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->lastPeriodIndex:I

    .line 208
    return-object p2
.end method
