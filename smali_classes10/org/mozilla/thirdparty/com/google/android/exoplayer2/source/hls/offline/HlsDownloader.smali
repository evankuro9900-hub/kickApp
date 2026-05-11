.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/offline/HlsDownloader;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;
.source "HlsDownloader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader<",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylist;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/net/Uri;Ljava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;)V
    .locals 0
    .param p1, "playlistUri"    # Landroid/net/Uri;
    .param p3, "constructorHelper"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;",
            ")V"
        }
    .end annotation

    .line 69
    .local p2, "streamKeys":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;>;"
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;-><init>(Landroid/net/Uri;Ljava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;)V

    .line 70
    return-void
.end method

.method private addMediaPlaylistDataSpecs(Ljava/util/List;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;",
            ">;)V"
        }
    .end annotation

    .line 119
    .local p1, "mediaPlaylistUrls":Ljava/util/List;, "Ljava/util/List<Landroid/net/Uri;>;"
    .local p2, "out":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 120
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->getCompressibleDataSpec(Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 119
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 122
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method private addSegment(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;Ljava/util/HashSet;Ljava/util/ArrayList;)V
    .locals 11
    .param p1, "mediaPlaylist"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;
    .param p2, "segment"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;",
            "Ljava/util/HashSet<",
            "Landroid/net/Uri;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;",
            ">;)V"
        }
    .end annotation

    .line 135
    .local p3, "seenEncryptionKeyUris":Ljava/util/HashSet;, "Ljava/util/HashSet<Landroid/net/Uri;>;"
    .local p4, "out":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;>;"
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->baseUri:Ljava/lang/String;

    .line 136
    .local v0, "baseUri":Ljava/lang/String;
    iget-wide v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-wide v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->relativeStartTimeUs:J

    add-long/2addr v1, v3

    .line 137
    .local v1, "startTimeUs":J
    iget-object v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->fullSegmentEncryptionKeyUri:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 138
    iget-object v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->fullSegmentEncryptionKeyUri:Ljava/lang/String;

    invoke-static {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/UriUtil;->resolveToUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 139
    .local v3, "keyUri":Landroid/net/Uri;
    invoke-virtual {p3, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 140
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;

    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->getCompressibleDataSpec(Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    move-result-object v5

    invoke-direct {v4, v1, v2, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;-><init>(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V

    invoke-virtual {p4, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 143
    .end local v3    # "keyUri":Landroid/net/Uri;
    :cond_0
    iget-object v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->url:Ljava/lang/String;

    invoke-static {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/UriUtil;->resolveToUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .line 144
    .local v5, "segmentUri":Landroid/net/Uri;
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-wide v6, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->byterangeOffset:J

    iget-wide v8, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->byterangeLength:J

    const/4 v10, 0x0

    invoke-direct/range {v4 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;JJLjava/lang/String;)V

    .line 146
    .local v4, "dataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;

    invoke-direct {v3, v1, v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;-><init>(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V

    invoke-virtual {p4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 147
    return-void
.end method

.method private static loadManifest(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylist;
    .locals 2
    .param p0, "dataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p1, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistParser;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistParser;-><init>()V

    const/4 v1, 0x4

    invoke-static {p0, v0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->load(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylist;

    return-object v0
.end method


# virtual methods
.method protected bridge synthetic getManifest(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/FilterableManifest;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/offline/HlsDownloader;->getManifest(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylist;

    move-result-object p1

    return-object p1
.end method

.method protected getManifest(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylist;
    .locals 1
    .param p1, "dataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p2, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/offline/HlsDownloader;->loadManifest(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylist;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic getSegments(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/FilterableManifest;Z)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    check-cast p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylist;

    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/offline/HlsDownloader;->getSegments(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylist;Z)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected getSegments(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylist;Z)Ljava/util/List;
    .locals 11
    .param p1, "dataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p2, "playlist"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylist;
    .param p3, "allowIncompleteList"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylist;",
            "Z)",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 80
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 81
    .local v0, "mediaPlaylistDataSpecs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;>;"
    instance-of v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;

    if-eqz v1, :cond_0

    .line 82
    move-object v1, p2

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;

    .line 83
    .local v1, "masterPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;->mediaPlaylistUrls:Ljava/util/List;

    invoke-direct {p0, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/offline/HlsDownloader;->addMediaPlaylistDataSpecs(Ljava/util/List;Ljava/util/List;)V

    .line 84
    .end local v1    # "masterPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMasterPlaylist;
    goto :goto_0

    .line 85
    :cond_0
    iget-object v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylist;->baseUri:Ljava/lang/String;

    .line 86
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader;->getCompressibleDataSpec(Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    move-result-object v1

    .line 85
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 89
    :goto_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 90
    .local v1, "segments":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;>;"
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 91
    .local v2, "seenEncryptionKeyUris":Ljava/util/HashSet;, "Ljava/util/HashSet<Landroid/net/Uri;>;"
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 92
    .local v4, "mediaPlaylistDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;

    const-wide/16 v6, 0x0

    invoke-direct {v5, v6, v7, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/SegmentDownloader$Segment;-><init>(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 95
    :try_start_0
    invoke-static {p1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/offline/HlsDownloader;->loadManifest(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylist;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 102
    .local v5, "mediaPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;
    nop

    .line 103
    const/4 v6, 0x0

    .line 104
    .local v6, "lastInitSegment":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;
    iget-object v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    .line 105
    .local v7, "hlsSegments":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;>;"
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_2
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_2

    .line 106
    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;

    .line 107
    .local v9, "segment":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;
    iget-object v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->initializationSegment:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;

    .line 108
    .local v10, "initSegment":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;
    if-eqz v10, :cond_1

    if-eq v10, v6, :cond_1

    .line 109
    move-object v6, v10

    .line 110
    invoke-direct {p0, v5, v10, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/offline/HlsDownloader;->addSegment(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;Ljava/util/HashSet;Ljava/util/ArrayList;)V

    .line 112
    :cond_1
    invoke-direct {p0, v5, v9, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/offline/HlsDownloader;->addSegment(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;Ljava/util/HashSet;Ljava/util/ArrayList;)V

    .line 105
    .end local v9    # "segment":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;
    .end local v10    # "initSegment":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 114
    .end local v4    # "mediaPlaylistDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .end local v5    # "mediaPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;
    .end local v6    # "lastInitSegment":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;
    .end local v7    # "hlsSegments":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .end local v8    # "i":I
    :cond_2
    goto :goto_1

    .line 96
    .restart local v4    # "mediaPlaylistDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    :catch_0
    move-exception v5

    .line 97
    .local v5, "e":Ljava/io/IOException;
    if-eqz p3, :cond_3

    .line 101
    goto :goto_1

    .line 98
    :cond_3
    throw v5

    .line 115
    .end local v4    # "mediaPlaylistDataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .end local v5    # "e":Ljava/io/IOException;
    :cond_4
    return-object v1
.end method
