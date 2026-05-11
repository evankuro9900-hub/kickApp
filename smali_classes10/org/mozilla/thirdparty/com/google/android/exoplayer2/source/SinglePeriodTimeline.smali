.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
.source "SinglePeriodTimeline.java"


# static fields
.field private static final UID:Ljava/lang/Object;


# instance fields
.field private final isDynamic:Z

.field private final isLive:Z

.field private final isSeekable:Z

.field private final manifest:Ljava/lang/Object;

.field private final periodDurationUs:J

.field private final presentationStartTimeMs:J

.field private final tag:Ljava/lang/Object;

.field private final windowDefaultStartPositionUs:J

.field private final windowDurationUs:J

.field private final windowPositionInPeriodUs:J

.field private final windowStartTimeMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->UID:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(JJJJJJZZZLjava/lang/Object;Ljava/lang/Object;)V
    .locals 16
    .param p1, "presentationStartTimeMs"    # J
    .param p3, "windowStartTimeMs"    # J
    .param p5, "periodDurationUs"    # J
    .param p7, "windowDurationUs"    # J
    .param p9, "windowPositionInPeriodUs"    # J
    .param p11, "windowDefaultStartPositionUs"    # J
    .param p13, "isSeekable"    # Z
    .param p14, "isDynamic"    # Z
    .param p15, "isLive"    # Z
    .param p16, "manifest"    # Ljava/lang/Object;
    .param p17, "tag"    # Ljava/lang/Object;

    .line 154
    move-object/from16 v0, p0

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;-><init>()V

    .line 155
    move-wide/from16 v1, p1

    iput-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->presentationStartTimeMs:J

    .line 156
    move-wide/from16 v3, p3

    iput-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowStartTimeMs:J

    .line 157
    move-wide/from16 v5, p5

    iput-wide v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->periodDurationUs:J

    .line 158
    move-wide/from16 v7, p7

    iput-wide v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowDurationUs:J

    .line 159
    move-wide/from16 v9, p9

    iput-wide v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowPositionInPeriodUs:J

    .line 160
    move-wide/from16 v11, p11

    iput-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowDefaultStartPositionUs:J

    .line 161
    move/from16 v13, p13

    iput-boolean v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->isSeekable:Z

    .line 162
    move/from16 v14, p14

    iput-boolean v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->isDynamic:Z

    .line 163
    move/from16 v15, p15

    iput-boolean v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->isLive:Z

    .line 164
    move-object/from16 v1, p16

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->manifest:Ljava/lang/Object;

    .line 165
    move-object/from16 v2, p17

    iput-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->tag:Ljava/lang/Object;

    .line 166
    return-void
.end method

.method public constructor <init>(JJJJZZZLjava/lang/Object;Ljava/lang/Object;)V
    .locals 18
    .param p1, "periodDurationUs"    # J
    .param p3, "windowDurationUs"    # J
    .param p5, "windowPositionInPeriodUs"    # J
    .param p7, "windowDefaultStartPositionUs"    # J
    .param p9, "isSeekable"    # Z
    .param p10, "isDynamic"    # Z
    .param p11, "isLive"    # Z
    .param p12, "manifest"    # Ljava/lang/Object;
    .param p13, "tag"    # Ljava/lang/Object;

    .line 110
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    move-object/from16 v0, p0

    move-wide/from16 v5, p1

    move-wide/from16 v7, p3

    move-wide/from16 v9, p5

    move-wide/from16 v11, p7

    move/from16 v13, p9

    move/from16 v14, p10

    move/from16 v15, p11

    move-object/from16 v16, p12

    move-object/from16 v17, p13

    invoke-direct/range {v0 .. v17}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;-><init>(JJJJJJZZZLjava/lang/Object;Ljava/lang/Object;)V

    .line 122
    return-void
.end method

.method public constructor <init>(JZZZ)V
    .locals 8
    .param p1, "durationUs"    # J
    .param p3, "isSeekable"    # Z
    .param p4, "isDynamic"    # Z
    .param p5, "isLive"    # Z

    .line 52
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-wide v1, p1

    move v3, p3

    move v4, p4

    move v5, p5

    .end local p1    # "durationUs":J
    .end local p3    # "isSeekable":Z
    .end local p4    # "isDynamic":Z
    .end local p5    # "isLive":Z
    .local v1, "durationUs":J
    .local v3, "isSeekable":Z
    .local v4, "isDynamic":Z
    .local v5, "isLive":Z
    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;-><init>(JZZZLjava/lang/Object;Ljava/lang/Object;)V

    .line 53
    return-void
