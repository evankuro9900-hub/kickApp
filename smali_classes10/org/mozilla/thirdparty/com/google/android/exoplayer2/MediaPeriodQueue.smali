.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;
.super Ljava/lang/Object;
.source "MediaPeriodQueue.java"


# static fields
.field private static final MAXIMUM_BUFFER_AHEAD_PERIODS:I = 0x64


# instance fields
.field private length:I

.field private loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

.field private nextWindowSequenceNumber:J

.field private oldFrontPeriodUid:Ljava/lang/Object;

.field private oldFrontPeriodWindowSequenceNumber:J

.field private final period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

.field private playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

.field private reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

.field private repeatMode:I

.field private shuffleModeEnabled:Z

.field private timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

.field private final window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 60
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    .line 61
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 62
    return-void
.end method

.method private areDurationsCompatible(JJ)Z
    .locals 2
    .param p1, "previousDurationUs"    # J
    .param p3, "newDurationUs"    # J

    .line 478
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, p1, v0

    if-eqz v0, :cond_1

    cmp-long v0, p1, p3

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private canKeepMediaPeriodHolder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;)Z
    .locals 4
    .param p1, "oldInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .param p2, "newInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    .line 471
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    iget-wide v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private getFirstMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .locals 6
    .param p1, "playbackInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 527
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->periodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->contentPositionUs:J

    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;->startPositionUs:J

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v1

    return-object v1
.end method

