.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/BaseMediaSource;
.source "CompositeMediaSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$ForwardingEventListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/BaseMediaSource;"
    }
.end annotation


# instance fields
.field private final childSources:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "TT;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;",
            ">;"
        }
    .end annotation
.end field

.field private eventHandler:Landroid/os/Handler;

.field private mediaTransferListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 41
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<TT;>;"
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/BaseMediaSource;-><init>()V

    .line 42
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->childSources:Ljava/util/HashMap;

    .line 43
    return-void
.end method


# virtual methods
.method protected final disableChildSource(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 137
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<TT;>;"
    .local p1, "id":Ljava/lang/Object;, "TT;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->childSources:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;

    .line 138
    .local v0, "disabledChild":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->caller:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;

    invoke-interface {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->disable(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;)V

    .line 139
    return-void
.end method

.method protected disableInternal()V
    .locals 4

    .line 71
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->childSources:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;

    .line 72
    .local v1, "childSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->caller:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;

    invoke-interface {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->disable(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;)V

    .line 73
    .end local v1    # "childSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;
    goto :goto_0

    .line 74
    :cond_0
    return-void
.end method

.method protected final enableChildSource(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 127
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<TT;>;"
    .local p1, "id":Ljava/lang/Object;, "TT;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->childSources:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;

    .line 128
    .local v0, "enabledChild":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->caller:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;

    invoke-interface {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->enable(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;)V

    .line 129
    return-void
.end method

.method protected enableInternal()V
    .locals 4

    .line 63
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->childSources:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;

    .line 64
    .local v1, "childSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->caller:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;

    invoke-interface {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->enable(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;)V

    .line 65
    .end local v1    # "childSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;
    goto :goto_0

    .line 66
    :cond_0
    return-void
.end method

.method protected getMediaPeriodIdForChildMediaPeriodId(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .locals 0
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;"
        }
    .end annotation

    .line 176
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<TT;>;"
    .local p1, "id":Ljava/lang/Object;, "TT;"
    return-object p2
.end method

.method protected getMediaTimeForChildMediaTime(Ljava/lang/Object;J)J
    .locals 0
    .param p2, "mediaTimeMs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;J)J"
        }
    .end annotation

    .line 188
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<TT;>;"
    .local p1, "id":Ljava/lang/Object;, "TT;"
    return-wide p2
.end method

.method protected getWindowIndexForChildWindowIndex(Ljava/lang/Object;I)I
    .locals 0
    .param p2, "windowIndex"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)I"
        }
    .end annotation

    .line 161
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<TT;>;"
    .local p1, "id":Ljava/lang/Object;, "TT;"
    return p2
.end method

.method synthetic lambda$prepareChildSource$0$org-mozilla-thirdparty-com-google-android-exoplayer2-source-CompositeMediaSource(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 0
    .param p1, "id"    # Ljava/lang/Object;
    .param p2, "source"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p3, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 111
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<TT;>;"
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->onChildSourceInfoRefreshed(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    return-void
.end method

.method public maybeThrowSourceInfoRefreshError()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->childSources:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;

    .line 56
    .local v1, "childSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->maybeThrowSourceInfoRefreshError()V

    .line 57
    .end local v1    # "childSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;
    goto :goto_0

    .line 58
    :cond_0
    return-void
.end method

.method protected abstract onChildSourceInfoRefreshed(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;",
            ")V"
        }
    .end annotation
.end method

.method protected final prepareChildSource(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V
    .locals 4
    .param p2, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;",
            ")V"
        }
    .end annotation

    .line 109
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<TT;>;"
    .local p1, "id":Ljava/lang/Object;, "TT;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->childSources:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 110
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;Ljava/lang/Object;)V

    .line 112
    .local v0, "caller":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$ForwardingEventListener;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$ForwardingEventListener;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;Ljava/lang/Object;)V

    .line 113
    .local v1, "eventListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->childSources:Ljava/util/HashMap;

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;

    invoke-direct {v3, p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;)V

    invoke-virtual {v2, p1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->eventHandler:Landroid/os/Handler;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-interface {p2, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->addEventListener(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;)V

    .line 115
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->mediaTransferListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    invoke-interface {p2, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->prepareSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 116
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->isEnabled()Z

    move-result v2

    if-nez v2, :cond_0

    .line 117
    invoke-interface {p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->disable(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;)V

    .line 119
    :cond_0
    return-void
.end method

.method protected prepareSourceInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V
    .locals 1
    .param p1, "mediaTransferListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    .line 48
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<TT;>;"
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->mediaTransferListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    .line 49
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->eventHandler:Landroid/os/Handler;

    .line 50
    return-void
.end method

.method protected final releaseChildSource(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 147
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<TT;>;"
    .local p1, "id":Ljava/lang/Object;, "TT;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->childSources:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;

    .line 148
    .local v0, "removedChild":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->caller:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;

    invoke-interface {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->releaseSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;)V

    .line 149
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;

    invoke-interface {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->removeEventListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;)V

    .line 150
    return-void
.end method

.method protected releaseSourceInternal()V
    .locals 4

    .line 79
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->childSources:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;

    .line 80
    .local v1, "childSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->caller:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;

    invoke-interface {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->releaseSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;)V

    .line 81
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;->eventListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;

    invoke-interface {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->removeEventListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;)V

    .line 82
    .end local v1    # "childSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$MediaSourceAndListener;
    goto :goto_0

    .line 83
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->childSources:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 84
    return-void
.end method

.method protected shouldDispatchCreateOrReleaseEvent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Z
    .locals 1
    .param p1, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 200
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<TT;>;"
    const/4 v0, 0x1

    return v0
.end method
