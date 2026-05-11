.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;
.super Ljava/lang/Object;
.source "HlsMediaPeriod.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker$PlaylistEventListener;


# instance fields
.field private final allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

.field private final allowChunklessPreparation:Z

.field private callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

.field private compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

.field private final compositeSequenceableLoaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;

.field private final dataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;

.field private final drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "*>;"
        }
    .end annotation
.end field

.field private enabledSampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

.field private final eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

.field private final extractorFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;

.field private final loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

.field private manifestUrlIndicesPerWrapper:[[I

.field private final mediaTransferListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

.field private final metadataType:I

.field private notifiedReadingStarted:Z

.field private pendingPrepareCount:I

.field private final playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

.field private sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

.field private final streamWrapperIndices:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final timestampAdjusterProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;

.field private trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

.field private final useSessionKeys:Z


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;ZIZ)V
    .locals 2
    .param p1, "extractorFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;
    .param p2, "playlistTracker"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;
    .param p3, "dataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;
    .param p4, "mediaTransferListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;
    .param p6, "loadErrorHandlingPolicy"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;
    .param p7, "eventDispatcher"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;
    .param p8, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .param p9, "compositeSequenceableLoaderFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;
    .param p10, "allowChunklessPreparation"    # Z
    .param p11, "metadataType"    # I
    .param p12, "useSessionKeys"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "*>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;",
            "ZIZ)V"
        }
    .end annotation

    .line 122
    .local p5, "drmSessionManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<*>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->extractorFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;

    .line 124
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    .line 125
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->dataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;

    .line 126
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->mediaTransferListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    .line 127
    iput-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    .line 128
    iput-object p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 129
    iput-object p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    .line 130
    iput-object p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

    .line 131
    iput-object p9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->compositeSequenceableLoaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;

    .line 132
    iput-boolean p10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->allowChunklessPreparation:Z

    .line 133
    iput p11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->metadataType:I

    .line 134
    iput-boolean p12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->useSessionKeys:Z

    .line 135
    const/4 v0, 0x0

    new-array v1, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    .line 136
    invoke-interface {p9, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;->createCompositeSequenceableLoader([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    .line 137
    new-instance v1, Ljava/util/IdentityHashMap;

    invoke-direct {v1}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->streamWrapperIndices:Ljava/util/IdentityHashMap;

    .line 138
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;-><init>()V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->timestampAdjusterProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;

    .line 139
    new-array v1, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    .line 140
    new-array v1, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    .line 141
    new-array v0, v0, [[I

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->manifestUrlIndicesPerWrapper:[[I

    .line 142
    invoke-virtual {p7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->mediaPeriodCreated()V

    .line 143
    return-void
.end method

.method private buildAndPrepareAudioSampleStreamWrappers(JLjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/Map;)V
    .locals 21
    .param p1, "positionUs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;",
            ">;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;",
            ">;",
            "Ljava/util/List<",
            "[I>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            ">;)V"
        }
    .end annotation

    .line 684
    .local p3, "audioRenditions":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;>;"
    .local p4, "sampleStreamWrappers":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;>;"
    .local p5, "manifestUrlsIndicesPerWrapper":Ljava/util/List;, "Ljava/util/List<[I>;"
    .local p6, "overridingDrmInitData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;>;"
    move-object/from16 v0, p3

    new-instance v1, Ljava/util/ArrayList;

    .line 685
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 686
    .local v1, "scratchPlaylistUrls":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/net/Uri;>;"
    new-instance v2, Ljava/util/ArrayList;

    .line 687
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 688
    .local v2, "scratchPlaylistFormats":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    new-instance v3, Ljava/util/ArrayList;

    .line 689
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 690
    .local v3, "scratchIndicesList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 691
    .local v4, "alreadyGroupedNames":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    const/4 v5, 0x0

    .line 692
    .local v5, "renditionByNameIndex":I
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_5

    .line 694
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;->name:Ljava/lang/String;

    .line 695
    .local v6, "name":Ljava/lang/String;
    invoke-virtual {v4, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 697
    move-object/from16 v13, p0

    move-object/from16 v9, p4

    move-object/from16 v12, p5

    goto/16 :goto_3

    .line 700
    :cond_0
    const/4 v7, 0x1

    .line 701
    .local v7, "renditionsHaveCodecs":Z
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 702
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 703
    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 705
    const/4 v8, 0x0

    .local v8, "renditionIndex":I
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-ge v8, v9, :cond_3

    .line 706
    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;

    iget-object v9, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;->name:Ljava/lang/String;

    invoke-static {v6, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 707
    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;

    .line 708
    .local v9, "rendition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 709
    iget-object v12, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;->url:Landroid/net/Uri;

    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 710
    iget-object v12, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 711
    iget-object v12, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v12, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    if-eqz v12, :cond_1

    goto :goto_2

    :cond_1
    move v10, v11

    :goto_2
    and-int/2addr v7, v10

    .line 705
    .end local v9    # "rendition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;
    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 715
    .end local v8    # "renditionIndex":I
    :cond_3
    new-array v8, v11, [Landroid/net/Uri;

    .line 718
    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNullTypeArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Landroid/net/Uri;

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    move-object v14, v8

    check-cast v14, [Landroid/net/Uri;

    new-array v8, v11, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 719
    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    move-object v15, v8

    check-cast v15, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 721
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v17

    .line 716
    const/4 v13, 0x1

    const/16 v16, 0x0

    move-object/from16 v12, p0

    move-wide/from16 v19, p1

    move-object/from16 v18, p6

    invoke-direct/range {v12 .. v20}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->buildSampleStreamWrapper(I[Landroid/net/Uri;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/util/List;Ljava/util/Map;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    move-result-object v8

    .line 724
    .local v8, "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->toArray(Ljava/util/List;)[I

    move-result-object v9

    move-object/from16 v12, p5

    invoke-interface {v12, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 725
    move-object/from16 v9, p4

    invoke-interface {v9, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 727
    move-object/from16 v13, p0

    iget-boolean v14, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->allowChunklessPreparation:Z

    if-eqz v14, :cond_4

    if-eqz v7, :cond_4

    .line 728
    new-array v14, v11, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 729
    .local v14, "renditionFormats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    new-array v10, v10, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    new-instance v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {v15, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    aput-object v15, v10, v11

    new-array v15, v11, [I

    invoke-virtual {v8, v10, v11, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->prepareWithMasterPlaylistInfo([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;I[I)V

    .line 693
    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "renditionsHaveCodecs":Z
    .end local v8    # "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    .end local v14    # "renditionFormats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :cond_4
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 692
    :cond_5
    move-object/from16 v13, p0

    move-object/from16 v9, p4

    move-object/from16 v12, p5

    .line 733
    .end local v5    # "renditionByNameIndex":I
    return-void
.end method

.method private buildAndPrepareMainSampleStreamWrapper(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;JLjava/util/List;Ljava/util/List;Ljava/util/Map;)V
    .locals 26
    .param p1, "masterPlaylist"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;
    .param p2, "positionUs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;",
            "J",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;",
            ">;",
            "Ljava/util/List<",
            "[I>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            ">;)V"
        }
    .end annotation

    .line 563
    .local p4, "sampleStreamWrappers":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;>;"
    .local p5, "manifestUrlIndicesPerWrapper":Ljava/util/List;, "Ljava/util/List<[I>;"
    .local p6, "overridingDrmInitData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;>;"
    move-object/from16 v0, p1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->variants:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 564
    .local v1, "variantTypes":[I
    const/4 v2, 0x0

    .line 565
    .local v2, "videoVariantCount":I
    const/4 v3, 0x0

    .line 566
    .local v3, "audioVariantCount":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->variants:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, -0x1

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-ge v4, v5, :cond_3

    .line 567
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->variants:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Variant;

    .line 568
    .local v5, "variant":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Variant;
    iget-object v9, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Variant;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 569
    .local v9, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    if-gtz v10, :cond_2

    iget-object v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    invoke-static {v10, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getCodecsOfType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_0

    goto :goto_1

    .line 572
    :cond_0
    iget-object v7, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    invoke-static {v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getCodecsOfType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_1

    .line 573
    aput v8, v1, v4

    .line 574
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 576
    :cond_1
    aput v6, v1, v4

    goto :goto_2

    .line 570
    :cond_2
    :goto_1
    aput v7, v1, v4

    .line 571
    add-int/lit8 v2, v2, 0x1

    .line 566
    .end local v5    # "variant":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Variant;
    .end local v9    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 579
    .end local v4    # "i":I
    :cond_3
    const/4 v4, 0x0

    .line 580
    .local v4, "useVideoVariantsOnly":Z
    const/4 v5, 0x0

    .line 581
    .local v5, "useNonAudioVariantsOnly":Z
    array-length v9, v1

    .line 582
    .local v9, "selectedVariantsCount":I
    if-lez v2, :cond_4

    .line 586
    const/4 v4, 0x1

    .line 587
    move v9, v2

    goto :goto_3

    .line 588
    :cond_4
    array-length v10, v1

    if-ge v3, v10, :cond_5

    .line 591
    const/4 v5, 0x1

    .line 592
    array-length v10, v1

    sub-int v9, v10, v3

    .line 594
    :cond_5
    :goto_3
    new-array v12, v9, [Landroid/net/Uri;

    .line 595
    .local v12, "selectedPlaylistUrls":[Landroid/net/Uri;
    new-array v13, v9, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 596
    .local v13, "selectedPlaylistFormats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    new-array v10, v9, [I

    .line 597
    .local v10, "selectedVariantIndices":[I
    const/4 v11, 0x0

    .line 598
    .local v11, "outIndex":I
    const/4 v14, 0x0

    move/from16 v19, v11

    .end local v11    # "outIndex":I
    .local v14, "i":I
    .local v19, "outIndex":I
    :goto_4
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->variants:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-ge v14, v11, :cond_9

    .line 599
    if-eqz v4, :cond_6

    aget v11, v1, v14

    if-ne v11, v7, :cond_8

    :cond_6
    if-eqz v5, :cond_7

    aget v11, v1, v14

    if-eq v11, v8, :cond_8

    .line 601
    :cond_7
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->variants:Ljava/util/List;

    invoke-interface {v11, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Variant;

    .line 602
    .local v11, "variant":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Variant;
    iget-object v15, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Variant;->url:Landroid/net/Uri;

    aput-object v15, v12, v19

    .line 603
    iget-object v15, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Variant;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    aput-object v15, v13, v19

    .line 604
    add-int/lit8 v15, v19, 0x1

    .end local v19    # "outIndex":I
    .local v15, "outIndex":I
    aput v14, v10, v19

    move/from16 v19, v15

    .line 598
    .end local v11    # "variant":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Variant;
    .end local v15    # "outIndex":I
    .restart local v19    # "outIndex":I
    :cond_8
    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    .line 607
    .end local v14    # "i":I
    :cond_9
    const/4 v11, 0x0

    aget-object v14, v13, v11

    iget-object v14, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    .line 608
    .local v14, "codecs":Ljava/lang/String;
    move-object v15, v14

    .end local v14    # "codecs":Ljava/lang/String;
    .local v15, "codecs":Ljava/lang/String;
    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->muxedAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-object/from16 v16, v15

    .end local v15    # "codecs":Ljava/lang/String;
    .local v16, "codecs":Ljava/lang/String;
    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->muxedCaptionFormats:Ljava/util/List;

    .line 609
    move/from16 v17, v11

    move-object v6, v10

    move-object/from16 v8, v16

    move/from16 v20, v17

    move-object/from16 v10, p0

    move-wide/from16 v17, p2

    move-object/from16 v16, p6

    .end local v10    # "selectedVariantIndices":[I
    .end local v16    # "codecs":Ljava/lang/String;
    .local v6, "selectedVariantIndices":[I
    .local v8, "codecs":Ljava/lang/String;
    invoke-direct/range {v10 .. v18}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->buildSampleStreamWrapper(I[Landroid/net/Uri;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/util/List;Ljava/util/Map;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    move-result-object v11

    .line 617
    .local v11, "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    move-object/from16 v10, p4

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 618
    move-object/from16 v14, p5

    invoke-interface {v14, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 619
    move-object/from16 v15, p0

    iget-boolean v7, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->allowChunklessPreparation:Z

    if-eqz v7, :cond_14

    if-eqz v8, :cond_14

    .line 620
    const/4 v7, 0x2

    invoke-static {v8, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getCodecsOfType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_a

    const/4 v7, 0x1

    goto :goto_5

    :cond_a
    move/from16 v7, v20

    .line 621
    .local v7, "variantsContainVideoCodecs":Z
    :goto_5
    move-object/from16 v16, v1

    const/4 v1, 0x1

    .end local v1    # "variantTypes":[I
    .local v16, "variantTypes":[I
    invoke-static {v8, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getCodecsOfType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v17

    if-eqz v17, :cond_b

    const/4 v1, 0x1

    goto :goto_6

    :cond_b
    move/from16 v1, v20

    .line 622
    .local v1, "variantsContainAudioCodecs":Z
    :goto_6
    new-instance v17, Ljava/util/ArrayList;

    invoke-direct/range {v17 .. v17}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v18, v17

    .line 623
    .local v18, "muxedTrackGroups":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;>;"
    if-eqz v7, :cond_11

    .line 624
    move/from16 v17, v1

    .end local v1    # "variantsContainAudioCodecs":Z
    .local v17, "variantsContainAudioCodecs":Z
    new-array v1, v9, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 625
    .local v1, "videoFormats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    const/16 v21, 0x0

    move/from16 v22, v2

    move/from16 v2, v21

    .local v2, "i":I
    .local v22, "videoVariantCount":I
    :goto_7
    move/from16 v21, v3

    .end local v3    # "audioVariantCount":I
    .local v21, "audioVariantCount":I
    array-length v3, v1

    if-ge v2, v3, :cond_c

    .line 626
    aget-object v3, v13, v2

    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->deriveVideoFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v3

    aput-object v3, v1, v2

    .line 625
    add-int/lit8 v2, v2, 0x1

    move/from16 v3, v21

    goto :goto_7

    .line 628
    .end local v2    # "i":I
    :cond_c
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    move-object/from16 v3, v18

    .end local v18    # "muxedTrackGroups":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;>;"
    .local v3, "muxedTrackGroups":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;>;"
    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 630
    if-eqz v17, :cond_f

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->muxedAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-nez v2, :cond_e

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->audios:Ljava/util/List;

    .line 631
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_d

    goto :goto_8

    :cond_d
    move-object/from16 v18, v1

    move/from16 v23, v4

    move/from16 v24, v5

    move-object/from16 v25, v6

    goto :goto_9

    .line 632
    :cond_e
    :goto_8
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-object/from16 v18, v1

    move/from16 v23, v4

    const/4 v1, 0x1

    .end local v1    # "videoFormats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v4    # "useVideoVariantsOnly":Z
    .local v18, "videoFormats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .local v23, "useVideoVariantsOnly":Z
    new-array v4, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    aget-object v1, v13, v20

    move/from16 v24, v5

    .end local v5    # "useNonAudioVariantsOnly":Z
    .local v24, "useNonAudioVariantsOnly":Z
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->muxedAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 634
    move-object/from16 v25, v6

    move/from16 v6, v20

    .end local v6    # "selectedVariantIndices":[I
    .local v25, "selectedVariantIndices":[I
    invoke-static {v1, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->deriveAudioFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v1

    aput-object v1, v4, v6

    invoke-direct {v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 632
    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 630
    .end local v18    # "videoFormats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v23    # "useVideoVariantsOnly":Z
    .end local v24    # "useNonAudioVariantsOnly":Z
    .end local v25    # "selectedVariantIndices":[I
    .restart local v1    # "videoFormats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .restart local v4    # "useVideoVariantsOnly":Z
    .restart local v5    # "useNonAudioVariantsOnly":Z
    .restart local v6    # "selectedVariantIndices":[I
    :cond_f
    move-object/from16 v18, v1

    move/from16 v23, v4

    move/from16 v24, v5

    move-object/from16 v25, v6

    .line 639
    .end local v1    # "videoFormats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v4    # "useVideoVariantsOnly":Z
    .end local v5    # "useNonAudioVariantsOnly":Z
    .end local v6    # "selectedVariantIndices":[I
    .restart local v18    # "videoFormats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .restart local v23    # "useVideoVariantsOnly":Z
    .restart local v24    # "useNonAudioVariantsOnly":Z
    .restart local v25    # "selectedVariantIndices":[I
    :goto_9
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->muxedCaptionFormats:Ljava/util/List;

    .line 640
    .local v1, "ccFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    if-eqz v1, :cond_10

    .line 641
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_a
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_10

    .line 642
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    const/4 v5, 0x1

    new-array v6, v5, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    const/16 v20, 0x0

    aput-object v5, v6, v20

    invoke-direct {v4, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 641
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 645
    .end local v1    # "ccFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    .end local v2    # "i":I
    .end local v18    # "videoFormats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :cond_10
    goto :goto_c

    .end local v17    # "variantsContainAudioCodecs":Z
    .end local v21    # "audioVariantCount":I
    .end local v22    # "videoVariantCount":I
    .end local v23    # "useVideoVariantsOnly":Z
    .end local v24    # "useNonAudioVariantsOnly":Z
    .end local v25    # "selectedVariantIndices":[I
    .local v1, "variantsContainAudioCodecs":Z
    .local v2, "videoVariantCount":I
    .local v3, "audioVariantCount":I
    .restart local v4    # "useVideoVariantsOnly":Z
    .restart local v5    # "useNonAudioVariantsOnly":Z
    .restart local v6    # "selectedVariantIndices":[I
    .local v18, "muxedTrackGroups":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;>;"
    :cond_11
    move/from16 v17, v1

    move/from16 v22, v2

    move/from16 v21, v3

    move/from16 v23, v4

    move/from16 v24, v5

    move-object/from16 v25, v6

    move-object/from16 v3, v18

    .end local v1    # "variantsContainAudioCodecs":Z
    .end local v2    # "videoVariantCount":I
    .end local v4    # "useVideoVariantsOnly":Z
    .end local v5    # "useNonAudioVariantsOnly":Z
    .end local v6    # "selectedVariantIndices":[I
    .end local v18    # "muxedTrackGroups":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;>;"
    .local v3, "muxedTrackGroups":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;>;"
    .restart local v17    # "variantsContainAudioCodecs":Z
    .restart local v21    # "audioVariantCount":I
    .restart local v22    # "videoVariantCount":I
    .restart local v23    # "useVideoVariantsOnly":Z
    .restart local v24    # "useNonAudioVariantsOnly":Z
    .restart local v25    # "selectedVariantIndices":[I
    if-eqz v17, :cond_13

    .line 647
    new-array v1, v9, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 648
    .local v1, "audioFormats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_b
    array-length v4, v1

    if-ge v2, v4, :cond_12

    .line 649
    aget-object v4, v13, v2

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->muxedAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 650
    const/4 v6, 0x1

    invoke-static {v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->deriveAudioFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v4

    aput-object v4, v1, v2

    .line 648
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 655
    .end local v2    # "i":I
    :cond_12
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 656
    .end local v1    # "audioFormats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    nop

    .line 661
    :goto_c
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    const/4 v5, 0x1

    new-array v2, v5, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 663
    const-string v4, "ID3"

    const-string v5, "application/id3"

    const/4 v6, 0x0

    const/4 v0, -0x1

    invoke-static {v4, v5, v6, v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    const/4 v6, 0x0

    aput-object v0, v2, v6

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 669
    .local v1, "id3TrackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 671
    new-array v0, v6, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    .line 672
    invoke-interface {v3, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    .line 674
    invoke-interface {v3, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    filled-new-array {v2}, [I

    move-result-object v2

    .line 671
    invoke-virtual {v11, v0, v6, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->prepareWithMasterPlaylistInfo([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;I[I)V

    goto :goto_d

    .line 658
    .end local v1    # "id3TrackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected codecs attribute: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 619
    .end local v7    # "variantsContainVideoCodecs":Z
    .end local v16    # "variantTypes":[I
    .end local v17    # "variantsContainAudioCodecs":Z
    .end local v21    # "audioVariantCount":I
    .end local v22    # "videoVariantCount":I
    .end local v23    # "useVideoVariantsOnly":Z
    .end local v24    # "useNonAudioVariantsOnly":Z
    .end local v25    # "selectedVariantIndices":[I
    .local v1, "variantTypes":[I
    .local v2, "videoVariantCount":I
    .local v3, "audioVariantCount":I
    .restart local v4    # "useVideoVariantsOnly":Z
    .restart local v5    # "useNonAudioVariantsOnly":Z
    .restart local v6    # "selectedVariantIndices":[I
    :cond_14
    move-object/from16 v16, v1

    move/from16 v22, v2

    move/from16 v21, v3

    move/from16 v23, v4

    move/from16 v24, v5

    move-object/from16 v25, v6

    .line 676
    .end local v1    # "variantTypes":[I
    .end local v2    # "videoVariantCount":I
    .end local v3    # "audioVariantCount":I
    .end local v4    # "useVideoVariantsOnly":Z
    .end local v5    # "useNonAudioVariantsOnly":Z
    .end local v6    # "selectedVariantIndices":[I
    .restart local v16    # "variantTypes":[I
    .restart local v21    # "audioVariantCount":I
    .restart local v22    # "videoVariantCount":I
    .restart local v23    # "useVideoVariantsOnly":Z
    .restart local v24    # "useNonAudioVariantsOnly":Z
    .restart local v25    # "selectedVariantIndices":[I
    :goto_d
    return-void
.end method

.method private buildAndPrepareSampleStreamWrappers(J)V
    .locals 19
    .param p1, "positionUs"    # J

    .line 466
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->getMasterPlaylist()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;

    .line 468
    .local v1, "masterPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;
    iget-boolean v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->useSessionKeys:Z

    if-eqz v2, :cond_0

    .line 469
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->sessionKeyDrmInitData:Ljava/util/List;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->deriveOverridingDrmInitData(Ljava/util/List;)Ljava/util/Map;

    move-result-object v2

    move-object v6, v2

    goto :goto_0

    .line 470
    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v2

    move-object v6, v2

    :goto_0
    nop

    .line 472
    .local v6, "overridingDrmInitData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;>;"
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->variants:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v9, 0x1

    xor-int/2addr v2, v9

    move v10, v2

    .line 473
    .local v10, "hasVariants":Z
    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->audios:Ljava/util/List;

    .line 474
    .local v7, "audioRenditions":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;>;"
    iget-object v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->subtitles:Ljava/util/List;

    .line 476
    .local v11, "subtitleRenditions":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;>;"
    const/4 v12, 0x0

    iput v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->pendingPrepareCount:I

    .line 477
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 478
    .local v4, "sampleStreamWrappers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;>;"
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 480
    .local v5, "manifestUrlIndicesPerWrapper":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[I>;"
    if-eqz v10, :cond_1

    .line 481
    move-wide/from16 v2, p1

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->buildAndPrepareMainSampleStreamWrapper(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;JLjava/util/List;Ljava/util/List;Ljava/util/Map;)V

    move-object v13, v1

    .end local v1    # "masterPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;
    .local v13, "masterPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;
    goto :goto_1

    .line 480
    .end local v13    # "masterPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;
    .restart local v1    # "masterPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;
    :cond_1
    move-object v13, v1

    .line 491
    .end local v1    # "masterPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;
    .restart local v13    # "masterPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;
    :goto_1
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object v3, v7

    .end local v7    # "audioRenditions":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;>;"
    .local v3, "audioRenditions":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;>;"
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->buildAndPrepareAudioSampleStreamWrappers(JLjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/Map;)V

    .line 499
    move-object v14, v3

    move-object v15, v4

    .end local v3    # "audioRenditions":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;>;"
    .end local v4    # "sampleStreamWrappers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;>;"
    .local v14, "audioRenditions":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;>;"
    .local v15, "sampleStreamWrappers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_2
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 500
    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;

    .line 501
    .local v1, "subtitleRendition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;
    new-array v2, v9, [Landroid/net/Uri;

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;->url:Landroid/net/Uri;

    aput-object v3, v2, v12

    new-array v3, v9, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    aput-object v4, v3, v12

    .line 507
    move-object v4, v5

    .end local v5    # "manifestUrlIndicesPerWrapper":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[I>;"
    .local v4, "manifestUrlIndicesPerWrapper":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[I>;"
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    .line 502
    move-object v7, v1

    .end local v1    # "subtitleRendition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;
    .local v7, "subtitleRendition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;
    const/4 v1, 0x3

    move-object v8, v4

    .end local v4    # "manifestUrlIndicesPerWrapper":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[I>;"
    .local v8, "manifestUrlIndicesPerWrapper":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[I>;"
    const/4 v4, 0x0

    move/from16 v17, v0

    move-object/from16 v18, v7

    move/from16 v16, v12

    move-object/from16 v0, p0

    move-object v12, v8

    move-wide/from16 v7, p1

    .end local v0    # "i":I
    .end local v7    # "subtitleRendition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;
    .end local v8    # "manifestUrlIndicesPerWrapper":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[I>;"
    .local v12, "manifestUrlIndicesPerWrapper":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[I>;"
    .local v17, "i":I
    .local v18, "subtitleRendition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;
    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->buildSampleStreamWrapper(I[Landroid/net/Uri;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/util/List;Ljava/util/Map;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    move-result-object v1

    .line 510
    .local v1, "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    filled-new-array/range {v17 .. v17}, [I

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 511
    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 512
    new-array v2, v9, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    new-array v4, v9, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-object/from16 v7, v18

    .end local v18    # "subtitleRendition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;
    .restart local v7    # "subtitleRendition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;
    iget-object v5, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    aput-object v5, v4, v16

    invoke-direct {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    aput-object v3, v2, v16

    move/from16 v3, v16

    new-array v4, v3, [I

    invoke-virtual {v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->prepareWithMasterPlaylistInfo([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;I[I)V

    .line 499
    .end local v1    # "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    .end local v7    # "subtitleRendition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Rendition;
    add-int/lit8 v1, v17, 0x1

    move v0, v1

    move-object v5, v12

    move v12, v3

    .end local v17    # "i":I
    .local v1, "i":I
    goto :goto_2

    .end local v1    # "i":I
    .end local v12    # "manifestUrlIndicesPerWrapper":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[I>;"
    .restart local v0    # "i":I
    .restart local v5    # "manifestUrlIndicesPerWrapper":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[I>;"
    :cond_2
    move/from16 v17, v0

    move v3, v12

    move-object/from16 v0, p0

    move-object v12, v5

    .line 517
    .end local v0    # "i":I
    .end local v5    # "manifestUrlIndicesPerWrapper":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[I>;"
    .restart local v12    # "manifestUrlIndicesPerWrapper":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[I>;"
    new-array v1, v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    .line 518
    new-array v1, v3, [[I

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->manifestUrlIndicesPerWrapper:[[I

    .line 519
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    array-length v1, v1

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->pendingPrepareCount:I

    .line 521
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    aget-object v1, v1, v3

    invoke-virtual {v1, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->setIsTimestampMaster(Z)V

    .line 522
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    array-length v2, v1

    :goto_3
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 523
    .local v4, "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->continuePreparing()V

    .line 522
    .end local v4    # "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 526
    :cond_3
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    .line 527
    return-void
.end method

.method private buildSampleStreamWrapper(I[Landroid/net/Uri;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/util/List;Ljava/util/Map;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    .locals 13
    .param p1, "trackType"    # I
    .param p2, "playlistUrls"    # [Landroid/net/Uri;
    .param p3, "playlistFormats"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p4, "muxedAudioFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p7, "positionUs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[",
            "Landroid/net/Uri;",
            "[",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            ">;J)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;"
        }
    .end annotation

    .line 743
    .local p5, "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    .local p6, "overridingDrmInitData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;>;"
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->extractorFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->dataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;

    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->mediaTransferListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->timestampAdjusterProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;

    move-object v6, p2

    move-object/from16 v7, p3

    move-object/from16 v11, p5

    invoke-direct/range {v3 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;[Landroid/net/Uri;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;Ljava/util/List;)V

    .line 753
    .local v3, "defaultChunkSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    iget-object v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    iget v12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->metadataType:I

    move-object v2, p0

    move v1, p1

    move-object/from16 v8, p4

    move-object/from16 v4, p6

    move-wide/from16 v6, p7

    invoke-direct/range {v0 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;-><init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper$Callback;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;Ljava/util/Map;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;I)V

    return-object v0
.end method

.method private static deriveAudioFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 22
    .param p0, "variantFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p1, "mediaTagFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p2, "isPrimaryTrackInVariant"    # Z

    .line 816
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, -0x1

    .line 817
    .local v2, "channelCount":I
    const/4 v3, 0x0

    .line 818
    .local v3, "selectionFlags":I
    const/4 v4, 0x0

    .line 819
    .local v4, "roleFlags":I
    const/4 v5, 0x0

    .line 820
    .local v5, "language":Ljava/lang/String;
    const/4 v6, 0x0

    .line 821
    .local v6, "label":Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 822
    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    .line 823
    .local v7, "codecs":Ljava/lang/String;
    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 824
    .local v8, "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    .line 825
    iget v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    .line 826
    iget v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    .line 827
    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    .line 828
    iget-object v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    move/from16 v16, v2

    move/from16 v19, v3

    move/from16 v20, v4

    move-object/from16 v21, v5

    move-object v10, v6

    move-object v13, v7

    move-object v14, v8

    goto :goto_0

    .line 830
    .end local v7    # "codecs":Ljava/lang/String;
    .end local v8    # "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    :cond_0
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    const/4 v8, 0x1

    invoke-static {v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getCodecsOfType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    .line 831
    .restart local v7    # "codecs":Ljava/lang/String;
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 832
    .restart local v8    # "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    if-eqz p2, :cond_1

    .line 833
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    .line 834
    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    .line 835
    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    .line 836
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    .line 837
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    move/from16 v16, v2

    move/from16 v19, v3

    move/from16 v20, v4

    move-object/from16 v21, v5

    move-object v10, v6

    move-object v13, v7

    move-object v14, v8

    goto :goto_0

    .line 832
    :cond_1
    move/from16 v16, v2

    move/from16 v19, v3

    move/from16 v20, v4

    move-object/from16 v21, v5

    move-object v10, v6

    move-object v13, v7

    move-object v14, v8

    .line 840
    .end local v2    # "channelCount":I
    .end local v3    # "selectionFlags":I
    .end local v4    # "roleFlags":I
    .end local v5    # "language":Ljava/lang/String;
    .end local v6    # "label":Ljava/lang/String;
    .end local v7    # "codecs":Ljava/lang/String;
    .end local v8    # "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .local v10, "label":Ljava/lang/String;
    .local v13, "codecs":Ljava/lang/String;
    .local v14, "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .local v16, "channelCount":I
    .local v19, "selectionFlags":I
    .local v20, "roleFlags":I
    .local v21, "language":Ljava/lang/String;
    :goto_0
    invoke-static {v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->getMediaMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 841
    .local v12, "sampleMimeType":Ljava/lang/String;
    if-eqz p2, :cond_2

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    goto :goto_1

    :cond_2
    const/4 v2, -0x1

    :goto_1
    move v15, v2

    .line 842
    .local v15, "bitrate":I
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    const/16 v17, -0x1

    const/16 v18, 0x0

    invoke-static/range {v9 .. v21}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createAudioContainerFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;IIILjava/util/List;IILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v2

    return-object v2
.end method

.method private static deriveOverridingDrmInitData(Ljava/util/List;)Ljava/util/Map;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            ">;"
        }
    .end annotation

    .line 769
    .local p0, "sessionKeyDrmInitData":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 770
    .local v0, "mutableSessionKeyDrmInitData":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;>;"
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 771
    .local v1, "drmInitDataBySchemeType":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 772
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 773
    .local v3, "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    iget-object v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    .line 778
    .local v4, "scheme":Ljava/lang/String;
    add-int/lit8 v5, v2, 0x1

    .line 779
    .local v5, "j":I
    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_1

    .line 780
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 781
    .local v6, "nextDrmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    iget-object v7, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    invoke-static {v7, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 782
    invoke-virtual {v3, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->merge(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    move-result-object v3

    .line 783
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_2

    .line 785
    :cond_0
    add-int/lit8 v5, v5, 0x1

    .line 787
    .end local v6    # "nextDrmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    :goto_2
    goto :goto_1

    .line 788
    :cond_1
    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 771
    .end local v3    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .end local v4    # "scheme":Ljava/lang/String;
    .end local v5    # "j":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 790
    .end local v2    # "i":I
    :cond_2
    return-object v1
.end method

.method private static deriveVideoFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 15
    .param p0, "variantFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 794
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getCodecsOfType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    .line 795
    .local v6, "codecs":Ljava/lang/String;
    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->getMediaMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 796
    .local v5, "sampleMimeType":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->label:Ljava/lang/String;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->containerMimeType:Ljava/lang/String;

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    iget v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    iget v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    iget v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    iget v13, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    iget v14, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->roleFlags:I

    const/4 v12, 0x0

    invoke-static/range {v2 .. v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createVideoContainerFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;IIIFLjava/util/List;II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public continueLoading(J)Z
    .locals 5
    .param p1, "positionUs"    # J

    .line 356
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    if-nez v0, :cond_1

    .line 358
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    .line 359
    .local v4, "wrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->continuePreparing()V

    .line 358
    .end local v4    # "wrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 361
    :cond_0
    return v2

    .line 363
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;->continueLoading(J)Z

    move-result v0

    return v0
.end method

.method public discardBuffer(JZ)V
    .locals 4
    .param p1, "positionUs"    # J
    .param p3, "toKeyframe"    # Z

    .line 344
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 345
    .local v3, "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    invoke-virtual {v3, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->discardBuffer(JZ)V

    .line 344
    .end local v3    # "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 347
    :cond_0
    return-void
.end method

.method public getAdjustedSeekPositionUs(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)J
    .locals 0
    .param p1, "positionUs"    # J
    .param p3, "seekParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 409
    return-wide p1
.end method

.method public getBufferedPositionUs()J
    .locals 2

    .line 388
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;->getBufferedPositionUs()J

    move-result-wide v0

    return-wide v0
.end method

.method public getNextLoadPositionUs()J
    .locals 2

    .line 374
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;->getNextLoadPositionUs()J

    move-result-wide v0

    return-wide v0
.end method

.method public getStreamKeys(Ljava/util/List;)Ljava/util/List;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;",
            ">;"
        }
    .end annotation

    .line 180
    .local p1, "trackSelections":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;>;"
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->getMasterPlaylist()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;

    .line 181
    .local v1, "masterPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->variants:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    .line 182
    .local v2, "hasVariants":Z
    const/4 v4, 0x0

    if-eqz v2, :cond_0

    move v5, v3

    goto :goto_0

    :cond_0
    move v5, v4

    .line 184
    .local v5, "audioWrapperOffset":I
    :goto_0
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    array-length v6, v6

    iget-object v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->subtitles:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v6, v7

    .line 189
    .local v6, "subtitleWrapperOffset":I
    if-eqz v2, :cond_1

    .line 190
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    aget-object v7, v7, v4

    .line 191
    .local v7, "mainWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->manifestUrlIndicesPerWrapper:[[I

    aget-object v8, v8, v4

    .line 192
    .local v8, "mainWrapperVariantIndices":[I
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v9

    .line 193
    .local v9, "mainWrapperTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->getPrimaryTrackGroupIndex()I

    move-result v7

    .line 194
    .local v7, "mainWrapperPrimaryGroupIndex":I
    goto :goto_1

    .line 195
    .end local v7    # "mainWrapperPrimaryGroupIndex":I
    .end local v8    # "mainWrapperVariantIndices":[I
    .end local v9    # "mainWrapperTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    :cond_1
    new-array v8, v4, [I

    .line 196
    .restart local v8    # "mainWrapperVariantIndices":[I
    sget-object v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 197
    .restart local v9    # "mainWrapperTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    const/4 v7, 0x0

    .line 200
    .restart local v7    # "mainWrapperPrimaryGroupIndex":I
    :goto_1
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 201
    .local v10, "streamKeys":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;>;"
    const/4 v11, 0x0

    .line 202
    .local v11, "needsPrimaryTrackGroupSelection":Z
    const/4 v12, 0x0

    .line 203
    .local v12, "hasPrimaryTrackGroupSelection":Z
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_9

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 204
    .local v14, "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    invoke-interface {v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getTrackGroup()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v15

    .line 205
    .local v15, "trackSelectionGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    invoke-virtual {v9, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->indexOf(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)I

    move-result v3

    .line 206
    .local v3, "mainWrapperTrackGroupIndex":I
    const/4 v4, -0x1

    if-eq v3, v4, :cond_4

    .line 207
    if-ne v3, v7, :cond_3

    .line 209
    const/4 v4, 0x1

    .line 210
    .end local v12    # "hasPrimaryTrackGroupSelection":Z
    .local v4, "hasPrimaryTrackGroupSelection":Z
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_3
    move/from16 v17, v2

    .end local v2    # "hasVariants":Z
    .local v17, "hasVariants":Z
    invoke-interface {v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->length()I

    move-result v2

    if-ge v12, v2, :cond_2

    .line 211
    invoke-interface {v14, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getIndexInTrackGroup(I)I

    move-result v2

    aget v2, v8, v2

    .line 212
    .local v2, "variantIndex":I
    move/from16 v18, v3

    .end local v3    # "mainWrapperTrackGroupIndex":I
    .local v18, "mainWrapperTrackGroupIndex":I
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;

    move/from16 v19, v4

    const/4 v4, 0x0

    .end local v4    # "hasPrimaryTrackGroupSelection":Z
    .local v19, "hasPrimaryTrackGroupSelection":Z
    invoke-direct {v3, v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;-><init>(II)V

    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 210
    .end local v2    # "variantIndex":I
    add-int/lit8 v12, v12, 0x1

    move/from16 v2, v17

    move/from16 v3, v18

    move/from16 v4, v19

    goto :goto_3

    .end local v18    # "mainWrapperTrackGroupIndex":I
    .end local v19    # "hasPrimaryTrackGroupSelection":Z
    .restart local v3    # "mainWrapperTrackGroupIndex":I
    .restart local v4    # "hasPrimaryTrackGroupSelection":Z
    :cond_2
    move/from16 v18, v3

    move/from16 v19, v4

    .end local v3    # "mainWrapperTrackGroupIndex":I
    .end local v4    # "hasPrimaryTrackGroupSelection":Z
    .restart local v18    # "mainWrapperTrackGroupIndex":I
    .restart local v19    # "hasPrimaryTrackGroupSelection":Z
    move/from16 v12, v19

    move/from16 v19, v5

    .end local v12    # "i":I
    goto/16 :goto_7

    .line 216
    .end local v17    # "hasVariants":Z
    .end local v18    # "mainWrapperTrackGroupIndex":I
    .end local v19    # "hasPrimaryTrackGroupSelection":Z
    .local v2, "hasVariants":Z
    .restart local v3    # "mainWrapperTrackGroupIndex":I
    .local v12, "hasPrimaryTrackGroupSelection":Z
    :cond_3
    move/from16 v17, v2

    move/from16 v18, v3

    .end local v2    # "hasVariants":Z
    .end local v3    # "mainWrapperTrackGroupIndex":I
    .restart local v17    # "hasVariants":Z
    .restart local v18    # "mainWrapperTrackGroupIndex":I
    const/4 v2, 0x1

    move v11, v2

    move/from16 v19, v5

    .end local v11    # "needsPrimaryTrackGroupSelection":Z
    .local v2, "needsPrimaryTrackGroupSelection":Z
    goto :goto_7

    .line 220
    .end local v17    # "hasVariants":Z
    .end local v18    # "mainWrapperTrackGroupIndex":I
    .local v2, "hasVariants":Z
    .restart local v3    # "mainWrapperTrackGroupIndex":I
    .restart local v11    # "needsPrimaryTrackGroupSelection":Z
    :cond_4
    move/from16 v17, v2

    move/from16 v18, v3

    .end local v2    # "hasVariants":Z
    .end local v3    # "mainWrapperTrackGroupIndex":I
    .restart local v17    # "hasVariants":Z
    .restart local v18    # "mainWrapperTrackGroupIndex":I
    move v2, v5

    .local v2, "i":I
    :goto_4
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    array-length v3, v3

    if-ge v2, v3, :cond_8

    .line 221
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v3

    .line 222
    .local v3, "wrapperTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    move/from16 v19, v5

    .end local v5    # "audioWrapperOffset":I
    .local v19, "audioWrapperOffset":I
    invoke-virtual {v3, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->indexOf(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)I

    move-result v5

    .line 223
    .local v5, "selectedTrackGroupIndex":I
    if-eq v5, v4, :cond_7

    .line 225
    if-ge v2, v6, :cond_5

    .line 226
    const/4 v4, 0x1

    goto :goto_5

    .line 227
    :cond_5
    const/4 v4, 0x2

    :goto_5
    nop

    .line 228
    .local v4, "groupIndexType":I
    move/from16 v20, v2

    .end local v2    # "i":I
    .local v20, "i":I
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->manifestUrlIndicesPerWrapper:[[I

    aget-object v2, v2, v20

    .line 229
    .local v2, "selectedWrapperUrlIndices":[I
    const/16 v21, 0x0

    move/from16 v0, v21

    .local v0, "trackIndex":I
    :goto_6
    move-object/from16 v21, v2

    .end local v2    # "selectedWrapperUrlIndices":[I
    .local v21, "selectedWrapperUrlIndices":[I
    invoke-interface {v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->length()I

    move-result v2

    if-ge v0, v2, :cond_6

    .line 230
    nop

    .line 231
    invoke-interface {v14, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getIndexInTrackGroup(I)I

    move-result v2

    aget v2, v21, v2

    .line 232
    .local v2, "renditionIndex":I
    move/from16 v22, v0

    .end local v0    # "trackIndex":I
    .local v22, "trackIndex":I
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;

    invoke-direct {v0, v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;-><init>(II)V

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    .end local v2    # "renditionIndex":I
    add-int/lit8 v0, v22, 0x1

    move-object/from16 v2, v21

    .end local v22    # "trackIndex":I
    .restart local v0    # "trackIndex":I
    goto :goto_6

    :cond_6
    move/from16 v22, v0

    .line 234
    .end local v0    # "trackIndex":I
    goto :goto_7

    .line 223
    .end local v4    # "groupIndexType":I
    .end local v20    # "i":I
    .end local v21    # "selectedWrapperUrlIndices":[I
    .local v2, "i":I
    :cond_7
    move/from16 v20, v2

    .line 220
    .end local v2    # "i":I
    .end local v3    # "wrapperTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .end local v5    # "selectedTrackGroupIndex":I
    .restart local v20    # "i":I
    add-int/lit8 v2, v20, 0x1

    move-object/from16 v0, p0

    move/from16 v5, v19

    .end local v20    # "i":I
    .restart local v2    # "i":I
    goto :goto_4

    .end local v19    # "audioWrapperOffset":I
    .local v5, "audioWrapperOffset":I
    :cond_8
    move/from16 v20, v2

    move/from16 v19, v5

    .line 238
    .end local v2    # "i":I
    .end local v5    # "audioWrapperOffset":I
    .end local v14    # "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .end local v15    # "trackSelectionGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .end local v18    # "mainWrapperTrackGroupIndex":I
    .restart local v19    # "audioWrapperOffset":I
    :goto_7
    move-object/from16 v0, p0

    move/from16 v2, v17

    move/from16 v5, v19

    const/4 v3, 0x1

    const/4 v4, 0x0

    goto/16 :goto_2

    .line 239
    .end local v17    # "hasVariants":Z
    .end local v19    # "audioWrapperOffset":I
    .local v2, "hasVariants":Z
    .restart local v5    # "audioWrapperOffset":I
    :cond_9
    move/from16 v17, v2

    move/from16 v19, v5

    .end local v2    # "hasVariants":Z
    .end local v5    # "audioWrapperOffset":I
    .restart local v17    # "hasVariants":Z
    .restart local v19    # "audioWrapperOffset":I
    if-eqz v11, :cond_c

    if-nez v12, :cond_c

    .line 242
    const/16 v16, 0x0

    aget v0, v8, v16

    .line 243
    .local v0, "lowestBitrateIndex":I
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->variants:Ljava/util/List;

    aget v3, v8, v16

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Variant;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Variant;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    .line 244
    .local v2, "lowestBitrate":I
    const/4 v3, 0x1

    .local v3, "i":I
    :goto_8
    array-length v4, v8

    if-ge v3, v4, :cond_b

    .line 245
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->variants:Ljava/util/List;

    aget v5, v8, v3

    .line 246
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Variant;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist$Variant;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    .line 247
    .local v4, "variantBitrate":I
    if-ge v4, v2, :cond_a

    .line 248
    move v2, v4

    .line 249
    aget v0, v8, v3

    .line 244
    .end local v4    # "variantBitrate":I
    :cond_a
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 252
    .end local v3    # "i":I
    :cond_b
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;-><init>(II)V

    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 254
    .end local v0    # "lowestBitrateIndex":I
    .end local v2    # "lowestBitrate":I
    :cond_c
    return-object v10
.end method

.method public getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .locals 1

    .line 171
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    return-object v0
.end method

.method public isLoading()Z
    .locals 1

    .line 369
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;->isLoading()Z

    move-result v0

    return v0
.end method

.method public maybeThrowPrepareError()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 163
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 164
    .local v3, "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->maybeThrowPrepareError()V

    .line 163
    .end local v3    # "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 166
    :cond_0
    return-void
.end method

.method public bridge synthetic onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V
    .locals 0

    .line 63
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;)V

    return-void
.end method

.method public onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;)V
    .locals 1
    .param p1, "sampleStreamWrapper"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    .line 443
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-interface {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    .line 444
    return-void
.end method

.method public onPlaylistChanged()V
    .locals 1

    .line 450
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-interface {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    .line 451
    return-void
.end method

.method public onPlaylistError(Landroid/net/Uri;J)Z
    .locals 6
    .param p1, "url"    # Landroid/net/Uri;
    .param p2, "blacklistDurationMs"    # J

    .line 455
    const/4 v0, 0x1

    .line 456
    .local v0, "noBlacklistingFailure":Z
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 457
    .local v4, "streamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    invoke-virtual {v4, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->onPlaylistError(Landroid/net/Uri;J)Z

    move-result v5

    and-int/2addr v0, v5

    .line 456
    .end local v4    # "streamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 459
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-interface {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    .line 460
    return v0
.end method

.method public onPlaylistRefreshRequired(Landroid/net/Uri;)V
    .locals 1
    .param p1, "url"    # Landroid/net/Uri;

    .line 438
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->refreshPlaylist(Landroid/net/Uri;)V

    .line 439
    return-void
.end method

.method public onPrepared()V
    .locals 11

    .line 416
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->pendingPrepareCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->pendingPrepareCount:I

    if-lez v0, :cond_0

    .line 417
    return-void

    .line 420
    :cond_0
    const/4 v0, 0x0

    .line 421
    .local v0, "totalTrackGroupCount":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    .line 422
    .local v5, "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v6

    iget v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    add-int/2addr v0, v6

    .line 421
    .end local v5    # "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 424
    :cond_1
    new-array v1, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    .line 425
    .local v1, "trackGroupArray":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    const/4 v2, 0x0

    .line 426
    .local v2, "trackGroupIndex":I
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    array-length v5, v4

    :goto_1
    if-ge v3, v5, :cond_3

    aget-object v6, v4, v3

    .line 427
    .local v6, "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v7

    iget v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    .line 428
    .local v7, "wrapperTrackGroupCount":I
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_2
    if-ge v8, v7, :cond_2

    .line 429
    add-int/lit8 v9, v2, 0x1

    .end local v2    # "trackGroupIndex":I
    .local v9, "trackGroupIndex":I
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v10

    invoke-virtual {v10, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v10

    aput-object v10, v1, v2

    .line 428
    add-int/lit8 v8, v8, 0x1

    move v2, v9

    goto :goto_2

    .line 426
    .end local v6    # "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    .end local v7    # "wrapperTrackGroupCount":I
    .end local v8    # "j":I
    .end local v9    # "trackGroupIndex":I
    .restart local v2    # "trackGroupIndex":I
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 432
    :cond_3
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    invoke-direct {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)V

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 433
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-interface {v3, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onPrepared(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    .line 434
    return-void
.end method

.method public prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;J)V
    .locals 1
    .param p1, "callback"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;
    .param p2, "positionUs"    # J

    .line 156
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    .line 157
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->addListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker$PlaylistEventListener;)V

    .line 158
    invoke-direct {p0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->buildAndPrepareSampleStreamWrappers(J)V

    .line 159
    return-void
.end method

.method public readDiscontinuity()J
    .locals 2

    .line 379
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->notifiedReadingStarted:Z

    if-nez v0, :cond_0

    .line 380
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->readingStarted()V

    .line 381
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->notifiedReadingStarted:Z

    .line 383
    :cond_0
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0
.end method

.method public reevaluateBuffer(J)V
    .locals 1
    .param p1, "positionUs"    # J

    .line 351
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;->reevaluateBuffer(J)V

    .line 352
    return-void
.end method

.method public release()V
    .locals 4

    .line 146
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->removeListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker$PlaylistEventListener;)V

    .line 147
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 148
    .local v3, "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->release()V

    .line 147
    .end local v3    # "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 150
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    .line 151
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->mediaPeriodReleased()V

    .line 152
    return-void
.end method

.method public seekToUs(J)J
    .locals 3
    .param p1, "positionUs"    # J

    .line 393
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    array-length v0, v0

    if-lez v0, :cond_1

    .line 396
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0, p1, p2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->seekToUs(JZ)Z

    move-result v0

    .line 397
    .local v0, "forceReset":Z
    const/4 v1, 0x1

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    array-length v2, v2

    if-ge v1, v2, :cond_0

    .line 398
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    aget-object v2, v2, v1

    invoke-virtual {v2, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->seekToUs(JZ)Z

    .line 397
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 400
    .end local v1    # "i":I
    :cond_0
    if-eqz v0, :cond_1

    .line 401
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->timestampAdjusterProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;->reset()V

    .line 404
    .end local v0    # "forceReset":Z
    :cond_1
    return-wide p1
.end method

.method public selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;[Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;[ZJ)J
    .locals 20
    .param p1, "selections"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .param p2, "mayRetainStreamFlags"    # [Z
    .param p3, "streams"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    .param p4, "streamResetFlags"    # [Z
    .param p5, "positionUs"    # J

    .line 265
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    array-length v3, v1

    new-array v3, v3, [I

    .line 266
    .local v3, "streamChildIndices":[I
    array-length v4, v1

    new-array v4, v4, [I

    .line 267
    .local v4, "selectionChildIndices":[I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    array-length v6, v1

    if-ge v5, v6, :cond_3

    .line 268
    aget-object v6, v2, v5

    const/4 v7, -0x1

    if-nez v6, :cond_0

    move v6, v7

    goto :goto_1

    .line 269
    :cond_0
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->streamWrapperIndices:Ljava/util/IdentityHashMap;

    aget-object v8, v2, v5

    invoke-virtual {v6, v8}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    :goto_1
    aput v6, v3, v5

    .line 270
    aput v7, v4, v5

    .line 271
    aget-object v6, v1, v5

    if-eqz v6, :cond_2

    .line 272
    aget-object v6, v1, v5

    invoke-interface {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getTrackGroup()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v6

    .line 273
    .local v6, "trackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_2
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    array-length v9, v9

    if-ge v8, v9, :cond_2

    .line 274
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    aget-object v9, v9, v8

    invoke-virtual {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v9

    invoke-virtual {v9, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->indexOf(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)I

    move-result v9

    if-eq v9, v7, :cond_1

    .line 275
    aput v8, v4, v5

    .line 276
    goto :goto_3

    .line 273
    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 267
    .end local v6    # "trackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .end local v8    # "j":I
    :cond_2
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 282
    .end local v5    # "i":I
    :cond_3
    const/4 v5, 0x0

    .line 283
    .local v5, "forceReset":Z
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->streamWrapperIndices:Ljava/util/IdentityHashMap;

    invoke-virtual {v6}, Ljava/util/IdentityHashMap;->clear()V

    .line 285
    array-length v6, v1

    new-array v6, v6, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 286
    .local v6, "newStreams":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    array-length v7, v1

    new-array v11, v7, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 287
    .local v11, "childStreams":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    array-length v7, v1

    new-array v9, v7, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 288
    .local v9, "childSelections":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    const/4 v7, 0x0

    .line 289
    .local v7, "newEnabledSampleStreamWrapperCount":I
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    array-length v8, v8

    new-array v8, v8, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    .line 291
    .local v8, "newEnabledSampleStreamWrappers":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    const/4 v10, 0x0

    move v15, v5

    move v5, v10

    .local v5, "i":I
    .local v15, "forceReset":Z
    :goto_4
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    array-length v10, v10

    const/4 v12, 0x0

    if-ge v5, v10, :cond_f

    .line 292
    const/4 v10, 0x0

    .local v10, "j":I
    :goto_5
    array-length v13, v1

    if-ge v10, v13, :cond_6

    .line 293
    aget v13, v3, v10

    const/4 v14, 0x0

    if-ne v13, v5, :cond_4

    aget-object v13, v2, v10

    goto :goto_6

    :cond_4
    move-object v13, v14

    :goto_6
    aput-object v13, v11, v10

    .line 294
    aget v13, v4, v10

    if-ne v13, v5, :cond_5

    aget-object v14, v1, v10

    :cond_5
    aput-object v14, v9, v10

    .line 292
    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    .line 296
    .end local v10    # "j":I
    :cond_6
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->sampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    aget-object v10, v10, v5

    .line 297
    .local v10, "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    move-wide/from16 v13, p5

    move-object/from16 v16, v3

    move-object v3, v8

    move-object v8, v10

    move/from16 v17, v12

    move-object/from16 v10, p2

    move-object/from16 v12, p4

    .end local v10    # "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    .local v3, "newEnabledSampleStreamWrappers":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    .local v8, "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    .local v16, "streamChildIndices":[I
    invoke-virtual/range {v8 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;[Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;[ZJZ)Z

    move-result v18

    .line 299
    .local v18, "wasReset":Z
    const/4 v10, 0x0

    .line 300
    .local v10, "wrapperEnabled":Z
    const/4 v12, 0x0

    .local v12, "j":I
    :goto_7
    array-length v13, v1

    if-ge v12, v13, :cond_a

    .line 301
    aget-object v13, v11, v12

    .line 302
    .local v13, "childStream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    aget v14, v4, v12

    if-ne v14, v5, :cond_7

    .line 304
    invoke-static {v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 305
    aput-object v13, v6, v12

    .line 306
    const/4 v10, 0x1

    .line 307
    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->streamWrapperIndices:Ljava/util/IdentityHashMap;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v14, v13, v1}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    .line 308
    :cond_7
    aget v1, v16, v12

    if-ne v1, v5, :cond_9

    .line 310
    if-nez v13, :cond_8

    const/16 v19, 0x1

    goto :goto_8

    :cond_8
    move/from16 v19, v17

    :goto_8
    invoke-static/range {v19 .. v19}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 300
    .end local v13    # "childStream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    :cond_9
    :goto_9
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p1

    goto :goto_7

    .line 313
    .end local v12    # "j":I
    :cond_a
    if-eqz v10, :cond_e

    .line 314
    aput-object v8, v3, v7

    .line 315
    add-int/lit8 v1, v7, 0x1

    .end local v7    # "newEnabledSampleStreamWrapperCount":I
    .local v1, "newEnabledSampleStreamWrapperCount":I
    if-nez v7, :cond_c

    .line 318
    const/4 v7, 0x1

    invoke-virtual {v8, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->setIsTimestampMaster(Z)V

    .line 319
    if-nez v18, :cond_b

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    array-length v7, v7

    if-eqz v7, :cond_b

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    aget-object v7, v7, v17

    if-eq v8, v7, :cond_d

    .line 323
    :cond_b
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->timestampAdjusterProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;

    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;->reset()V

    .line 324
    const/4 v7, 0x1

    move v15, v7

    move v7, v1

    .end local v15    # "forceReset":Z
    .local v7, "forceReset":Z
    goto :goto_a

    .line 327
    .end local v7    # "forceReset":Z
    .restart local v15    # "forceReset":Z
    :cond_c
    move/from16 v7, v17

    invoke-virtual {v8, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;->setIsTimestampMaster(Z)V

    .line 291
    .end local v8    # "sampleStreamWrapper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    .end local v10    # "wrapperEnabled":Z
    .end local v18    # "wasReset":Z
    :cond_d
    move v7, v1

    .end local v1    # "newEnabledSampleStreamWrapperCount":I
    .local v7, "newEnabledSampleStreamWrapperCount":I
    :cond_e
    :goto_a
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v1, p1

    move-object v8, v3

    move-object/from16 v3, v16

    goto/16 :goto_4

    .end local v16    # "streamChildIndices":[I
    .local v3, "streamChildIndices":[I
    .local v8, "newEnabledSampleStreamWrappers":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    :cond_f
    move-object/from16 v16, v3

    move-object v3, v8

    .line 332
    .end local v5    # "i":I
    .end local v8    # "newEnabledSampleStreamWrappers":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    .local v3, "newEnabledSampleStreamWrappers":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;
    .restart local v16    # "streamChildIndices":[I
    array-length v1, v6

    const/4 v5, 0x0

    invoke-static {v6, v5, v2, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 334
    nop

    .line 335
    invoke-static {v3, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->nullSafeArrayCopy([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    .line 336
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->compositeSequenceableLoaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsSampleStreamWrapper;

    .line 337
    invoke-interface {v1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;->createCompositeSequenceableLoader([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    move-result-object v1

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaPeriod;->compositeSequenceableLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;

    .line 339
    return-wide p5
.end method