.end method

.method public constructor <init>(JZZZLjava/lang/Object;Ljava/lang/Object;)V
    .locals 14
    .param p1, "durationUs"    # J
    .param p3, "isSeekable"    # Z
    .param p4, "isDynamic"    # Z
    .param p5, "isLive"    # Z
    .param p6, "manifest"    # Ljava/lang/Object;
    .param p7, "tag"    # Ljava/lang/Object;

    .line 72
    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    move-wide v3, p1

    move-object v0, p0

    move-wide v1, p1

    move/from16 v9, p3

    move/from16 v10, p4

    move/from16 v11, p5

    move-object/from16 v12, p6

    move-object/from16 v13, p7

    invoke-direct/range {v0 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;-><init>(JJJJZZZLjava/lang/Object;Ljava/lang/Object;)V

    .line 82
    return-void
.end method


# virtual methods
.method public getIndexOfPeriod(Ljava/lang/Object;)I
    .locals 1
    .param p1, "uid"    # Ljava/lang/Object;

    .line 219
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->UID:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

.method public getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .locals 9
    .param p1, "periodIndex"    # I
    .param p2, "period"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .param p3, "setIds"    # Z

    .line 212
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkIndex(III)I

    .line 213
    if-eqz p3, :cond_0

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->UID:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move-object v3, v0

    .line 214
    .local v3, "uid":Ljava/lang/Object;
    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->periodDurationUs:J

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowPositionInPeriodUs:J

    neg-long v7, v0

    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object v1, p2

    .end local p2    # "period":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .local v1, "period":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    invoke-virtual/range {v1 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->set(Ljava/lang/Object;Ljava/lang/Object;IJJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object p2

    return-object p2
.end method

.method public getPeriodCount()I
    .locals 1

    .line 207
    const/4 v0, 0x1

    return v0
.end method

.method public getUidOfPeriod(I)Ljava/lang/Object;
    .locals 2
    .param p1, "periodIndex"    # I

    .line 224
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkIndex(III)I

    .line 225
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->UID:Ljava/lang/Object;

    return-object v0
.end method

.method public getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .locals 23
    .param p1, "windowIndex"    # I
    .param p2, "window"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .param p3, "defaultPositionProjectionUs"    # J

    .line 175
    move-object/from16 v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x1

    move/from16 v3, p1

    invoke-static {v3, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkIndex(III)I

    .line 176
    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowDefaultStartPositionUs:J

    .line 177
    .local v1, "windowDefaultStartPositionUs":J
    iget-boolean v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->isDynamic:Z

    if-eqz v4, :cond_2

    const-wide/16 v4, 0x0

    cmp-long v4, p3, v4

    if-eqz v4, :cond_2

    .line 178
    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowDurationUs:J

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v4, v6

    if-nez v4, :cond_0

    .line 180
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    move-wide v15, v1

    goto :goto_0

    .line 182
    :cond_0
    add-long v1, v1, p3

    .line 183
    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowDurationUs:J

    cmp-long v4, v1, v4

    if-lez v4, :cond_1

    .line 185
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    move-wide v15, v1

    goto :goto_0

    .line 183
    :cond_1
    move-wide v15, v1

    goto :goto_0

    .line 189
    :cond_2
    move-wide v15, v1

    .end local v1    # "windowDefaultStartPositionUs":J
    .local v15, "windowDefaultStartPositionUs":J
    :goto_0
    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->SINGLE_WINDOW_UID:Ljava/lang/Object;

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->tag:Ljava/lang/Object;

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->manifest:Ljava/lang/Object;

    iget-wide v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->presentationStartTimeMs:J

    iget-wide v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowStartTimeMs:J

    iget-boolean v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->isSeekable:Z

    iget-boolean v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->isDynamic:Z

    iget-boolean v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->isLive:Z

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowDurationUs:J

    const/16 v20, 0x0

    move-wide/from16 v17, v1

    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SinglePeriodTimeline;->windowPositionInPeriodUs:J

    const/16 v19, 0x0

    move-object/from16 v4, p2

    move-wide/from16 v21, v1

    invoke-virtual/range {v4 .. v22}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->set(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;JJZZZJJIIJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v1

    return-object v1
.end method

.method public getWindowCount()I
    .locals 1

    .line 170
    const/4 v0, 0x1

    return v0
.end method
