.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
.super Ljava/lang/Object;
.source "Timeline.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    }
.end annotation


# static fields
.field public static final EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 540
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$1;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$1;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFirstWindowIndex(Z)I
    .locals 1
    .param p1, "shuffleModeEnabled"    # Z

    .line 657
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public abstract getIndexOfPeriod(Ljava/lang/Object;)I
.end method

.method public getLastWindowIndex(Z)I
    .locals 1
    .param p1, "shuffleModeEnabled"    # Z

    .line 645
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    return v0
.end method

.method public final getNextPeriodIndex(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;IZ)I
    .locals 3
    .param p1, "periodIndex"    # I
    .param p2, "period"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .param p3, "window"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .param p4, "repeatMode"    # I
    .param p5, "shuffleModeEnabled"    # Z

    .line 707
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v0

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    .line 708
    .local v0, "windowIndex":I
    invoke-virtual {p0, v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v1

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->lastPeriodIndex:I

    if-ne v1, p1, :cond_1

    .line 709
    invoke-virtual {p0, v0, p4, p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getNextWindowIndex(IIZ)I

    move-result v1

    .line 710
    .local v1, "nextWindowIndex":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    .line 711
    return v2

    .line 713
    :cond_0
    invoke-virtual {p0, v1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v2

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->firstPeriodIndex:I

    return v2

    .line 715
    .end local v1    # "nextWindowIndex":I
    :cond_1
    add-int/lit8 v1, p1, 0x1

    return v1
.end method

.method public getNextWindowIndex(IIZ)I
    .locals 1
    .param p1, "windowIndex"    # I
    .param p2, "repeatMode"    # I
    .param p3, "shuffleModeEnabled"    # Z

    .line 597
    packed-switch p2, :pswitch_data_0

    .line 607
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 604
    :pswitch_0
    invoke-virtual {p0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getLastWindowIndex(Z)I

    move-result v0

    if-ne p1, v0, :cond_0

    .line 605
    invoke-virtual {p0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getFirstWindowIndex(Z)I

    move-result v0

    goto :goto_0

    :cond_0
    add-int/lit8 v0, p1, 0x1

    .line 604
    :goto_0
    return v0

    .line 602
    :pswitch_1
    return p1

    .line 599
    :pswitch_2
    invoke-virtual {p0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getLastWindowIndex(Z)I

    move-result v0

    if-ne p1, v0, :cond_1

    const/4 v0, -0x1

    goto :goto_1

    .line 600
    :cond_1
    add-int/lit8 v0, p1, 0x1

    .line 599
    :goto_1
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .locals 1
    .param p1, "periodIndex"    # I
    .param p2, "period"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 806
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v0

    return-object v0
.end method

.method public abstract getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
.end method

.method public getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .locals 2
    .param p1, "periodUid"    # Ljava/lang/Object;
    .param p2, "period"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 794
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, p2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v0

    return-object v0
.end method

.method public abstract getPeriodCount()I
.end method

.method public final getPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;IJ)Landroid/util/Pair;
    .locals 8
    .param p1, "window"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .param p2, "period"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .param p3, "windowIndex"    # I
    .param p4, "windowPositionUs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;",
            "IJ)",
            "Landroid/util/Pair<",
            "Ljava/lang/Object;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 741
    nop

    .line 742
    const-wide/16 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    .end local p1    # "window":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .end local p2    # "period":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .end local p3    # "windowIndex":I
    .end local p4    # "windowPositionUs":J
    .local v1, "window":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .local v2, "period":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .local v3, "windowIndex":I
    .local v4, "windowPositionUs":J
    invoke-virtual/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;IJJ)Landroid/util/Pair;

    move-result-object p1

    .line 741
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/Pair;

    return-object p1
.end method

.method public final getPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;IJJ)Landroid/util/Pair;
    .locals 17
    .param p1, "window"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .param p2, "period"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .param p3, "windowIndex"    # I
    .param p4, "windowPositionUs"    # J
    .param p6, "defaultPositionProjectionUs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;",
            "IJJ)",
            "Landroid/util/Pair<",
            "Ljava/lang/Object;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 767
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    const/4 v4, 0x0

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v5

    invoke-static {v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkIndex(III)I

    .line 768
    move-wide/from16 v4, p6

    invoke-virtual {v0, v3, v1, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    .line 769
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v8, p4, v6

    if-nez v8, :cond_0

    .line 770
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->getDefaultPositionUs()J

    move-result-wide v8

    .line 771
    .end local p4    # "windowPositionUs":J
    .local v8, "windowPositionUs":J
    cmp-long v10, v8, v6

    if-nez v10, :cond_1

    .line 772
    const/4 v6, 0x0

    return-object v6

    .line 769
    .end local v8    # "windowPositionUs":J
    .restart local p4    # "windowPositionUs":J
    :cond_0
    move-wide/from16 v8, p4

    .line 775
    .end local p4    # "windowPositionUs":J
    .restart local v8    # "windowPositionUs":J
    :cond_1
    iget v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->firstPeriodIndex:I

    .line 776
    .local v10, "periodIndex":I
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->getPositionInFirstPeriodUs()J

    move-result-wide v11

    add-long/2addr v11, v8

    .line 777
    .local v11, "periodPositionUs":J
    const/4 v13, 0x1

    invoke-virtual {v0, v10, v2, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v14

    invoke-virtual {v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getDurationUs()J

    move-result-wide v14

    .line 778
    .local v14, "periodDurationUs":J
    :goto_0
    cmp-long v16, v14, v6

    if-eqz v16, :cond_2

    cmp-long v16, v11, v14

    if-ltz v16, :cond_2

    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->lastPeriodIndex:I

    if-ge v10, v6, :cond_2

    .line 780
    sub-long/2addr v11, v14

    .line 781
    add-int/lit8 v10, v10, 0x1

    invoke-virtual {v0, v10, v2, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v6

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getDurationUs()J

    move-result-wide v14

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_0

    .line 783
    :cond_2
    iget-object v6, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->uid:Ljava/lang/Object;

    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v6

    return-object v6
.end method

.method public getPreviousWindowIndex(IIZ)I
    .locals 1
    .param p1, "windowIndex"    # I
    .param p2, "repeatMode"    # I
    .param p3, "shuffleModeEnabled"    # Z

    .line 622
    packed-switch p2, :pswitch_data_0

    .line 632
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 629
    :pswitch_0
    invoke-virtual {p0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getFirstWindowIndex(Z)I

    move-result v0

    if-ne p1, v0, :cond_0

    .line 630
    invoke-virtual {p0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getLastWindowIndex(Z)I

    move-result v0

    goto :goto_0

    :cond_0
    add-int/lit8 v0, p1, -0x1

    .line 629
    :goto_0
    return v0

    .line 627
    :pswitch_1
    return p1

    .line 624
    :pswitch_2
    invoke-virtual {p0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getFirstWindowIndex(Z)I

    move-result v0

    if-ne p1, v0, :cond_1

    const/4 v0, -0x1

    goto :goto_1

    .line 625
    :cond_1
    add-int/lit8 v0, p1, -0x1

    .line 624
    :goto_1
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public abstract getUidOfPeriod(I)Ljava/lang/Object;
.end method

.method public final getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .locals 2
    .param p1, "windowIndex"    # I
    .param p2, "window"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    .line 668
    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v0

    return-object v0
.end method

.method public abstract getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
.end method

.method public final getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .locals 2
    .param p1, "windowIndex"    # I
    .param p2, "window"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .param p3, "setTag"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 674
    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v0

    return-object v0
.end method

.method public abstract getWindowCount()I
.end method

.method public final isEmpty()Z
    .locals 1

    .line 578
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final isLastPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;IZ)Z
    .locals 2
    .param p1, "periodIndex"    # I
    .param p2, "period"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .param p3, "window"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .param p4, "repeatMode"    # I
    .param p5, "shuffleModeEnabled"    # Z

    .line 731
    invoke-virtual/range {p0 .. p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getNextPeriodIndex(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;IZ)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
