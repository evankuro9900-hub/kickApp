.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$DefaultEventListener;
.super Ljava/lang/Object;
.source "Player.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "DefaultEventListener"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 495
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimelineChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;I)V
    .locals 3
    .param p1, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .param p2, "reason"    # I

    .line 499
    const/4 v0, 0x0

    .line 500
    .local v0, "manifest":Ljava/lang/Object;
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 502
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;-><init>()V

    .line 503
    .local v1, "window":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindow(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    move-result-object v2

    iget-object v0, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->manifest:Ljava/lang/Object;

    .line 506
    .end local v1    # "window":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    :cond_0
    invoke-virtual {p0, p1, v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$DefaultEventListener;->onTimelineChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Ljava/lang/Object;I)V

    .line 507
    return-void
.end method

.method public onTimelineChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Ljava/lang/Object;)V
    .locals 0
    .param p1, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .param p2, "manifest"    # Ljava/lang/Object;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 521
    return-void
.end method

.method public onTimelineChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Ljava/lang/Object;I)V
    .locals 0
    .param p1, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .param p2, "manifest"    # Ljava/lang/Object;
    .param p3, "reason"    # I

    .line 514
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$DefaultEventListener;->onTimelineChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Ljava/lang/Object;)V

    .line 515
    return-void
.end method