.method private getFollowingMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .locals 29
    .param p1, "mediaPeriodHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .param p2, "rendererPositionUs"    # J

    .line 546
    move-object/from16 v0, p0

    move-object/from16 v8, p1

    iget-object v9, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    .line 550
    .local v9, "mediaPeriodInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    nop

    .line 551
    invoke-virtual {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getRendererOffset()J

    move-result-wide v1

    iget-wide v3, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    add-long/2addr v1, v3

    sub-long v10, v1, p2

    .line 552
    .local v10, "bufferedDurationUs":J
    iget-boolean v1, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isLastInTimelinePeriod:Z

    const-wide/16 v2, 0x0

    const/4 v4, -0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_4

    .line 553
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v6, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-virtual {v1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v13

    .line 554
    .local v13, "currentPeriodIndex":I
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->repeatMode:I

    iget-boolean v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->shuffleModeEnabled:Z

    .line 555
    move/from16 v16, v1

    move/from16 v17, v6

    invoke-virtual/range {v12 .. v17}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getNextPeriodIndex(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;IZ)I

    move-result v6

    .line 557
    .local v6, "nextPeriodIndex":I
    if-ne v6, v4, :cond_0

    .line 559
    return-object v5

    .line 564
    :cond_0
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 565
    const/4 v7, 0x1

    invoke-virtual {v1, v6, v4, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v1

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    .line 566
    .local v1, "nextWindowIndex":I
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->uid:Ljava/lang/Object;

    .line 567
    .local v4, "nextPeriodUid":Ljava/lang/Object;
    iget-object v7, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v14, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    .line 568
    .local v14, "windowSequenceNumber":J
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v7, v1, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v7

    iget v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->firstPeriodIndex:I

    if-ne v7, v6, :cond_3

    .line 572
    const-wide v22, -0x7fffffffffffffffL    # -4.9E-324

    .line 573
    .local v22, "contentPositionUs":J
    move-wide v15, v14

    .end local v14    # "windowSequenceNumber":J
    .local v15, "windowSequenceNumber":J
    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-wide/from16 v16, v15

    .end local v15    # "windowSequenceNumber":J
    .local v16, "windowSequenceNumber":J
    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 579
    invoke-static {v2, v3, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v20

    .line 574
    const-wide v18, -0x7fffffffffffffffL    # -4.9E-324

    move-wide/from16 v27, v16

    move/from16 v17, v1

    move-wide/from16 v1, v27

    move-object/from16 v16, v7

    .end local v16    # "windowSequenceNumber":J
    .local v1, "windowSequenceNumber":J
    .local v17, "nextWindowIndex":I
    invoke-virtual/range {v14 .. v21}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;IJJ)Landroid/util/Pair;

    move-result-object v3

    .line 580
    .local v3, "defaultPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    if-nez v3, :cond_1

    .line 581
    return-object v5

    .line 583
    :cond_1
    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 584
    iget-object v5, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    .line 585
    .local v14, "startPositionUs":J
    invoke-virtual {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v5

    .line 586
    .local v5, "nextMediaPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    if-eqz v5, :cond_2

    iget-object v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->uid:Ljava/lang/Object;

    invoke-virtual {v7, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 587
    iget-object v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v1, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    goto :goto_0

    .line 589
    :cond_2
    move-wide/from16 v18, v1

    .end local v1    # "windowSequenceNumber":J
    .local v18, "windowSequenceNumber":J
    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->nextWindowSequenceNumber:J

    const-wide/16 v20, 0x1

    move-wide/from16 v24, v1

    add-long v1, v24, v20

    iput-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->nextWindowSequenceNumber:J

    move-wide/from16 v1, v24

    .line 591
    .end local v3    # "defaultPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    .end local v5    # "nextMediaPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .end local v18    # "windowSequenceNumber":J
    .restart local v1    # "windowSequenceNumber":J
    :goto_0
    move-wide/from16 v27, v1

    move-object v1, v4

    move-wide/from16 v4, v27

    move-wide v2, v14

    goto :goto_1

    .line 593
    .end local v17    # "nextWindowIndex":I
    .end local v22    # "contentPositionUs":J
    .local v1, "nextWindowIndex":I
    .local v14, "windowSequenceNumber":J
    :cond_3
    move/from16 v17, v1

    move-wide/from16 v18, v14

    .end local v1    # "nextWindowIndex":I
    .end local v14    # "windowSequenceNumber":J
    .restart local v17    # "nextWindowIndex":I
    .restart local v18    # "windowSequenceNumber":J
    const-wide/16 v14, 0x0

    .line 594
    .local v14, "startPositionUs":J
    const-wide/16 v22, 0x0

    move-object v1, v4

    move-wide/from16 v4, v18

    move-wide v2, v14

    .line 596
    .end local v14    # "startPositionUs":J
    .end local v18    # "windowSequenceNumber":J
    .local v1, "nextPeriodUid":Ljava/lang/Object;
    .local v2, "startPositionUs":J
    .local v4, "windowSequenceNumber":J
    .restart local v22    # "contentPositionUs":J
    :goto_1
    nop

    .line 597
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->resolveMediaPeriodIdForAds(Ljava/lang/Object;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object v7

    .line 598
    move-object v12, v1

    move-wide/from16 v18, v4

    .end local v1    # "nextPeriodUid":Ljava/lang/Object;
    .end local v4    # "windowSequenceNumber":J
    .local v7, "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .local v12, "nextPeriodUid":Ljava/lang/Object;
    .restart local v18    # "windowSequenceNumber":J
    move-object/from16 v0, p0

    move-wide v4, v2

    move-object v1, v7

    move-wide/from16 v2, v22

    .end local v7    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .end local v22    # "contentPositionUs":J
    .local v1, "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .local v2, "contentPositionUs":J
    .local v4, "startPositionUs":J
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v7

    move-wide v2, v4

    .end local v4    # "startPositionUs":J
    .local v2, "startPositionUs":J
    .restart local v22    # "contentPositionUs":J
    return-object v7

    .line 601
    .end local v1    # "periodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .end local v2    # "startPositionUs":J
    .end local v6    # "nextPeriodIndex":I
    .end local v12    # "nextPeriodUid":Ljava/lang/Object;
    .end local v13    # "currentPeriodIndex":I
    .end local v17    # "nextWindowIndex":I
    .end local v18    # "windowSequenceNumber":J
    .end local v22    # "contentPositionUs":J
    :cond_4
    iget-object v12, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 602
    .local v12, "currentPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v6, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v1, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 603
    invoke-virtual {v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 604
    move-wide v6, v2

    iget v2, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    .line 605
    .local v2, "adGroupIndex":I
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdCountInAdGroup(I)I

    move-result v13

    .line 606
    .local v13, "adCountInCurrentAdGroup":I
    if-ne v13, v4, :cond_5

    .line 607
    return-object v5

    .line 609
    :cond_5
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget v3, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    .line 610
    invoke-virtual {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getNextAdIndexToPlay(II)I

    move-result v3

    .line 611
    .local v3, "nextAdIndexInAdGroup":I
    if-ge v3, v13, :cond_7

    .line 613
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->isAdAvailable(II)Z

    move-result v1

    if-nez v1, :cond_6

    .line 614
    move v14, v2

    move v15, v3

    goto :goto_2

    .line 615
    :cond_6
    iget-object v1, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-wide v4, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    iget-wide v6, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getMediaPeriodInfoForAd(Ljava/lang/Object;IIJJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v5

    move v14, v2

    move v15, v3

    .line 613
    .end local v2    # "adGroupIndex":I
    .end local v3    # "nextAdIndexInAdGroup":I
    .local v14, "adGroupIndex":I
    .local v15, "nextAdIndexInAdGroup":I
    :goto_2
    return-object v5

    .line 623
    .end local v14    # "adGroupIndex":I
    .end local v15    # "nextAdIndexInAdGroup":I
    .restart local v2    # "adGroupIndex":I
    .restart local v3    # "nextAdIndexInAdGroup":I
    :cond_7
    move v14, v2

    move v15, v3

    .end local v2    # "adGroupIndex":I
    .end local v3    # "nextAdIndexInAdGroup":I
    .restart local v14    # "adGroupIndex":I
    .restart local v15    # "nextAdIndexInAdGroup":I
    iget-wide v1, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    .line 624
    .local v1, "startPositionUs":J
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v3, v1, v3

    if-nez v3, :cond_9

    .line 627
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-object/from16 v24, v5

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    .line 633
    move-wide/from16 v25, v1

    const-wide/16 v0, 0x0

    .end local v1    # "startPositionUs":J
    .local v25, "startPositionUs":J
    invoke-static {v0, v1, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v22

    .line 628
    const-wide v20, -0x7fffffffffffffffL    # -4.9E-324

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    move/from16 v19, v6

    invoke-virtual/range {v16 .. v23}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;IJJ)Landroid/util/Pair;

    move-result-object v0

    .line 634
    .local v0, "defaultPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    if-nez v0, :cond_8

    .line 635
    return-object v24

    .line 637
    :cond_8
    iget-object v1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    move-wide v2, v1

    .end local v25    # "startPositionUs":J
    .restart local v1    # "startPositionUs":J
    goto :goto_3

    .line 624
    .end local v0    # "defaultPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    :cond_9
    move-wide/from16 v25, v1

    .end local v1    # "startPositionUs":J
    .restart local v25    # "startPositionUs":J
    move-wide/from16 v2, v25

    .line 639
    .end local v25    # "startPositionUs":J
    .local v2, "startPositionUs":J
    :goto_3
    iget-object v1, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-wide v4, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getMediaPeriodInfoForContent(Ljava/lang/Object;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v1

    return-object v1

    .line 644
    .end local v2    # "startPositionUs":J
    .end local v13    # "adCountInCurrentAdGroup":I
    .end local v14    # "adGroupIndex":I
    .end local v15    # "nextAdIndexInAdGroup":I
    :cond_a
    move-object/from16 v24, v5

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget-wide v2, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdGroupIndexForPositionUs(J)I

    move-result v6

    .line 645
    .local v6, "nextAdGroupIndex":I
    if-ne v6, v4, :cond_b

    .line 647
    iget-object v1, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-wide v2, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    iget-wide v4, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getMediaPeriodInfoForContent(Ljava/lang/Object;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v1

    return-object v1

    .line 652
    :cond_b
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getFirstAdIndexToPlay(I)I

    move-result v3

    .line 653
    .local v3, "adIndexInAdGroup":I
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v1, v6, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->isAdAvailable(II)Z

    move-result v1

    if-nez v1, :cond_c

    .line 654
    move v2, v6

    move-object/from16 v5, v24

    goto :goto_4

    .line 655
    :cond_c
    iget-object v1, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-wide v4, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    move v2, v6

    .end local v6    # "nextAdGroupIndex":I
    .local v2, "nextAdGroupIndex":I
    iget-wide v6, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getMediaPeriodInfoForAd(Ljava/lang/Object;IIJJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v5

    .line 653
    :goto_4
    return-object v5
.end method

.method private getMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .locals 9
    .param p1, "id"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p2, "contentPositionUs"    # J
    .param p4, "startPositionUs"    # J

    .line 666
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 667
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 668
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->isAdAvailable(II)Z

    move-result v0

    if-nez v0, :cond_0

    .line 669
    const/4 v0, 0x0

    return-object v0

    .line 671
    :cond_0
    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    iget v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    iget-wide v7, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    move-object v1, p0

    move-wide v5, p2

    .end local p2    # "contentPositionUs":J
    .local v5, "contentPositionUs":J
    invoke-direct/range {v1 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getMediaPeriodInfoForAd(Ljava/lang/Object;IIJJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object p2

    move-wide v6, v5

    .end local v5    # "contentPositionUs":J
    .local v6, "contentPositionUs":J
    return-object p2

    .line 678
    .end local v6    # "contentPositionUs":J
    .restart local p2    # "contentPositionUs":J
    :cond_1
    move-wide v6, p2

    .end local p2    # "contentPositionUs":J
    .restart local v6    # "contentPositionUs":J
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    move-object v0, p0

    move-wide v2, p4

    .end local p4    # "startPositionUs":J
    .local v2, "startPositionUs":J
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getMediaPeriodInfoForContent(Ljava/lang/Object;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object p2

    return-object p2
.end method

.method private getMediaPeriodInfoForAd(Ljava/lang/Object;IIJJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .locals 16
    .param p1, "periodUid"    # Ljava/lang/Object;
    .param p2, "adGroupIndex"    # I
    .param p3, "adIndexInAdGroup"    # I
    .param p4, "contentPositionUs"    # J
    .param p6, "windowSequenceNumber"    # J

    .line 688
    move-object/from16 v0, p0

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-wide/from16 v5, p6

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;-><init>(Ljava/lang/Object;IIJ)V

    move-object v3, v1

    .line 690
    .local v3, "id":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v2, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 692
    invoke-virtual {v1, v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v1

    iget v2, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    iget v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    .line 693
    invoke-virtual {v1, v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdDurationUs(II)J

    move-result-wide v10

    .line 695
    .local v10, "durationUs":J
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move/from16 v14, p2

    invoke-virtual {v1, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getFirstAdIndexToPlay(I)I

    move-result v1

    move/from16 v15, p3

    if-ne v15, v1, :cond_0

    .line 696
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdResumePositionUs()J

    move-result-wide v1

    move-wide v4, v1

    goto :goto_0

    .line 697
    :cond_0
    const-wide/16 v1, 0x0

    move-wide v4, v1

    :goto_0
    nop

    .line 698
    .local v4, "startPositionUs":J
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    move-wide/from16 v6, p4

    invoke-direct/range {v2 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJJZZ)V

    return-object v2
.end method

.method private getMediaPeriodInfoForContent(Ljava/lang/Object;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .locals 17
    .param p1, "periodUid"    # Ljava/lang/Object;
    .param p2, "startPositionUs"    # J
    .param p4, "windowSequenceNumber"    # J

    .line 710
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-wide/from16 v4, p2

    invoke-virtual {v1, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdGroupIndexAfterPositionUs(J)I

    move-result v1

    .line 711
    .local v1, "nextAdGroupIndex":I
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-object/from16 v14, p1

    move-wide/from16 v6, p4

    invoke-direct {v3, v14, v6, v7, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;-><init>(Ljava/lang/Object;JI)V

    .line 712
    .local v3, "id":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    invoke-direct {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->isLastInPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Z

    move-result v12

    .line 713
    .local v12, "isLastInPeriod":Z
    invoke-direct {v0, v3, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->isLastInTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Z)Z

    move-result v13

    .line 715
    .local v13, "isLastInTimeline":Z
    const/4 v2, -0x1

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    if-eq v1, v2, :cond_0

    .line 716
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdGroupTimeUs(I)J

    move-result-wide v10

    goto :goto_0

    .line 717
    :cond_0
    move-wide v10, v8

    :goto_0
    nop

    .line 719
    .local v10, "endPositionUs":J
    cmp-long v2, v10, v8

    if-eqz v2, :cond_2

    const-wide/high16 v8, -0x8000000000000000L

    cmp-long v2, v10, v8

    if-nez v2, :cond_1

    goto :goto_1

    .line 721
    :cond_1
    move-wide v8, v10

    goto :goto_2

    .line 720
    :cond_2
    :goto_1
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget-wide v8, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->durationUs:J

    .line 721
    :goto_2
    nop

    .line 722
    .local v8, "durationUs":J
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    move-wide v15, v10

    move-wide v10, v8

    move-wide v8, v15

    .local v8, "endPositionUs":J
    .local v10, "durationUs":J
    invoke-direct/range {v2 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJJZZ)V

    return-object v2
.end method

.method private isLastInPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Z
    .locals 2
    .param p1, "id"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 733
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->nextAdGroupIndex:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isLastInTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Z)Z
    .locals 8
    .param p1, "id"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p2, "isLastMediaPeriodInPeriod"    # Z

    .line 737
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v3

    .line 738
    .local v3, "periodIndex":I
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v0

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    .line 739
    .local v0, "windowIndex":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v1

    iget-boolean v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->isDynamic:Z

    if-nez v1, :cond_0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->repeatMode:I

    iget-boolean v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->shuffleModeEnabled:Z

    .line 740
    invoke-virtual/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isLastPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;IZ)Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz p2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 739
    :goto_0
    return v1
.end method

.method private resolveMediaPeriodIdForAds(Ljava/lang/Object;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .locals 7
    .param p1, "periodUid"    # Ljava/lang/Object;
    .param p2, "positionUs"    # J
    .param p4, "windowSequenceNumber"    # J

    .line 405
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 406
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdGroupIndexForPositionUs(J)I

    move-result v3

    .line 407
    .local v3, "adGroupIndex":I
    nop

    .line 411
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 407
    const/4 v1, -0x1

    if-ne v3, v1, :cond_0

    .line 408
    invoke-virtual {v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdGroupIndexAfterPositionUs(J)I

    move-result v0

    .line 409
    .local v0, "nextAdGroupIndex":I
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-direct {v1, p1, p4, p5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;-><init>(Ljava/lang/Object;JI)V

    return-object v1

    .line 411
    .end local v0    # "nextAdGroupIndex":I
    :cond_0
    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getFirstAdIndexToPlay(I)I

    move-result v4

    .line 412
    .local v4, "adIndexInAdGroup":I
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-object v2, p1

    move-wide v5, p4

    .end local p1    # "periodUid":Ljava/lang/Object;
    .end local p4    # "windowSequenceNumber":J
    .local v2, "periodUid":Ljava/lang/Object;
    .local v5, "windowSequenceNumber":J
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;-><init>(Ljava/lang/Object;IIJ)V

    return-object v1
.end method

.method private resolvePeriodIndexToWindowSequenceNumber(Ljava/lang/Object;)J
    .locals 7
    .param p1, "periodUid"    # Ljava/lang/Object;

    .line 425
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v0

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    .line 426
    .local v0, "windowIndex":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodUid:Ljava/lang/Object;

    const/4 v2, -0x1

    if-eqz v1, :cond_0

    .line 427
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodUid:Ljava/lang/Object;

    invoke-virtual {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v1

    .line 428
    .local v1, "oldFrontPeriodIndex":I
    if-eq v1, v2, :cond_0

    .line 429
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v3, v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v3

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    .line 430
    .local v3, "oldFrontWindowIndex":I
    if-ne v3, v0, :cond_0

    .line 432
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodWindowSequenceNumber:J

    return-wide v4

    .line 436
    .end local v1    # "oldFrontPeriodIndex":I
    .end local v3    # "oldFrontWindowIndex":I
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 437
    .local v1, "mediaPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    :goto_0
    if-eqz v1, :cond_2

    .line 438
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->uid:Ljava/lang/Object;

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 440
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    return-wide v2

    .line 442
    :cond_1
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v1

    goto :goto_0

    .line 444
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 445
    :goto_1
    if-eqz v1, :cond_4

    .line 446
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->uid:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v3

    .line 447
    .local v3, "indexOfHolderInTimeline":I
    if-eq v3, v2, :cond_3

    .line 448
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v4, v3, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v4

    iget v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    .line 449
    .local v4, "holderWindowIndex":I
    if-ne v4, v0, :cond_3

    .line 451
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    return-wide v5

    .line 454
    .end local v4    # "holderWindowIndex":I
    :cond_3
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v1

    .line 455
    .end local v3    # "indexOfHolderInTimeline":I
    goto :goto_1

    .line 457
    :cond_4
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->nextWindowSequenceNumber:J

    const-wide/16 v4, 0x1

    add-long/2addr v4, v2

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->nextWindowSequenceNumber:J

    .line 458
    .local v2, "windowSequenceNumber":J
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-nez v4, :cond_5

    .line 460
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodUid:Ljava/lang/Object;

    .line 461
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodWindowSequenceNumber:J

    .line 463
    :cond_5
    return-wide v2
.end method

.method private updateForPlaybackModeChange()Z
    .locals 7

    .line 487
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 488
    .local v0, "lastValidPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    if-nez v0, :cond_0

    .line 489
    const/4 v1, 0x1

    return v1

    .line 491
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->uid:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v1

    move v2, v1

    .line 493
    .local v2, "currentPeriodIndex":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->repeatMode:I

    iget-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->shuffleModeEnabled:Z

    .line 494
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getNextPeriodIndex(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;IZ)I

    move-result v1

    .line 496
    .local v1, "nextPeriodIndex":I
    :goto_1
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v3

    if-eqz v3, :cond_1

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-boolean v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isLastInTimelinePeriod:Z

    if-nez v3, :cond_1

    .line 498
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    goto :goto_1

    .line 501
    :cond_1
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v3

    .line 502
    .local v3, "nextMediaPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    const/4 v4, -0x1

    if-eq v1, v4, :cond_4

    if-nez v3, :cond_2

    .line 503
    goto :goto_2

    .line 505
    :cond_2
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->uid:Ljava/lang/Object;

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v4

    .line 506
    .local v4, "nextPeriodHolderPeriodIndex":I
    if-eq v4, v1, :cond_3

    .line 507
    goto :goto_2

    .line 509
    :cond_3
    move-object v0, v3

    .line 510
    move v2, v1

    .line 511
    .end local v1    # "nextPeriodIndex":I
    .end local v3    # "nextMediaPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .end local v4    # "nextPeriodHolderPeriodIndex":I
    goto :goto_0

    .line 514
    :cond_4
    :goto_2
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->removeAfter(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)Z

    move-result v1

    .line 517
    .local v1, "readingPeriodRemoved":Z
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getUpdatedMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v3

    iput-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    .line 520
    xor-int/lit8 v3, v1, 0x1

    return v3
.end method


# virtual methods
.method public advancePlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .locals 3

    .line 219
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 220
    return-object v1

    .line 222
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-ne v0, v2, :cond_1

    .line 223
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 225
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->release()V

    .line 226
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->length:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->length:I

    .line 227
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->length:I

    if-nez v0, :cond_2

    .line 228
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 229
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->uid:Ljava/lang/Object;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodUid:Ljava/lang/Object;

    .line 230
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodWindowSequenceNumber:J

    .line 232
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 233
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    return-object v0
.end method

.method public advanceReadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .locals 1

    .line 206
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 207
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 208
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    return-object v0
.end method

.method public clear(Z)V
    .locals 4
    .param p1, "keepFrontPeriodUid"    # Z

    .line 268
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 269
    .local v0, "front":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 270
    if-eqz p1, :cond_0

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->uid:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodUid:Ljava/lang/Object;

    .line 271
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodWindowSequenceNumber:J

    .line 272
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->removeAfter(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)Z

    .line 273
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->release()V

    goto :goto_1

    .line 274
    :cond_1
    if-nez p1, :cond_2

    .line 275
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodUid:Ljava/lang/Object;

    .line 277
    :cond_2
    :goto_1
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 278
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 279
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 280
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->length:I

    .line 281
    return-void
.end method

.method public enqueueNextMediaPeriodHolder([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .locals 9
    .param p1, "rendererCapabilities"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;
    .param p2, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p3, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .param p4, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p5, "info"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .param p6, "emptyTrackSelectorResult"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 150
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-nez v0, :cond_1

    .line 151
    iget-object v0, p5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-wide v0, p5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 152
    iget-wide v0, p5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    move-wide v2, v0

    goto :goto_0

    .line 153
    :cond_0
    const-wide/16 v0, 0x0

    move-wide v2, v0

    goto :goto_0

    .line 154
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getRendererOffset()J

    move-result-wide v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    add-long/2addr v0, v2

    iget-wide v2, p5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    sub-long/2addr v0, v2

    move-wide v2, v0

    :goto_0
    nop

    .line 155
    .local v2, "rendererPositionOffsetUs":J
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object v8, p6

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)V

    .line 164
    .local v0, "newPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-eqz v1, :cond_2

    .line 165
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->setNext(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)V

    goto :goto_1

    .line 167
    :cond_2
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 168
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 170
    :goto_1
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->oldFrontPeriodUid:Ljava/lang/Object;

    .line 171
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 172
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->length:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->length:I

    .line 173
    return-object v0
.end method

.method public getLoadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .locals 1

    .line 182
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    return-object v0
.end method

.method public getNextMediaPeriodInfo(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .locals 1
    .param p1, "rendererPositionUs"    # J
    .param p3, "playbackInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;

    .line 125
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-nez v0, :cond_0

    .line 126
    invoke-direct {p0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getFirstMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v0

    goto :goto_0

    .line 127
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    invoke-direct {p0, v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getFollowingMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v0

    .line 125
    :goto_0
    return-object v0
.end method

.method public getPlayingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .locals 1

    .line 191
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    return-object v0
.end method

.method public getReadingPeriod()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .locals 1

    .line 197
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    return-object v0
.end method

.method public getUpdatedMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .locals 12
    .param p1, "info"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    .line 356
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 357
    .local v1, "id":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->isLastInPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Z

    move-result v10

    .line 358
    .local v10, "isLastInPeriod":Z
    invoke-direct {p0, v1, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->isLastInTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Z)Z

    move-result v11

    .line 359
    .local v11, "isLastInTimeline":Z
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 361
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 362
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    iget v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getAdDurationUs(II)J

    move-result-wide v2

    move-wide v8, v2

    goto :goto_1

    .line 363
    :cond_0
    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v2, v4

    if-eqz v0, :cond_2

    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    const-wide/high16 v4, -0x8000000000000000L

    cmp-long v0, v2, v4

    if-nez v0, :cond_1

    goto :goto_0

    .line 365
    :cond_1
    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    move-wide v8, v2

    goto :goto_1

    .line 364
    :cond_2
    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getDurationUs()J

    move-result-wide v2

    move-wide v8, v2

    .line 365
    :goto_1
    nop

    .line 366
    .local v8, "durationUs":J
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    iget-wide v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    invoke-direct/range {v0 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;JJJJZZ)V

    return-object v0
.end method

.method public isLoading(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)Z
    .locals 1
    .param p1, "mediaPeriod"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 92
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    if-ne v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public reevaluateBuffer(J)V
    .locals 1
    .param p1, "rendererPositionUs"    # J

    .line 101
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-eqz v0, :cond_0

    .line 102
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->reevaluateBuffer(J)V

    .line 104
    :cond_0
    return-void
.end method

.method public removeAfter(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)Z
    .locals 3
    .param p1, "mediaPeriodHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 245
    const/4 v0, 0x1

    if-eqz p1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 246
    const/4 v1, 0x0

    .line 247
    .local v1, "removedReading":Z
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 248
    :goto_1
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 249
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object p1

    .line 250
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-ne p1, v2, :cond_1

    .line 251
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 252
    const/4 v1, 0x1

    .line 254
    :cond_1
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->release()V

    .line 255
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->length:I

    sub-int/2addr v2, v0

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->length:I

    goto :goto_1

    .line 257
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->setNext(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)V

    .line 258
    return v1
.end method

.method public resolveMediaPeriodIdForAds(Ljava/lang/Object;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .locals 6
    .param p1, "periodUid"    # Ljava/lang/Object;
    .param p2, "positionUs"    # J

    .line 386
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->resolvePeriodIndexToWindowSequenceNumber(Ljava/lang/Object;)J

    move-result-wide v4

    .line 387
    .local v4, "windowSequenceNumber":J
    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    .end local p1    # "periodUid":Ljava/lang/Object;
    .end local p2    # "positionUs":J
    .local v1, "periodUid":Ljava/lang/Object;
    .local v2, "positionUs":J
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->resolveMediaPeriodIdForAds(Ljava/lang/Object;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object p1

    return-object p1
.end method

.method public setTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 0
    .param p1, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 69
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 70
    return-void
.end method

.method public shouldLoadNextMediaPeriod()Z
    .locals 4

    .line 108
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-boolean v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->isFinal:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 110
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->isFullyBuffered()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->loading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->length:I

    const/16 v1, 0x64

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 108
    :goto_1
    return v0
.end method

.method public updateQueuedPeriods(JJ)Z
    .locals 11
    .param p1, "rendererPositionUs"    # J
    .param p3, "maxRendererReadPositionUs"    # J

    .line 299
    const/4 v0, 0x0

    .line 300
    .local v0, "previousPeriodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->playing:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 301
    .local v1, "periodHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    :goto_0
    const/4 v2, 0x1

    if-eqz v1, :cond_8

    .line 302
    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    .line 306
    .local v3, "oldPeriodInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    if-nez v0, :cond_0

    .line 310
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getUpdatedMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v4

    .local v4, "newPeriodInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    goto :goto_1

    .line 312
    .end local v4    # "newPeriodInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    :cond_0
    invoke-direct {p0, v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->getFollowingMediaPeriodInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v4

    .line 313
    .restart local v4    # "newPeriodInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    if-nez v4, :cond_1

    .line 315
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->removeAfter(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)Z

    move-result v5

    xor-int/2addr v2, v5

    return v2

    .line 317
    :cond_1
    invoke-direct {p0, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->canKeepMediaPeriodHolder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 319
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->removeAfter(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)Z

    move-result v5

    xor-int/2addr v2, v5

    return v2

    .line 324
    :cond_2
    :goto_1
    iget-wide v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->contentPositionUs:J

    invoke-virtual {v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->copyWithContentPositionUs(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v5

    iput-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    .line 326
    iget-wide v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    iget-wide v7, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    invoke-direct {p0, v5, v6, v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->areDurationsCompatible(JJ)Z

    move-result v5

    if-nez v5, :cond_7

    .line 330
    iget-wide v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v5, v5, v7

    if-nez v5, :cond_3

    .line 331
    const-wide v5, 0x7fffffffffffffffL

    goto :goto_2

    .line 332
    :cond_3
    iget-wide v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    invoke-virtual {v1, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->toRendererTime(J)J

    move-result-wide v5

    :goto_2
    nop

    .line 333
    .local v5, "newDurationInRendererTime":J
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->reading:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    const/4 v8, 0x0

    if-ne v1, v7, :cond_5

    const-wide/high16 v9, -0x8000000000000000L

    cmp-long v7, p3, v9

    if-eqz v7, :cond_4

    cmp-long v7, p3, v5

    if-ltz v7, :cond_5

    :cond_4
    move v7, v2

    goto :goto_3

    :cond_5
    move v7, v8

    .line 337
    .local v7, "isReadingAndReadBeyondNewDuration":Z
    :goto_3
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->removeAfter(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)Z

    move-result v9

    .line 338
    .local v9, "readingPeriodRemoved":Z
    if-nez v9, :cond_6

    if-nez v7, :cond_6

    goto :goto_4

    :cond_6
    move v2, v8

    :goto_4
    return v2

    .line 341
    .end local v5    # "newDurationInRendererTime":J
    .end local v7    # "isReadingAndReadBeyondNewDuration":Z
    .end local v9    # "readingPeriodRemoved":Z
    :cond_7
    move-object v0, v1

    .line 342
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    move-result-object v1

    .line 343
    .end local v3    # "oldPeriodInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .end local v4    # "newPeriodInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    goto :goto_0

    .line 344
    :cond_8
    return v2
.end method

.method public updateRepeatMode(I)Z
    .locals 1
    .param p1, "repeatMode"    # I

    .line 77
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->repeatMode:I

    .line 78
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->updateForPlaybackModeChange()Z

    move-result v0

    return v0
.end method

.method public updateShuffleModeEnabled(Z)Z
    .locals 1
    .param p1, "shuffleModeEnabled"    # Z

    .line 86
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->shuffleModeEnabled:Z

    .line 87
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodQueue;->updateForPlaybackModeChange()Z

    move-result v0

    return v0
.end method
