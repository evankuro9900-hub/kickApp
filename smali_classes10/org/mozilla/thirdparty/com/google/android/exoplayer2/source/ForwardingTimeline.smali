.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ForwardingTimeline;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
.source "ForwardingTimeline.java"


# instance fields
.field protected final timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 0
    .param p1, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 28
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;-><init>()V

    .line 29
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ForwardingTimeline;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 30
    return-void
.end method


# virtual methods
.method public getFirstWindowIndex(Z)I
    .locals 1
    .param p1, "shuffleModeEnabled"    # Z

    .line 56
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ForwardingTimeline;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getFirstWindowIndex(Z)I

    move-result v0

    return v0
.end method

.method public getIndexOfPeriod(Ljava/lang/Object;)I
    .locals 1
    .param p1, "uid"    # Ljava/lang/Object;

    .line 76
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ForwardingTimeline;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public getLastWindowIndex(Z)I
    .locals 1
    .param p1, "shuffleModeEnabled"    # Z

    .line 51
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ForwardingTimeline;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getLastWindowIndex(Z)I

    move-result v0

    return v0
.end method

.method public getNextWindowIndex(IIZ)I
    .locals 1
    .param p1, "windowIndex"    # I
    .param p2, "repeatMode"    # I
    .param p3, "shuffleModeEnabled"    # Z

    .line 40
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ForwardingTimeline;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getNextWindowIndex(IIZ)I

    move-result v0

    return v0
.end method

.method public getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .locals 1
    .param p1, "periodIndex"    # I
    .param p2, "period"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .param p3, "setIds"    # Z

    .line 71
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ForwardingTimeline;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v0

    return-object v0
.end method

.method public getPeriodCount()I
    .locals 1

    .line 66
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ForwardingTimeline;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodCount()I

    move-result v0

    return v0
.end method

.method public getPreviousWindowIndex(IIZ)I
    .locals 1
    .param p1, "windowIndex"    # I
    .param p2, "repeatMode"    # I
    .param p3, "shuffleModeEnabled"    # Z

    .line 46
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ForwardingTimeline;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPreviousWindowIndex(IIZ)I

    move-result v0

    return v0
.end method

.method public getUidOfPeriod(I)Ljava/lang/Object;
    .locals 1
    .param p1, "periodIndex"    # I

    .line 81
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ForwardingTimeline;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getUidOfPeriod(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .locals 1
    .param p1, "windowIndex"    # I
    .param p2, "window"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .param p3, "defaultPositionProjectionUs"    # J

    .line 61
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ForwardingTimeline;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v0

    return-object v0
.end method

.method public getWindowCount()I
    .locals 1

    .line 34
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ForwardingTimeline;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v0

    return v0
.end method
