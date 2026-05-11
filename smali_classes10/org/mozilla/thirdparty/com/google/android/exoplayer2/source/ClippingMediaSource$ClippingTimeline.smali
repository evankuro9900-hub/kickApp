.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$ClippingTimeline;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ForwardingTimeline;
.source "ClippingMediaSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ClippingTimeline"
.end annotation


# instance fields
.field private final durationUs:J

.field private final endUs:J

.field private final isDynamic:Z

.field private final startUs:J


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;JJ)V
    .locals 17
    .param p1, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .param p2, "startUs"    # J
    .param p4, "endUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$IllegalClippingException;
        }
    .end annotation

    .line 316
    move-object/from16 v0, p0

    move-wide/from16 v1, p4

    invoke-direct/range {p0 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ForwardingTimeline;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    .line 317
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodCount()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v3, v5, :cond_9

    .line 320
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-direct {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;-><init>()V

    move-object/from16 v6, p1

    invoke-virtual {v6, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v3

    .line 321
    .local v3, "window":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    const-wide/16 v7, 0x0

    move-wide/from16 v9, p2

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    .line 322
    .end local p2    # "startUs":J
    .local v9, "startUs":J
    const-wide/high16 v11, -0x8000000000000000L

    cmp-long v11, v1, v11

    if-nez v11, :cond_0

    iget-wide v11, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->durationUs:J

    goto :goto_0

    :cond_0
    invoke-static {v7, v8, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    .line 323
    .local v11, "resolvedEndUs":J
    :goto_0
    iget-wide v13, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->durationUs:J

    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v13, v13, v15

    if-eqz v13, :cond_5

    .line 324
    iget-wide v13, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->durationUs:J

    cmp-long v13, v11, v13

    if-lez v13, :cond_1

    .line 325
    iget-wide v11, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->durationUs:J

    .line 327
    :cond_1
    cmp-long v7, v9, v7

    if-eqz v7, :cond_3

    iget-boolean v7, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->isSeekable:Z

    if-eqz v7, :cond_2

    goto :goto_1

    .line 328
    :cond_2
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$IllegalClippingException;

    invoke-direct {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$IllegalClippingException;-><init>(I)V

    throw v4

    .line 330
    :cond_3
    :goto_1
    cmp-long v7, v9, v11

    if-gtz v7, :cond_4

    goto :goto_2

    .line 331
    :cond_4
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$IllegalClippingException;

    const/4 v5, 0x2

    invoke-direct {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$IllegalClippingException;-><init>(I)V

    throw v4

    .line 334
    :cond_5
    :goto_2
    iput-wide v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$ClippingTimeline;->startUs:J

    .line 335
    iput-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$ClippingTimeline;->endUs:J

    .line 336
    cmp-long v7, v11, v15

    if-nez v7, :cond_6

    move-wide v7, v15

    goto :goto_3

    :cond_6
    sub-long v7, v11, v9

    :goto_3
    iput-wide v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$ClippingTimeline;->durationUs:J

    .line 337
    iget-boolean v7, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->isDynamic:Z

    if-eqz v7, :cond_8

    cmp-long v7, v11, v15

    if-eqz v7, :cond_7

    iget-wide v7, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->durationUs:J

    cmp-long v7, v7, v15

    if-eqz v7, :cond_8

    iget-wide v7, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->durationUs:J

    cmp-long v7, v11, v7

    if-nez v7, :cond_8

    :cond_7
    move v4, v5

    :cond_8
    iput-boolean v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$ClippingTimeline;->isDynamic:Z

    .line 341
    return-void

    .line 318
    .end local v3    # "window":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .end local v9    # "startUs":J
    .end local v11    # "resolvedEndUs":J
    .restart local p2    # "startUs":J
    :cond_9
    move-object/from16 v6, p1

    move-wide/from16 v9, p2

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$IllegalClippingException;

    invoke-direct {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$IllegalClippingException;-><init>(I)V

    throw v3
.end method


# virtual methods
.method public getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .locals 12
    .param p1, "periodIndex"    # I
    .param p2, "period"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .param p3, "setIds"    # Z

    .line 367
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$ClippingTimeline;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 368
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getPositionInWindowUs()J

    move-result-wide v0

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$ClippingTimeline;->startUs:J

    sub-long v10, v0, v2

    .line 370
    .local v10, "positionInClippedWindowUs":J
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$ClippingTimeline;->durationUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$ClippingTimeline;->durationUs:J

    sub-long v2, v0, v10

    :goto_0
    move-wide v8, v2

    .line 371
    .local v8, "periodDurationUs":J
    iget-object v5, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->id:Ljava/lang/Object;

    iget-object v6, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->uid:Ljava/lang/Object;

    const/4 v7, 0x0

    move-object v4, p2

    .end local p2    # "period":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .local v4, "period":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    invoke-virtual/range {v4 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->set(Ljava/lang/Object;Ljava/lang/Object;IJJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object p2

    return-object p2
.end method

.method public getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .locals 6
    .param p1, "windowIndex"    # I
    .param p2, "window"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .param p3, "defaultPositionProjectionUs"    # J

    .line 345
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$ClippingTimeline;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, p2, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    .line 346
    iget-wide v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->positionInFirstPeriodUs:J

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$ClippingTimeline;->startUs:J

    add-long/2addr v0, v2

    iput-wide v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->positionInFirstPeriodUs:J

    .line 347
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$ClippingTimeline;->durationUs:J

    iput-wide v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->durationUs:J

    .line 348
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$ClippingTimeline;->isDynamic:Z

    iput-boolean v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->isDynamic:Z

    .line 349
    iget-wide v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->defaultPositionUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 350
    iget-wide v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->defaultPositionUs:J

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$ClippingTimeline;->startUs:J

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->defaultPositionUs:J

    .line 351
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$ClippingTimeline;->endUs:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-wide v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->defaultPositionUs:J

    goto :goto_0

    .line 352
    :cond_0
    iget-wide v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->defaultPositionUs:J

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$ClippingTimeline;->endUs:J

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    :goto_0
    iput-wide v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->defaultPositionUs:J

    .line 353
    iget-wide v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->defaultPositionUs:J

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$ClippingTimeline;->startUs:J

    sub-long/2addr v0, v4

    iput-wide v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->defaultPositionUs:J

    .line 355
    :cond_1
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaSource$ClippingTimeline;->startUs:J

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v0

    .line 356
    .local v0, "startMs":J
    iget-wide v4, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->presentationStartTimeMs:J

    cmp-long v4, v4, v2

    if-eqz v4, :cond_2

    .line 357
    iget-wide v4, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->presentationStartTimeMs:J

    add-long/2addr v4, v0

    iput-wide v4, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->presentationStartTimeMs:J

    .line 359
    :cond_2
    iget-wide v4, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->windowStartTimeMs:J

    cmp-long v2, v4, v2

    if-eqz v2, :cond_3

    .line 360
    iget-wide v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->windowStartTimeMs:J

    add-long/2addr v2, v0

    iput-wide v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->windowStartTimeMs:J

    .line 362
    :cond_3
    return-object p2
.end method
