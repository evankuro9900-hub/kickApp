.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;
.source "ConcatenatingMediaSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$DummyMediaSource;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$ConcatenatedTimeline;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;",
        ">;"
    }
.end annotation


# static fields
.field private static final MSG_ADD:I = 0x0

.field private static final MSG_MOVE:I = 0x2

.field private static final MSG_ON_COMPLETION:I = 0x5

.field private static final MSG_REMOVE:I = 0x1

.field private static final MSG_SET_SHUFFLE_ORDER:I = 0x3

.field private static final MSG_UPDATE_TIMELINE:I = 0x4


# instance fields
.field private final enabledMediaSourceHolders:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;",
            ">;"
        }
    .end annotation
.end field

.field private final isAtomic:Z

.field private final mediaSourceByMediaPeriod:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;",
            ">;"
        }
    .end annotation
.end field

.field private final mediaSourceByUid:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;",
            ">;"
        }
    .end annotation
.end field

.field private final mediaSourceHolders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;",
            ">;"
        }
    .end annotation
.end field

.field private final mediaSourcesPublic:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;",
            ">;"
        }
    .end annotation
.end field

.field private nextTimelineUpdateOnCompletionActions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;",
            ">;"
        }
    .end annotation
.end field

.field private final pendingOnCompletionActions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;",
            ">;"
        }
    .end annotation
.end field

.field private playbackThreadHandler:Landroid/os/Handler;

.field private shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

.field private timelineUpdateScheduled:Z

.field private final useLazyPreparation:Z


# direct methods
.method public static synthetic $r8$lambda$w5-NeOCmchUCe5OEagll3naX_7E(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;Landroid/os/Message;)Z
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->handleMessage(Landroid/os/Message;)Z

    move-result p0

    return p0
.end method

