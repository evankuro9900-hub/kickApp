.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;
.source "MaskingMediaSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$DummyTimeline;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private hasStartedPreparing:Z

.field private isPrepared:Z

.field private final mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

.field private final period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

.field private timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;

.field private unpreparedMaskingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

.field private unpreparedMaskingMediaPeriodEventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

.field private final useLazyPreparation:Z

.field private final window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Z)V
    .locals 1
    .param p1, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p2, "useLazyPreparation"    # Z

    .line 55
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;-><init>()V

    .line 56
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 57
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->useLazyPreparation:Z

    .line 58
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    .line 59
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 60
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;->createWithDummyTimeline(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;

    .line 61
    return-void
.end method

.method private getExternalPeriodUid(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "internalPeriodUid"    # Ljava/lang/Object;

    .line 202
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 203
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;->DUMMY_EXTERNAL_PERIOD_UID:Ljava/lang/Object;

    goto :goto_0

    .line 204
    :cond_0
    move-object v0, p1

    .line 202
    :goto_0
    return-object v0
.end method

.method private getInternalPeriodUid(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "externalPeriodUid"    # Ljava/lang/Object;

    .line 196
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;->DUMMY_EXTERNAL_PERIOD_UID:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 197
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    .line 198
    :cond_0
    move-object v0, p1

    .line 196
    :goto_0
    return-object v0
.end method


# virtual methods
.method public createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;
    .locals 6
    .param p1, "id"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p2, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .param p3, "startPositionUs"    # J

    .line 93
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    .end local p1    # "id":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .end local p2    # "allocator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .end local p3    # "startPositionUs":J
    .local v2, "id":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .local v3, "allocator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .local v4, "startPositionUs":J
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)V

    .line 95
    .local v0, "mediaPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;
    iget-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->isPrepared:Z

    if-eqz p1, :cond_0

    .line 96
    iget-object p1, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->getInternalPeriodUid(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->copyWithPeriodUid(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object p1

    .line 97
    .local p1, "idInSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V

    .line 98
    .end local p1    # "idInSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    goto :goto_0

    .line 102
    :cond_0
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->unpreparedMaskingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

    .line 103
    nop

    .line 104
    const/4 p1, 0x0

    const-wide/16 p2, 0x0

    invoke-virtual {p0, p1, v2, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->createEventDispatcher(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->unpreparedMaskingMediaPeriodEventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    .line 105
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->unpreparedMaskingMediaPeriodEventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->mediaPeriodCreated()V

    .line 106
    iget-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->hasStartedPreparing:Z

    if-nez p1, :cond_1

    .line 107
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->hasStartedPreparing:Z

    .line 108
    const/4 p1, 0x0

    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->prepareChildSource(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V

    .line 111
    :cond_1
    :goto_0
    return-object v0
.end method

.method public bridge synthetic createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    .locals 0

    .line 34
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic getMediaPeriodIdForChildMediaPeriodId(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .locals 0

    .line 34
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->getMediaPeriodIdForChildMediaPeriodId(Ljava/lang/Void;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object p1

    return-object p1
.end method

.method protected getMediaPeriodIdForChildMediaPeriodId(Ljava/lang/Void;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .locals 1
    .param p1, "id"    # Ljava/lang/Void;
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 184
    iget-object v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->getExternalPeriodUid(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->copyWithPeriodUid(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object v0

    return-object v0
.end method

.method public getTag()Ljava/lang/Object;
    .locals 1

    .line 80
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->getTag()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .locals 1

    .line 65
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;

    return-object v0
.end method

.method public maybeThrowSourceInfoRefreshError()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    return-void
.end method

.method protected bridge synthetic onChildSourceInfoRefreshed(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 0

    .line 34
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->onChildSourceInfoRefreshed(Ljava/lang/Void;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    return-void
.end method

.method protected onChildSourceInfoRefreshed(Ljava/lang/Void;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 10
    .param p1, "id"    # Ljava/lang/Void;
    .param p2, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p3, "newTimeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 134
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->isPrepared:Z

    if-eqz v0, :cond_0

    .line 135
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;

    invoke-virtual {v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;->cloneWithUpdatedTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;

    move-object v4, p3

    goto :goto_1

    .line 136
    :cond_0
    invoke-virtual {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 137
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->SINGLE_WINDOW_UID:Ljava/lang/Object;

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;->DUMMY_EXTERNAL_PERIOD_UID:Ljava/lang/Object;

    .line 138
    invoke-static {p3, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;->createWithRealTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Ljava/lang/Object;Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;

    move-object v4, p3

    goto :goto_1

    .line 153
    :cond_1
    const/4 v0, 0x0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {p3, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    .line 154
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->getDefaultPositionUs()J

    move-result-wide v0

    .line 155
    .local v0, "windowStartPositionUs":J
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->unpreparedMaskingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

    if-eqz v2, :cond_2

    .line 156
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->unpreparedMaskingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->getPreparePositionUs()J

    move-result-wide v2

    .line 157
    .local v2, "periodPreparePositionUs":J
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-eqz v4, :cond_2

    .line 158
    move-wide v0, v2

    move-wide v8, v0

    goto :goto_0

    .line 161
    .end local v2    # "periodPreparePositionUs":J
    :cond_2
    move-wide v8, v0

    .end local v0    # "windowStartPositionUs":J
    .local v8, "windowStartPositionUs":J
    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->uid:Ljava/lang/Object;

    .line 162
    .local v0, "windowUid":Ljava/lang/Object;
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 163
    const/4 v7, 0x0

    move-object v4, p3

    .end local p3    # "newTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .local v4, "newTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    invoke-virtual/range {v4 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;IJ)Landroid/util/Pair;

    move-result-object p3

    .line 165
    .local p3, "periodPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    iget-object v1, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 166
    .local v1, "periodUid":Ljava/lang/Object;
    iget-object v2, p3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 167
    .local v2, "periodPositionUs":J
    invoke-static {v4, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;->createWithRealTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Ljava/lang/Object;Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;

    move-result-object v5

    iput-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;

    .line 168
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->unpreparedMaskingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

    if-eqz v5, :cond_3

    .line 169
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->unpreparedMaskingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

    .line 170
    .local v5, "maskingPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;
    invoke-virtual {v5, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->overridePreparePositionUs(J)V

    .line 171
    iget-object v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    .line 172
    invoke-direct {p0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->getInternalPeriodUid(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->copyWithPeriodUid(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object v6

    .line 173
    .local v6, "idInSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    invoke-virtual {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V

    .line 176
    .end local v0    # "windowUid":Ljava/lang/Object;
    .end local v1    # "periodUid":Ljava/lang/Object;
    .end local v2    # "periodPositionUs":J
    .end local v5    # "maskingPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;
    .end local v6    # "idInSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .end local v8    # "windowStartPositionUs":J
    .end local p3    # "periodPosition":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Long;>;"
    :cond_3
    :goto_1
    const/4 p3, 0x1

    iput-boolean p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->isPrepared:Z

    .line 177
    iget-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource$MaskingTimeline;

    invoke-virtual {p0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->refreshSourceInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    .line 178
    return-void
.end method

.method public prepareSourceInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V
    .locals 2
    .param p1, "mediaTransferListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    .line 70
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->prepareSourceInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 71
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->useLazyPreparation:Z

    if-nez v0, :cond_0

    .line 72
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->hasStartedPreparing:Z

    .line 73
    const/4 v0, 0x0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->prepareChildSource(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V

    .line 75
    :cond_0
    return-void
.end method

.method public releasePeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 1
    .param p1, "mediaPeriod"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 116
    move-object v0, p1

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->releasePeriod()V

    .line 117
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->unpreparedMaskingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

    if-ne p1, v0, :cond_0

    .line 118
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->unpreparedMaskingMediaPeriodEventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->mediaPeriodReleased()V

    .line 119
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->unpreparedMaskingMediaPeriodEventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    .line 120
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->unpreparedMaskingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

    .line 122
    :cond_0
    return-void
.end method

.method public releaseSourceInternal()V
    .locals 1

    .line 126
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->isPrepared:Z

    .line 127
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->hasStartedPreparing:Z

    .line 128
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->releaseSourceInternal()V

    .line 129
    return-void
.end method

.method protected shouldDispatchCreateOrReleaseEvent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Z
    .locals 1
    .param p1, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 191
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->unpreparedMaskingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->unpreparedMaskingMediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 192
    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 191
    :goto_1
    return v0
.end method