.method public varargs constructor <init>(ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V
    .locals 1
    .param p1, "isAtomic"    # Z
    .param p2, "shuffleOrder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;
    .param p3, "mediaSources"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 107
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;-><init>(ZZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V

    .line 108
    return-void
.end method

.method public varargs constructor <init>(ZZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V
    .locals 3
    .param p1, "isAtomic"    # Z
    .param p2, "useLazyPreparation"    # Z
    .param p3, "shuffleOrder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;
    .param p4, "mediaSources"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 125
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;-><init>()V

    .line 126
    array-length v0, p4

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p4, v1

    .line 127
    .local v2, "mediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    .end local v2    # "mediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 129
    :cond_0
    invoke-interface {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->getLength()I

    move-result v0

    if-lez v0, :cond_1

    invoke-interface {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->cloneAndClear()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    move-result-object v0

    goto :goto_1

    :cond_1
    move-object v0, p3

    :goto_1
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    .line 130
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceByMediaPeriod:Ljava/util/Map;

    .line 131
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceByUid:Ljava/util/Map;

    .line 132
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourcesPublic:Ljava/util/List;

    .line 133
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceHolders:Ljava/util/List;

    .line 134
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->nextTimelineUpdateOnCompletionActions:Ljava/util/Set;

    .line 135
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->pendingOnCompletionActions:Ljava/util/Set;

    .line 136
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->enabledMediaSourceHolders:Ljava/util/Set;

    .line 137
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->isAtomic:Z

    .line 138
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->useLazyPreparation:Z

    .line 139
    invoke-static {p4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->addMediaSources(Ljava/util/Collection;)V

    .line 140
    return-void
.end method

.method public varargs constructor <init>(Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V
    .locals 2
    .param p1, "isAtomic"    # Z
    .param p2, "mediaSources"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 95
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder$DefaultShuffleOrder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder$DefaultShuffleOrder;-><init>(I)V

    invoke-direct {p0, p1, v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;-><init>(ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V

    .line 96
    return-void
.end method

.method public varargs constructor <init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V
    .locals 1
    .param p1, "mediaSources"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 85
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;-><init>(Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V

    .line 86
    return-void
.end method

.method private addMediaSourceInternal(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;)V
    .locals 4
    .param p1, "newIndex"    # I
    .param p2, "newMediaSourceHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    .line 736
    if-lez p1, :cond_0

    .line 737
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceHolders:Ljava/util/List;

    add-int/lit8 v1, p1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    .line 738
    .local v0, "previousHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->getTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v1

    .line 739
    .local v1, "previousTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->firstWindowIndexInChild:I

    .line 740
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v3

    add-int/2addr v2, v3

    .line 739
    invoke-virtual {p2, p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->reset(II)V

    .line 741
    .end local v0    # "previousHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    .end local v1    # "previousTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    goto :goto_0

    .line 742
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->reset(II)V

    .line 744
    :goto_0
    iget-object v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->getTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v0

    .line 745
    .local v0, "newTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v1

    const/4 v2, 0x1

    invoke-direct {p0, p1, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->correctOffsets(III)V

    .line 746
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceHolders:Ljava/util/List;

    invoke-interface {v1, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 747
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceByUid:Ljava/util/Map;

    iget-object v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->uid:Ljava/lang/Object;

    invoke-interface {v1, v2, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 748
    iget-object v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;

    invoke-virtual {p0, p2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->prepareChildSource(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V

    .line 749
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceByMediaPeriod:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 750
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->enabledMediaSourceHolders:Ljava/util/Set;

    invoke-interface {v1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 752
    :cond_1
    invoke-virtual {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->disableChildSource(Ljava/lang/Object;)V

    .line 754
    :goto_1
    return-void
.end method

.method private addMediaSourcesInternal(ILjava/util/Collection;)V
    .locals 3
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;",
            ">;)V"
        }
    .end annotation

    .line 730
    .local p2, "mediaSourceHolders":Ljava/util/Collection;, "Ljava/util/Collection<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;>;"
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    .line 731
    .local v1, "mediaSourceHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    add-int/lit8 v2, p1, 0x1

    .end local p1    # "index":I
    .local v2, "index":I
    invoke-direct {p0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->addMediaSourceInternal(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;)V

    .line 732
    .end local v1    # "mediaSourceHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    move p1, v2

    goto :goto_0

    .line 733
    .end local v2    # "index":I
    .restart local p1    # "index":I
    :cond_0
    return-void
.end method

.method private addPublicMediaSources(ILjava/util/Collection;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 7
    .param p1, "index"    # I
    .param p3, "handler"    # Landroid/os/Handler;
    .param p4, "onCompletionAction"    # Ljava/lang/Runnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;",
            ">;",
            "Landroid/os/Handler;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .line 539
    .local p2, "mediaSources":Ljava/util/Collection;, "Ljava/util/Collection<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;>;"
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p3, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-nez p4, :cond_1

    move v3, v0

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    if-ne v2, v3, :cond_2

    goto :goto_2

    :cond_2
    move v0, v1

    :goto_2
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 540
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->playbackThreadHandler:Landroid/os/Handler;

    .line 541
    .local v0, "playbackThreadHandler":Landroid/os/Handler;
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 542
    .local v3, "mediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 543
    .end local v3    # "mediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    goto :goto_3

    .line 544
    :cond_3
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 545
    .local v2, "mediaSourceHolders":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;>;"
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 546
    .local v4, "mediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    iget-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->useLazyPreparation:Z

    invoke-direct {v5, v4, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Z)V

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 547
    .end local v4    # "mediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    goto :goto_4

    .line 548
    :cond_4
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourcesPublic:Ljava/util/List;

    invoke-interface {v3, p1, v2}, Ljava/util/List;->addAll(ILjava/util/Collection;)Z

    .line 549
    if-eqz v0, :cond_5

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    .line 550
    invoke-direct {p0, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->createOnCompletionAction(Landroid/os/Handler;Ljava/lang/Runnable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;

    move-result-object v3

    .line 551
    .local v3, "callbackAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;

    invoke-direct {v4, p1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;-><init>(ILjava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;)V

    .line 552
    invoke-virtual {v0, v1, v4}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 553
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .end local v3    # "callbackAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;
    goto :goto_5

    .line 554
    :cond_5
    if-eqz p4, :cond_6

    if-eqz p3, :cond_6

    .line 555
    invoke-virtual {p3, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_6

    .line 554
    :cond_6
    :goto_5
    nop

    .line 557
    :goto_6
    return-void
.end method

.method private correctOffsets(III)V
    .locals 3
    .param p1, "startIndex"    # I
    .param p2, "childIndexUpdate"    # I
    .param p3, "windowOffsetUpdate"    # I

    .line 798
    move v0, p1

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceHolders:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 799
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceHolders:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    .line 800
    .local v1, "holder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->childIndex:I

    add-int/2addr v2, p2

    iput v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->childIndex:I

    .line 801
    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->firstWindowIndexInChild:I

    add-int/2addr v2, p3

    iput v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->firstWindowIndexInChild:I

    .line 798
    .end local v1    # "holder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 803
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method private createOnCompletionAction(Landroid/os/Handler;Ljava/lang/Runnable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;
    .locals 2
    .param p1, "handler"    # Landroid/os/Handler;
    .param p2, "runnable"    # Ljava/lang/Runnable;

    .line 629
    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 632
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;

    invoke-direct {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;-><init>(Landroid/os/Handler;Ljava/lang/Runnable;)V

    .line 633
    .local v0, "handlerAndRunnable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->pendingOnCompletionActions:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 634
    return-object v0

    .line 630
    .end local v0    # "handlerAndRunnable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private disableUnusedMediaSources()V
    .locals 3

    .line 819
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->enabledMediaSourceHolders:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 820
    .local v0, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 821
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    .line 822
    .local v1, "holder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->activeMediaPeriodIds:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 823
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->disableChildSource(Ljava/lang/Object;)V

    .line 824
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 826
    .end local v1    # "holder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    :cond_0
    goto :goto_0

    .line 827
    :cond_1
    return-void
.end method

.method private declared-synchronized dispatchOnCompletionActions(Ljava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;",
            ">;)V"
        }
    .end annotation

    .local p1, "onCompletionActions":Ljava/util/Set;, "Ljava/util/Set<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;>;"
    monitor-enter p0

    .line 722
    :try_start_0
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;

    .line 723
    .local v1, "pendingAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;->dispatch()V

    .line 724
    .end local v1    # "pendingAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;
    goto :goto_0

    .line 725
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->pendingOnCompletionActions:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 726
    monitor-exit p0

    return-void

    .line 721
    .end local p1    # "onCompletionActions":Ljava/util/Set;, "Ljava/util/Set<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;>;"
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private enableMediaSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;)V
    .locals 1
    .param p1, "mediaSourceHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    .line 814
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->enabledMediaSourceHolders:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 815
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->enableChildSource(Ljava/lang/Object;)V

    .line 816
    return-void
.end method

.method private static getChildPeriodUid(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "periodUid"    # Ljava/lang/Object;

    .line 836
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$ConcatenatedTimeline;->getChildPeriodUidFromConcatenatedUid(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static getMediaSourceHolderUid(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "periodUid"    # Ljava/lang/Object;

    .line 831
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$ConcatenatedTimeline;->getChildTimelineUidFromConcatenatedUid(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static getPeriodUid(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "holder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    .param p1, "childPeriodUid"    # Ljava/lang/Object;

    .line 840
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->uid:Ljava/lang/Object;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$ConcatenatedTimeline;->getConcatenatedUid(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private getPlaybackThreadHandlerOnPlaybackThread()Landroid/os/Handler;
    .locals 1

    .line 717
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->playbackThreadHandler:Landroid/os/Handler;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    return-object v0
.end method

.method private handleMessage(Landroid/os/Message;)Z
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 641
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    .line 684
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 680
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    .line 681
    .local v0, "actions":Ljava/util/Set;, "Ljava/util/Set<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;>;"
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->dispatchOnCompletionActions(Ljava/util/Set;)V

    .line 682
    goto/16 :goto_2

    .line 677
    .end local v0    # "actions":Ljava/util/Set;, "Ljava/util/Set<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;>;"
    :pswitch_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->updateTimelineAndScheduleOnCompletionActions()V

    .line 678
    goto/16 :goto_2

    .line 671
    :pswitch_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 672
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;

    .line 673
    .local v0, "shuffleOrderMessage":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;>;"
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;->customData:Ljava/lang/Object;

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    .line 674
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;->onCompletionAction:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;

    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->scheduleTimelineUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;)V

    .line 675
    goto/16 :goto_2

    .line 664
    .end local v0    # "shuffleOrderMessage":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;>;"
    :pswitch_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;

    .line 665
    .local v0, "moveMessage":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData<Ljava/lang/Integer;>;"
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;->index:I

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;->index:I

    add-int/2addr v4, v1

    invoke-interface {v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->cloneAndRemove(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    .line 666
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;->customData:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v2, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->cloneAndInsert(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    .line 667
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;->index:I

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;->customData:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {p0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->moveMediaSourceInternal(II)V

    .line 668
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;->onCompletionAction:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;

    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->scheduleTimelineUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;)V

    .line 669
    goto :goto_2

    .line 650
    .end local v0    # "moveMessage":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData<Ljava/lang/Integer;>;"
    :pswitch_4
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;

    .line 651
    .local v0, "removeMessage":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData<Ljava/lang/Integer;>;"
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;->index:I

    .line 652
    .local v2, "fromIndex":I
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;->customData:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 653
    .local v3, "toIndex":I
    if-nez v2, :cond_0

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->getLength()I

    move-result v4

    if-ne v3, v4, :cond_0

    .line 654
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->cloneAndClear()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    move-result-object v4

    iput-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    goto :goto_0

    .line 656
    :cond_0
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    invoke-interface {v4, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->cloneAndRemove(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    move-result-object v4

    iput-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    .line 658
    :goto_0
    add-int/lit8 v4, v3, -0x1

    .local v4, "index":I
    :goto_1
    if-lt v4, v2, :cond_1

    .line 659
    invoke-direct {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->removeMediaSourceInternal(I)V

    .line 658
    add-int/lit8 v4, v4, -0x1

    goto :goto_1

    .line 661
    .end local v4    # "index":I
    :cond_1
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;->onCompletionAction:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;

    invoke-direct {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->scheduleTimelineUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;)V

    .line 662
    goto :goto_2

    .line 643
    .end local v0    # "removeMessage":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData<Ljava/lang/Integer;>;"
    .end local v2    # "fromIndex":I
    .end local v3    # "toIndex":I
    :pswitch_5
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 644
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;

    .line 645
    .local v0, "addMessage":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData<Ljava/util/Collection<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;>;>;"
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;->index:I

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;->customData:Ljava/lang/Object;

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v4

    invoke-interface {v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->cloneAndInsert(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    .line 646
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;->index:I

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;->customData:Ljava/lang/Object;

    check-cast v3, Ljava/util/Collection;

    invoke-direct {p0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->addMediaSourcesInternal(ILjava/util/Collection;)V

    .line 647
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;->onCompletionAction:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;

    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->scheduleTimelineUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;)V

    .line 648
    nop

    .line 686
    .end local v0    # "addMessage":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData<Ljava/util/Collection<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;>;>;"
    :goto_2
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private maybeReleaseChildSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;)V
    .locals 1
    .param p1, "mediaSourceHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    .line 807
    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->isRemoved:Z

    if-eqz v0, :cond_0

    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->activeMediaPeriodIds:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 808
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->enabledMediaSourceHolders:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 809
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->releaseChildSource(Ljava/lang/Object;)V

    .line 811
    :cond_0
    return-void
.end method

.method private moveMediaSourceInternal(II)V
    .locals 6
    .param p1, "currentIndex"    # I
    .param p2, "newIndex"    # I

    .line 783
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 784
    .local v0, "startIndex":I
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 785
    .local v1, "endIndex":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceHolders:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->firstWindowIndexInChild:I

    .line 786
    .local v2, "windowOffset":I
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceHolders:Ljava/util/List;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceHolders:Ljava/util/List;

    invoke-interface {v4, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    invoke-interface {v3, p2, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 787
    move v3, v0

    .local v3, "i":I
    :goto_0
    if-gt v3, v1, :cond_0

    .line 788
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceHolders:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    .line 789
    .local v4, "holder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    iput v3, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->childIndex:I

    .line 790
    iput v2, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->firstWindowIndexInChild:I

    .line 791
    iget-object v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->getTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v5

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v5

    add-int/2addr v2, v5

    .line 787
    .end local v4    # "holder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 793
    .end local v3    # "i":I
    :cond_0
    return-void
.end method

.method private movePublicMediaSource(IILandroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 4
    .param p1, "currentIndex"    # I
    .param p2, "newIndex"    # I
    .param p3, "handler"    # Landroid/os/Handler;
    .param p4, "onCompletionAction"    # Ljava/lang/Runnable;

    .line 584
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p3, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-nez p4, :cond_1

    move v3, v0

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    if-ne v2, v3, :cond_2

    goto :goto_2

    :cond_2
    move v0, v1

    :goto_2
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 585
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->playbackThreadHandler:Landroid/os/Handler;

    .line 586
    .local v0, "playbackThreadHandler":Landroid/os/Handler;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourcesPublic:Ljava/util/List;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourcesPublic:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    invoke-interface {v1, p2, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 587
    if-eqz v0, :cond_3

    .line 588
    invoke-direct {p0, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->createOnCompletionAction(Landroid/os/Handler;Ljava/lang/Runnable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;

    move-result-object v1

    .line 589
    .local v1, "callbackAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;

    .line 590
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v2, p1, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;-><init>(ILjava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;)V

    const/4 v3, 0x2

    invoke-virtual {v0, v3, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 591
    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    .end local v1    # "callbackAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;
    goto :goto_3

    .line 592
    :cond_3
    if-eqz p4, :cond_4

    if-eqz p3, :cond_4

    .line 593
    invoke-virtual {p3, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4

    .line 592
    :cond_4
    :goto_3
    nop

    .line 595
    :goto_4
    return-void
.end method

.method private removeMediaSourceInternal(I)V
    .locals 4
    .param p1, "index"    # I

    .line 774
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceHolders:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    .line 775
    .local v0, "holder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceByUid:Ljava/util/Map;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->uid:Ljava/lang/Object;

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 776
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->getTimeline()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    move-result-object v1

    .line 777
    .local v1, "oldTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v2

    neg-int v2, v2

    const/4 v3, -0x1

    invoke-direct {p0, p1, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->correctOffsets(III)V

    .line 778
    const/4 v2, 0x1

    iput-boolean v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->isRemoved:Z

    .line 779
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->maybeReleaseChildSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;)V

    .line 780
    return-void
.end method

.method private removePublicMediaSources(IILandroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 5
    .param p1, "fromIndex"    # I
    .param p2, "toIndex"    # I
    .param p3, "handler"    # Landroid/os/Handler;
    .param p4, "onCompletionAction"    # Ljava/lang/Runnable;

    .line 565
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p3, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    if-nez p4, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    move v3, v0

    :goto_1
    if-ne v2, v3, :cond_2

    move v0, v1

    :cond_2
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 566
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->playbackThreadHandler:Landroid/os/Handler;

    .line 567
    .local v0, "playbackThreadHandler":Landroid/os/Handler;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourcesPublic:Ljava/util/List;

    invoke-static {v2, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->removeRange(Ljava/util/List;II)V

    .line 568
    if-eqz v0, :cond_3

    .line 569
    invoke-direct {p0, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->createOnCompletionAction(Landroid/os/Handler;Ljava/lang/Runnable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;

    move-result-object v2

    .line 570
    .local v2, "callbackAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;

    .line 571
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v3, p1, v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;-><init>(ILjava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;)V

    invoke-virtual {v0, v1, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 572
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .end local v2    # "callbackAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;
    goto :goto_2

    .line 573
    :cond_3
    if-eqz p4, :cond_4

    if-eqz p3, :cond_4

    .line 574
    invoke-virtual {p3, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3

    .line 573
    :cond_4
    :goto_2
    nop

    .line 576
    :goto_3
    return-void
.end method

.method private scheduleTimelineUpdate()V
    .locals 1

    .line 690
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->scheduleTimelineUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;)V

    .line 691
    return-void
.end method

.method private scheduleTimelineUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;)V
    .locals 2
    .param p1, "onCompletionAction"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;

    .line 694
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->timelineUpdateScheduled:Z

    if-nez v0, :cond_0

    .line 695
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->getPlaybackThreadHandlerOnPlaybackThread()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 696
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->timelineUpdateScheduled:Z

    .line 698
    :cond_0
    if-eqz p1, :cond_1

    .line 699
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->nextTimelineUpdateOnCompletionActions:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 701
    :cond_1
    return-void
.end method

.method private setPublicShuffleOrder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 5
    .param p1, "shuffleOrder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;
    .param p2, "handler"    # Landroid/os/Handler;
    .param p3, "onCompletionAction"    # Ljava/lang/Runnable;

    .line 600
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-nez p3, :cond_1

    move v3, v0

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    if-ne v2, v3, :cond_2

    goto :goto_2

    :cond_2
    move v0, v1

    :goto_2
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 601
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->playbackThreadHandler:Landroid/os/Handler;

    .line 602
    .local v0, "playbackThreadHandler":Landroid/os/Handler;
    if-eqz v0, :cond_4

    .line 603
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->getSize()I

    move-result v2

    .line 604
    .local v2, "size":I
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->getLength()I

    move-result v3

    if-eq v3, v2, :cond_3

    .line 605
    nop

    .line 607
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->cloneAndClear()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    move-result-object v3

    .line 608
    invoke-interface {v3, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->cloneAndInsert(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    move-result-object p1

    .line 610
    :cond_3
    invoke-direct {p0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->createOnCompletionAction(Landroid/os/Handler;Ljava/lang/Runnable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;

    move-result-object v3

    .line 611
    .local v3, "callbackAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;

    invoke-direct {v4, v1, p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MessageData;-><init>(ILjava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;)V

    .line 612
    const/4 v1, 0x3

    invoke-virtual {v0, v1, v4}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 615
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 616
    .end local v2    # "size":I
    .end local v3    # "callbackAction":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;
    goto :goto_4

    .line 617
    :cond_4
    nop

    .line 618
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->getLength()I

    move-result v1

    if-lez v1, :cond_5

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->cloneAndClear()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    move-result-object v1

    goto :goto_3

    :cond_5
    move-object v1, p1

    :goto_3
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    .line 619
    if-eqz p3, :cond_6

    if-eqz p2, :cond_6

    .line 620
    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 623
    :cond_6
    :goto_4
    return-void
.end method

.method private updateMediaSourceInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 4
    .param p1, "mediaSourceHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    .param p2, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 757
    if-eqz p1, :cond_1

    .line 760
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->childIndex:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceHolders:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 761
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceHolders:Ljava/util/List;

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->childIndex:I

    add-int/lit8 v1, v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    .line 762
    .local v0, "nextHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    nop

    .line 763
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getWindowCount()I

    move-result v1

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->firstWindowIndexInChild:I

    iget v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->firstWindowIndexInChild:I

    sub-int/2addr v2, v3

    sub-int/2addr v1, v2

    .line 765
    .local v1, "windowOffsetUpdate":I
    if-eqz v1, :cond_0

    .line 766
    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->childIndex:I

    add-int/lit8 v2, v2, 0x1

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->correctOffsets(III)V

    .line 770
    .end local v0    # "nextHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    .end local v1    # "windowOffsetUpdate":I
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->scheduleTimelineUpdate()V

    .line 771
    return-void

    .line 758
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method private updateTimelineAndScheduleOnCompletionActions()V
    .locals 5

    .line 704
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->timelineUpdateScheduled:Z

    .line 705
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->nextTimelineUpdateOnCompletionActions:Ljava/util/Set;

    .line 706
    .local v0, "onCompletionActions":Ljava/util/Set;, "Ljava/util/Set<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$HandlerAndRunnable;>;"
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->nextTimelineUpdateOnCompletionActions:Ljava/util/Set;

    .line 707
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$ConcatenatedTimeline;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceHolders:Ljava/util/List;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    iget-boolean v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->isAtomic:Z

    invoke-direct {v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$ConcatenatedTimeline;-><init>(Ljava/util/Collection;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;Z)V

    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->refreshSourceInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    .line 708
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->getPlaybackThreadHandlerOnPlaybackThread()Landroid/os/Handler;

    move-result-object v1

    .line 709
    const/4 v2, 0x5

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 710
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 711
    return-void
.end method


# virtual methods
.method public declared-synchronized addMediaSource(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V
    .locals 2
    .param p1, "index"    # I
    .param p2, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    monitor-enter p0

    .line 172
    nop

    .line 174
    :try_start_0
    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 172
    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->addPublicMediaSources(ILjava/util/Collection;Landroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 177
    monitor-exit p0

    return-void

    .line 171
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    .end local p1    # "index":I
    .end local p2    # "mediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized addMediaSource(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 1
    .param p1, "index"    # I
    .param p2, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p3, "handler"    # Landroid/os/Handler;
    .param p4, "onCompletionAction"    # Ljava/lang/Runnable;

    monitor-enter p0

    .line 191
    nop

    .line 192
    :try_start_0
    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 191
    invoke-direct {p0, p1, v0, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->addPublicMediaSources(ILjava/util/Collection;Landroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 193
    monitor-exit p0

    return-void

    .line 190
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    .end local p1    # "index":I
    .end local p2    # "mediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .end local p3    # "handler":Landroid/os/Handler;
    .end local p4    # "onCompletionAction":Ljava/lang/Runnable;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized addMediaSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V
    .locals 1
    .param p1, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    monitor-enter p0

    .line 148
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourcesPublic:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->addMediaSource(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 149
    monitor-exit p0

    return-void

    .line 147
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    .end local p1    # "mediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized addMediaSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 1
    .param p1, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p2, "handler"    # Landroid/os/Handler;
    .param p3, "onCompletionAction"    # Ljava/lang/Runnable;

    monitor-enter p0

    .line 161
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourcesPublic:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->addMediaSource(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Landroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 162
    monitor-exit p0

    return-void

    .line 160
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    .end local p1    # "mediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .end local p2    # "handler":Landroid/os/Handler;
    .end local p3    # "onCompletionAction":Ljava/lang/Runnable;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized addMediaSources(ILjava/util/Collection;)V
    .locals 1
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;",
            ">;)V"
        }
    .end annotation

    .local p2, "mediaSources":Ljava/util/Collection;, "Ljava/util/Collection<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;>;"
    monitor-enter p0

    .line 233
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0, p1, p2, v0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->addPublicMediaSources(ILjava/util/Collection;Landroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 234
    monitor-exit p0

    return-void

    .line 232
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    .end local p1    # "index":I
    .end local p2    # "mediaSources":Ljava/util/Collection;, "Ljava/util/Collection<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;>;"
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized addMediaSources(ILjava/util/Collection;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 0
    .param p1, "index"    # I
    .param p3, "handler"    # Landroid/os/Handler;
    .param p4, "onCompletionAction"    # Ljava/lang/Runnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;",
            ">;",
            "Landroid/os/Handler;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .local p2, "mediaSources":Ljava/util/Collection;, "Ljava/util/Collection<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;>;"
    monitor-enter p0

    .line 252
    :try_start_0
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->addPublicMediaSources(ILjava/util/Collection;Landroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 253
    monitor-exit p0

    return-void

    .line 251
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    .end local p1    # "index":I
    .end local p2    # "mediaSources":Ljava/util/Collection;, "Ljava/util/Collection<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;>;"
    .end local p3    # "handler":Landroid/os/Handler;
    .end local p4    # "onCompletionAction":Ljava/lang/Runnable;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized addMediaSources(Ljava/util/Collection;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;",
            ">;)V"
        }
    .end annotation

    .local p1, "mediaSources":Ljava/util/Collection;, "Ljava/util/Collection<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;>;"
    monitor-enter p0

    .line 202
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourcesPublic:Ljava/util/List;

    .line 203
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 202
    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->addPublicMediaSources(ILjava/util/Collection;Landroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 207
    monitor-exit p0

    return-void

    .line 201
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    .end local p1    # "mediaSources":Ljava/util/Collection;, "Ljava/util/Collection<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;>;"
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized addMediaSources(Ljava/util/Collection;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 1
    .param p2, "handler"    # Landroid/os/Handler;
    .param p3, "onCompletionAction"    # Ljava/lang/Runnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;",
            ">;",
            "Landroid/os/Handler;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .local p1, "mediaSources":Ljava/util/Collection;, "Ljava/util/Collection<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;>;"
    monitor-enter p0

    .line 221
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourcesPublic:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p0, v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->addPublicMediaSources(ILjava/util/Collection;Landroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 222
    monitor-exit p0

    return-void

    .line 220
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    .end local p1    # "mediaSources":Ljava/util/Collection;, "Ljava/util/Collection<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;>;"
    .end local p2    # "handler":Landroid/os/Handler;
    .end local p3    # "onCompletionAction":Ljava/lang/Runnable;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized clear()V
    .locals 2

    monitor-enter p0

    .line 370
    :try_start_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->getSize()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->removeMediaSourceRange(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 371
    monitor-exit p0

    return-void

    .line 369
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized clear(Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 2
    .param p1, "handler"    # Landroid/os/Handler;
    .param p2, "onCompletionAction"    # Ljava/lang/Runnable;

    monitor-enter p0

    .line 381
    :try_start_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->getSize()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->removeMediaSourceRange(IILandroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 382
    monitor-exit p0

    return-void

    .line 380
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    .end local p1    # "handler":Landroid/os/Handler;
    .end local p2    # "onCompletionAction":Ljava/lang/Runnable;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    .locals 6
    .param p1, "id"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p2, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .param p3, "startPositionUs"    # J

    .line 451
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->getMediaSourceHolderUid(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 452
    .local v0, "mediaSourceHolderUid":Ljava/lang/Object;
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->getChildPeriodUid(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->copyWithPeriodUid(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object v1

    .line 453
    .local v1, "childMediaPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceByUid:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    .line 454
    .local v2, "holder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    if-nez v2, :cond_0

    .line 456
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$DummyMediaSource;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$DummyMediaSource;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$1;)V

    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->useLazyPreparation:Z

    invoke-direct {v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Z)V

    move-object v2, v3

    .line 457
    const/4 v3, 0x1

    iput-boolean v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->isRemoved:Z

    .line 458
    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;

    invoke-virtual {p0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->prepareChildSource(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V

    .line 460
    :cond_0
    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->enableMediaSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;)V

    .line 461
    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->activeMediaPeriodIds:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 462
    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;

    .line 463
    invoke-virtual {v3, v1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

    move-result-object v3

    .line 464
    .local v3, "mediaPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceByMediaPeriod:Ljava/util/Map;

    invoke-interface {v4, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 465
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->disableUnusedMediaSources()V

    .line 466
    return-object v3
.end method

.method protected disableInternal()V
    .locals 1

    .line 483
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->disableInternal()V

    .line 484
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->enabledMediaSourceHolders:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 485
    return-void
.end method

.method protected enableInternal()V
    .locals 0

    .line 447
    return-void
.end method

.method protected bridge synthetic getMediaPeriodIdForChildMediaPeriodId(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .locals 0

    .line 48
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->getMediaPeriodIdForChildMediaPeriodId(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object p1

    return-object p1
.end method

.method protected getMediaPeriodIdForChildMediaPeriodId(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .locals 5
    .param p1, "mediaSourceHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 513
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->activeMediaPeriodIds:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 516
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->activeMediaPeriodIds:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    iget-wide v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    .line 518
    iget-object v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-static {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->getPeriodUid(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 519
    .local v1, "periodUid":Ljava/lang/Object;
    invoke-virtual {p2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->copyWithPeriodUid(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object v2

    return-object v2

    .line 513
    .end local v1    # "periodUid":Ljava/lang/Object;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 522
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public declared-synchronized getMediaSource(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .locals 1
    .param p1, "index"    # I

    monitor-enter p0

    .line 396
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourcesPublic:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 396
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    .end local p1    # "index":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized getSize()I
    .locals 1

    monitor-enter p0

    .line 386
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourcesPublic:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 386
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public getTag()Ljava/lang/Object;
    .locals 1

    .line 426
    const/4 v0, 0x0

    return-object v0
.end method

.method protected bridge synthetic getWindowIndexForChildWindowIndex(Ljava/lang/Object;I)I
    .locals 0

    .line 48
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->getWindowIndexForChildWindowIndex(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;I)I

    move-result p1

    return p1
.end method

.method protected getWindowIndexForChildWindowIndex(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;I)I
    .locals 1
    .param p1, "mediaSourceHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    .param p2, "windowIndex"    # I

    .line 528
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->firstWindowIndexInChild:I

    add-int/2addr v0, p2

    return v0
.end method

.method public declared-synchronized moveMediaSource(II)V
    .locals 1
    .param p1, "currentIndex"    # I
    .param p2, "newIndex"    # I

    monitor-enter p0

    .line 347
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0, p1, p2, v0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->movePublicMediaSource(IILandroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 349
    monitor-exit p0

    return-void

    .line 346
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    .end local p1    # "currentIndex":I
    .end local p2    # "newIndex":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized moveMediaSource(IILandroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 0
    .param p1, "currentIndex"    # I
    .param p2, "newIndex"    # I
    .param p3, "handler"    # Landroid/os/Handler;
    .param p4, "onCompletionAction"    # Ljava/lang/Runnable;

    monitor-enter p0

    .line 365
    :try_start_0
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->movePublicMediaSource(IILandroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 366
    monitor-exit p0

    return-void

    .line 364
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    .end local p1    # "currentIndex":I
    .end local p2    # "newIndex":I
    .end local p3    # "handler":Landroid/os/Handler;
    .end local p4    # "onCompletionAction":Ljava/lang/Runnable;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method protected bridge synthetic onChildSourceInfoRefreshed(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 0

    .line 48
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->onChildSourceInfoRefreshed(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    return-void
.end method

.method protected onChildSourceInfoRefreshed(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 0
    .param p1, "mediaSourceHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    .param p2, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p3, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 506
    invoke-direct {p0, p1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->updateMediaSourceInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    .line 507
    return-void
.end method

.method protected declared-synchronized prepareSourceInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V
    .locals 3
    .param p1, "mediaTransferListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    monitor-enter p0

    .line 432
    :try_start_0
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->prepareSourceInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 433
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->playbackThreadHandler:Landroid/os/Handler;

    .line 434
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourcesPublic:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 435
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->updateTimelineAndScheduleOnCompletionActions()V

    goto :goto_0

    .line 437
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourcesPublic:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->cloneAndInsert(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    .line 438
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourcesPublic:Ljava/util/List;

    invoke-direct {p0, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->addMediaSourcesInternal(ILjava/util/Collection;)V

    .line 439
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->scheduleTimelineUpdate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 441
    :goto_0
    monitor-exit p0

    return-void

    .line 431
    .end local p1    # "mediaTransferListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public releasePeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 3
    .param p1, "mediaPeriod"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 471
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceByMediaPeriod:Ljava/util/Map;

    .line 472
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;

    .line 473
    .local v0, "holder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;

    invoke-virtual {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaSource;->releasePeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    .line 474
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;->activeMediaPeriodIds:Ljava/util/List;

    move-object v2, p1

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-interface {v1, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 475
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceByMediaPeriod:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 476
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->disableUnusedMediaSources()V

    .line 478
    :cond_0
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->maybeReleaseChildSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource$MediaSourceHolder;)V

    .line 479
    return-void
.end method

.method protected declared-synchronized releaseSourceInternal()V
    .locals 2

    monitor-enter p0

    .line 489
    :try_start_0
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->releaseSourceInternal()V

    .line 490
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceHolders:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 491
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->enabledMediaSourceHolders:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 492
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->mediaSourceByUid:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 493
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;->cloneAndClear()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->shuffleOrder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    .line 494
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->playbackThreadHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 495
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->playbackThreadHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 496
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->playbackThreadHandler:Landroid/os/Handler;

    .line 498
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->timelineUpdateScheduled:Z

    .line 499
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->nextTimelineUpdateOnCompletionActions:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 500
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->pendingOnCompletionActions:Ljava/util/Set;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->dispatchOnCompletionActions(Ljava/util/Set;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 501
    monitor-exit p0

    return-void

    .line 488
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized removeMediaSource(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .locals 3
    .param p1, "index"    # I

    monitor-enter p0

    .line 269
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->getMediaSource(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    move-result-object v0

    .line 270
    .local v0, "removedMediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    add-int/lit8 v1, p1, 0x1

    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->removePublicMediaSources(IILandroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 271
    monitor-exit p0

    return-object v0

    .line 268
    .end local v0    # "removedMediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    .end local p1    # "index":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized removeMediaSource(ILandroid/os/Handler;Ljava/lang/Runnable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .locals 2
    .param p1, "index"    # I
    .param p2, "handler"    # Landroid/os/Handler;
    .param p3, "onCompletionAction"    # Ljava/lang/Runnable;

    monitor-enter p0

    .line 292
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->getMediaSource(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    move-result-object v0

    .line 293
    .local v0, "removedMediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    add-int/lit8 v1, p1, 0x1

    invoke-direct {p0, p1, v1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->removePublicMediaSources(IILandroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 294
    monitor-exit p0

    return-object v0

    .line 291
    .end local v0    # "removedMediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    .end local p1    # "index":I
    .end local p2    # "handler":Landroid/os/Handler;
    .end local p3    # "onCompletionAction":Ljava/lang/Runnable;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized removeMediaSourceRange(II)V
    .locals 1
    .param p1, "fromIndex"    # I
    .param p2, "toIndex"    # I

    monitor-enter p0

    .line 312
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0, p1, p2, v0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->removePublicMediaSources(IILandroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 314
    monitor-exit p0

    return-void

    .line 311
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    .end local p1    # "fromIndex":I
    .end local p2    # "toIndex":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized removeMediaSourceRange(IILandroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 0
    .param p1, "fromIndex"    # I
    .param p2, "toIndex"    # I
    .param p3, "handler"    # Landroid/os/Handler;
    .param p4, "onCompletionAction"    # Ljava/lang/Runnable;

    monitor-enter p0

    .line 335
    :try_start_0
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->removePublicMediaSources(IILandroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 336
    monitor-exit p0

    return-void

    .line 334
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    .end local p1    # "fromIndex":I
    .end local p2    # "toIndex":I
    .end local p3    # "handler":Landroid/os/Handler;
    .end local p4    # "onCompletionAction":Ljava/lang/Runnable;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized setShuffleOrder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;)V
    .locals 1
    .param p1, "shuffleOrder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;

    monitor-enter p0

    .line 405
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0, p1, v0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->setPublicShuffleOrder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;Landroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 406
    monitor-exit p0

    return-void

    .line 404
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    .end local p1    # "shuffleOrder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized setShuffleOrder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 0
    .param p1, "shuffleOrder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;
    .param p2, "handler"    # Landroid/os/Handler;
    .param p3, "onCompletionAction"    # Ljava/lang/Runnable;

    monitor-enter p0

    .line 418
    :try_start_0
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;->setPublicShuffleOrder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;Landroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 419
    monitor-exit p0

    return-void

    .line 417
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ConcatenatingMediaSource;
    .end local p1    # "shuffleOrder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ShuffleOrder;
    .end local p2    # "handler":Landroid/os/Handler;
    .end local p3    # "onCompletionAction":Ljava/lang/Runnable;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
