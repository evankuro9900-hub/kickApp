.class Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;
.super Ljava/lang/Object;
.source "HlsChunkSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$InitializationTrackSelection;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$EncryptionKeyChunk;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsMediaPlaylistSegmentIterator;
    }
.end annotation


# static fields
.field private static final KEY_CACHE_SIZE:I = 0x4


# instance fields
.field private final encryptionDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

.field private expectedPlaylistUrl:Landroid/net/Uri;

.field private final extractorFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;

.field private fatalError:Ljava/io/IOException;

.field private independentSegments:Z

.field private isTimestampMaster:Z

.field private final keyCache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;

.field private liveEdgeInPeriodTimeUs:J

.field private final mediaDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

.field private final muxedCaptionFormats:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;"
        }
    .end annotation
.end field

.field private final playlistFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private final playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

.field private final playlistUrls:[Landroid/net/Uri;

.field private scratchSpace:[B

.field private seenExpectedPlaylistError:Z

.field private final timestampAdjusterProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;

.field private final trackGroup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

.field private trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;[Landroid/net/Uri;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;Ljava/util/List;)V
    .locals 3
    .param p1, "extractorFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;
    .param p2, "playlistTracker"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;
    .param p3, "playlistUrls"    # [Landroid/net/Uri;
    .param p4, "playlistFormats"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p5, "dataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;
    .param p6, "mediaTransferListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;
    .param p7, "timestampAdjusterProvider"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;",
            "[",
            "Landroid/net/Uri;",
            "[",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;)V"
        }
    .end annotation

    .line 136
    .local p8, "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 137
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->extractorFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;

    .line 138
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    .line 139
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistUrls:[Landroid/net/Uri;

    .line 140
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 141
    iput-object p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->timestampAdjusterProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;

    .line 142
    iput-object p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->muxedCaptionFormats:Ljava/util/List;

    .line 143
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->keyCache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;

    .line 144
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->EMPTY_BYTE_ARRAY:[B

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->scratchSpace:[B

    .line 145
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->liveEdgeInPeriodTimeUs:J

    .line 146
    const/4 v0, 0x1

    invoke-interface {p5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;->createDataSource(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->mediaDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 147
    if-eqz p6, :cond_0

    .line 148
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->mediaDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-interface {v0, p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->addTransferListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 150
    :cond_0
    const/4 v0, 0x3

    invoke-interface {p5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;->createDataSource(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->encryptionDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 151
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {v0, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackGroup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    .line 152
    array-length v0, p3

    new-array v0, v0, [I

    .line 153
    .local v0, "initialTrackSelection":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p3

    if-ge v1, v2, :cond_1

    .line 154
    aput v1, v0, v1

    .line 153
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 156
    .end local v1    # "i":I
    :cond_1
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$InitializationTrackSelection;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackGroup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$InitializationTrackSelection;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[I)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 157
    return-void
.end method

.method private getChunkMediaSequence(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;JJ)J
    .locals 10
    .param p1, "previous"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    .param p2, "switchingTrack"    # Z
    .param p3, "mediaPlaylist"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;
    .param p4, "startOfPlaylistInPeriodUs"    # J
    .param p6, "loadPositionUs"    # J

    .line 474
    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    goto :goto_0

    .line 492
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->getNextChunkIndex()J

    move-result-wide v0

    return-wide v0

    .line 475
    :cond_1
    :goto_0
    iget-wide v0, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->durationUs:J

    add-long/2addr v0, p4

    .line 477
    .local v0, "endOfPlaylistInPeriodUs":J
    if-eqz p1, :cond_3

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->independentSegments:Z

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->startTimeUs:J

    goto :goto_2

    :cond_3
    :goto_1
    move-wide/from16 v2, p6

    .line 478
    .local v2, "targetPositionInPeriodUs":J
    :goto_2
    iget-boolean v4, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->hasEndTag:Z

    if-nez v4, :cond_4

    cmp-long v4, v2, v0

    if-ltz v4, :cond_4

    .line 480
    iget-wide v4, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    iget-object v6, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    int-to-long v6, v6

    add-long/2addr v4, v6

    return-wide v4

    .line 482
    :cond_4
    sub-long v4, v2, p4

    .line 483
    .local v4, "targetPositionInPlaylistUs":J
    iget-object v6, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    .line 485
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    .line 487
    invoke-interface {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->isLive()Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_6

    if-nez p1, :cond_5

    goto :goto_3

    :cond_5
    const/4 v8, 0x0

    goto :goto_4

    :cond_6
    :goto_3
    move v8, v9

    .line 483
    :goto_4
    invoke-static {v6, v7, v9, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->binarySearchFloor(Ljava/util/List;Ljava/lang/Comparable;ZZ)I

    move-result v6

    int-to-long v6, v6

    iget-wide v8, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    add-long/2addr v6, v8

    return-wide v6
.end method

.method private static getFullEncryptionKeyUri(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;)Landroid/net/Uri;
    .locals 2
    .param p0, "playlist"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;
    .param p1, "segment"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;

    .line 535
    if-eqz p1, :cond_1

    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->fullSegmentEncryptionKeyUri:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    .line 538
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->baseUri:Ljava/lang/String;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->fullSegmentEncryptionKeyUri:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/UriUtil;->resolveToUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    .line 536
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private maybeCreateEncryptionChunkFor(Landroid/net/Uri;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;
    .locals 12
    .param p1, "keyUri"    # Landroid/net/Uri;
    .param p2, "selectedTrackIndex"    # I

    .line 511
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 512
    return-object v0

    .line 515
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->keyCache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;

    invoke-virtual {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;->remove(Landroid/net/Uri;)[B

    move-result-object v1

    .line 516
    .local v1, "encryptionKey":[B
    if-eqz v1, :cond_1

    .line 520
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->keyCache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;

    invoke-virtual {v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;->put(Landroid/net/Uri;[B)[B

    .line 521
    return-object v0

    .line 523
    :cond_1
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    const/4 v9, 0x0

    const/4 v10, 0x1

    const-wide/16 v5, 0x0

    const-wide/16 v7, -0x1

    move-object v4, p1

    .end local p1    # "keyUri":Landroid/net/Uri;
    .local v4, "keyUri":Landroid/net/Uri;
    invoke-direct/range {v3 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;JJLjava/lang/String;I)V

    move-object v7, v3

    .line 524
    .local v7, "dataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$EncryptionKeyChunk;

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->encryptionDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    aget-object v8, p1, p2

    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 528
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getSelectionReason()I

    move-result v9

    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 529
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getSelectionData()Ljava/lang/Object;

    move-result-object v10

    iget-object v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->scratchSpace:[B

    invoke-direct/range {v5 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$EncryptionKeyChunk;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;[B)V

    .line 524
    return-object v5
.end method

.method private resolveTimeToLiveEdgeUs(J)J
    .locals 4
    .param p1, "playbackPositionUs"    # J

    .line 496
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->liveEdgeInPeriodTimeUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 497
    .local v0, "resolveTimeToLiveEdgePossible":Z
    :goto_0
    if-eqz v0, :cond_1

    .line 498
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->liveEdgeInPeriodTimeUs:J

    sub-long v2, v1, p1

    goto :goto_1

    .line 499
    :cond_1
    nop

    .line 497
    :goto_1
    return-wide v2
.end method

.method private updateLiveEdgeTimeUs(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;)V
    .locals 4
    .param p1, "mediaPlaylist"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;

    .line 503
    nop

    .line 504
    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->hasEndTag:Z

    if-eqz v0, :cond_0

    .line 505
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_0

    .line 506
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->getEndTimeUs()J

    move-result-wide v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->getInitialStartTimeUs()J

    move-result-wide v2

    sub-long/2addr v0, v2

    :goto_0
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->liveEdgeInPeriodTimeUs:J

    .line 507
    return-void
.end method


# virtual methods
.method public createMediaChunkIterators(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;J)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;
    .locals 15
    .param p1, "previous"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    .param p2, "loadPositionUs"    # J

    .line 424
    move-object/from16 v1, p1

    if-nez v1, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackGroup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->indexOf(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v0

    :goto_0
    move v8, v0

    .line 425
    .local v8, "oldTrackIndex":I
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->length()I

    move-result v0

    new-array v9, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;

    .line 426
    .local v9, "chunkIterators":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;
    const/4 v0, 0x0

    move v10, v0

    .local v10, "i":I
    :goto_1
    array-length v0, v9

    if-ge v10, v0, :cond_4

    .line 427
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    invoke-interface {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getIndexInTrackGroup(I)I

    move-result v11

    .line 428
    .local v11, "trackIndex":I
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistUrls:[Landroid/net/Uri;

    aget-object v12, v0, v11

    .line 429
    .local v12, "playlistUrl":Landroid/net/Uri;
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v0, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->isSnapshotValid(Landroid/net/Uri;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 430
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;

    aput-object v0, v9, v10

    .line 431
    goto :goto_2

    .line 433
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    .line 434
    const/4 v2, 0x0

    invoke-interface {v0, v12, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->getPlaylistSnapshot(Landroid/net/Uri;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;

    move-result-object v3

    .line 436
    .local v3, "playlist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 437
    iget-wide v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    .line 438
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->getInitialStartTimeUs()J

    move-result-wide v6

    sub-long/2addr v4, v6

    .line 439
    .local v4, "startOfPlaylistInPeriodUs":J
    if-eq v11, v8, :cond_2

    const/4 v2, 0x1

    .line 440
    .local v2, "switchingTrack":Z
    :cond_2
    nop

    .line 441
    move-object v0, p0

    move-wide/from16 v6, p2

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->getChunkMediaSequence(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;JJ)J

    move-result-wide v13

    .line 443
    .local v13, "chunkMediaSequence":J
    iget-wide v0, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    cmp-long v0, v13, v0

    if-gez v0, :cond_3

    .line 444
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;

    aput-object v0, v9, v10

    .line 445
    goto :goto_2

    .line 447
    :cond_3
    iget-wide v0, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    sub-long v0, v13, v0

    long-to-int v0, v0

    .line 448
    .local v0, "chunkIndex":I
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsMediaPlaylistSegmentIterator;

    invoke-direct {v1, v3, v4, v5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsMediaPlaylistSegmentIterator;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;JI)V

    aput-object v1, v9, v10

    .line 426
    .end local v0    # "chunkIndex":I
    .end local v2    # "switchingTrack":Z
    .end local v3    # "playlist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;
    .end local v4    # "startOfPlaylistInPeriodUs":J
    .end local v11    # "trackIndex":I
    .end local v12    # "playlistUrl":Landroid/net/Uri;
    .end local v13    # "chunkMediaSequence":J
    :goto_2
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v1, p1

    goto :goto_1

    .line 451
    .end local v10    # "i":I
    :cond_4
    return-object v9
.end method

.method public getNextChunk(JJLjava/util/List;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;)V
    .locals 35
    .param p1, "playbackPositionUs"    # J
    .param p3, "loadPositionUs"    # J
    .param p6, "allowEndOfStream"    # Z
    .param p7, "out"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;",
            ">;Z",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;",
            ")V"
        }
    .end annotation

    .line 237
    .local p5, "queue":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;>;"
    move-object/from16 v0, p0

    move-wide/from16 v6, p3

    move-object/from16 v8, p7

    invoke-interface/range {p5 .. p5}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v10, 0x1

    if-eqz v1, :cond_0

    move-object/from16 v2, p5

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v10

    move-object/from16 v2, p5

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    .line 238
    .local v1, "previous":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    :goto_0
    if-nez v1, :cond_1

    const/4 v3, -0x1

    goto :goto_1

    :cond_1
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackGroup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->indexOf(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v3

    .line 239
    .local v3, "oldTrackIndex":I
    :goto_1
    sub-long v4, v6, p1

    .line 240
    .local v4, "bufferedDurationUs":J
    invoke-direct/range {p0 .. p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->resolveTimeToLiveEdgeUs(J)J

    move-result-wide v11

    .line 241
    .local v11, "timeToLiveEdgeUs":J
    if-eqz v1, :cond_3

    iget-boolean v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->independentSegments:Z

    if-nez v13, :cond_3

    .line 248
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->getDurationUs()J

    move-result-wide v13

    .line 249
    .local v13, "subtractedDurationUs":J
    sub-long v9, v4, v13

    move-wide v15, v4

    .end local v4    # "bufferedDurationUs":J
    .local v15, "bufferedDurationUs":J
    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    .line 250
    .end local v15    # "bufferedDurationUs":J
    .local v9, "bufferedDurationUs":J
    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v15, v11, v15

    if-eqz v15, :cond_2

    .line 251
    move-wide v15, v9

    .end local v9    # "bufferedDurationUs":J
    .restart local v15    # "bufferedDurationUs":J
    sub-long v9, v11, v13

    invoke-static {v4, v5, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    move-wide v14, v15

    move-wide/from16 v16, v11

    goto :goto_2

    .line 250
    .end local v15    # "bufferedDurationUs":J
    .restart local v9    # "bufferedDurationUs":J
    :cond_2
    move-wide v15, v9

    .end local v9    # "bufferedDurationUs":J
    .restart local v15    # "bufferedDurationUs":J
    move-wide v14, v15

    move-wide/from16 v16, v11

    goto :goto_2

    .line 241
    .end local v13    # "subtractedDurationUs":J
    .end local v15    # "bufferedDurationUs":J
    .restart local v4    # "bufferedDurationUs":J
    :cond_3
    move-wide v15, v4

    .line 256
    .end local v4    # "bufferedDurationUs":J
    .restart local v15    # "bufferedDurationUs":J
    move-wide v14, v15

    move-wide/from16 v16, v11

    .end local v11    # "timeToLiveEdgeUs":J
    .end local v15    # "bufferedDurationUs":J
    .local v14, "bufferedDurationUs":J
    .local v16, "timeToLiveEdgeUs":J
    :goto_2
    invoke-virtual {v0, v1, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->createMediaChunkIterators(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;J)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;

    move-result-object v19

    .line 257
    .local v19, "mediaChunkIterators":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-wide/from16 v12, p1

    move-object/from16 v18, v2

    invoke-interface/range {v11 .. v19}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->updateSelectedTrack(JJJLjava/util/List;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;)V

    .line 259
    move-wide/from16 v27, v14

    move-wide/from16 v29, v16

    move-object/from16 v9, v19

    .end local v14    # "bufferedDurationUs":J
    .end local v16    # "timeToLiveEdgeUs":J
    .end local v19    # "mediaChunkIterators":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;
    .local v9, "mediaChunkIterators":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/MediaChunkIterator;
    .local v27, "bufferedDurationUs":J
    .local v29, "timeToLiveEdgeUs":J
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getSelectedIndexInTrackGroup()I

    move-result v10

    .line 261
    .local v10, "selectedTrackIndex":I
    if-eq v3, v10, :cond_4

    const/4 v2, 0x1

    goto :goto_3

    :cond_4
    const/4 v2, 0x0

    .line 262
    .local v2, "switchingTrack":Z
    :goto_3
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistUrls:[Landroid/net/Uri;

    aget-object v12, v4, v10

    .line 263
    .local v12, "selectedPlaylistUrl":Landroid/net/Uri;
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v4, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->isSnapshotValid(Landroid/net/Uri;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 264
    iput-object v12, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->playlistUrl:Landroid/net/Uri;

    .line 265
    iget-boolean v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->seenExpectedPlaylistError:Z

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->expectedPlaylistUrl:Landroid/net/Uri;

    invoke-virtual {v12, v5}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v5

    and-int/2addr v4, v5

    iput-boolean v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->seenExpectedPlaylistError:Z

    .line 266
    iput-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->expectedPlaylistUrl:Landroid/net/Uri;

    .line 268
    return-void

    .line 270
    :cond_5
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    .line 271
    const/4 v5, 0x1

    invoke-interface {v4, v12, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->getPlaylistSnapshot(Landroid/net/Uri;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;

    move-result-object v4

    .line 273
    .local v4, "mediaPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    iget-boolean v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->hasIndependentSegments:Z

    iput-boolean v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->independentSegments:Z

    .line 276
    invoke-direct {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->updateLiveEdgeTimeUs(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;)V

    .line 279
    iget-wide v13, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    .line 280
    invoke-interface {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->getInitialStartTimeUs()J

    move-result-wide v15

    sub-long/2addr v13, v15

    .line 281
    .local v13, "startOfPlaylistInPeriodUs":J
    nop

    .line 282
    move/from16 v31, v3

    move-object v3, v4

    move-wide v4, v13

    .end local v13    # "startOfPlaylistInPeriodUs":J
    .local v3, "mediaPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;
    .local v4, "startOfPlaylistInPeriodUs":J
    .local v31, "oldTrackIndex":I
    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->getChunkMediaSequence(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;JJ)J

    move-result-wide v13

    .line 284
    move-object/from16 v24, v1

    .end local v1    # "previous":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    .local v13, "chunkMediaSequence":J
    .local v24, "previous":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;
    iget-wide v6, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    cmp-long v1, v13, v6

    if-gez v1, :cond_6

    if-eqz v24, :cond_6

    if-eqz v2, :cond_6

    .line 287
    move/from16 v10, v31

    .line 288
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistUrls:[Landroid/net/Uri;

    aget-object v12, v1, v10

    .line 289
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    .line 290
    const/4 v6, 0x1

    invoke-interface {v1, v12, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->getPlaylistSnapshot(Landroid/net/Uri;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;

    move-result-object v1

    .line 293
    .end local v3    # "mediaPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;
    .local v1, "mediaPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
    iget-wide v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    .line 295
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->getInitialStartTimeUs()J

    move-result-wide v15

    sub-long v3, v6, v15

    .line 296
    .end local v4    # "startOfPlaylistInPeriodUs":J
    .local v3, "startOfPlaylistInPeriodUs":J
    invoke-virtual/range {v24 .. v24}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->getNextChunkIndex()J

    move-result-wide v13

    move-wide v5, v13

    move-wide v14, v3

    move-object v4, v1

    goto :goto_4

    .line 299
    .end local v1    # "mediaPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;
    .local v3, "mediaPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;
    .restart local v4    # "startOfPlaylistInPeriodUs":J
    :cond_6
    move-wide/from16 v33, v13

    move-wide v14, v4

    move-wide/from16 v5, v33

    move-object v4, v3

    .end local v3    # "mediaPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;
    .end local v13    # "chunkMediaSequence":J
    .local v4, "mediaPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;
    .local v5, "chunkMediaSequence":J
    .local v14, "startOfPlaylistInPeriodUs":J
    :goto_4
    move-object/from16 v18, v12

    .end local v12    # "selectedPlaylistUrl":Landroid/net/Uri;
    .local v18, "selectedPlaylistUrl":Landroid/net/Uri;
    iget-wide v11, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    cmp-long v3, v5, v11

    if-gez v3, :cond_7

    .line 300
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/BehindLiveWindowException;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/BehindLiveWindowException;-><init>()V

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->fatalError:Ljava/io/IOException;

    .line 301
    return-void

    .line 304
    :cond_7
    iget-wide v11, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    sub-long v11, v5, v11

    long-to-int v3, v11

    .line 305
    .local v3, "segmentIndexInPlaylist":I
    iget-object v7, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    .line 306
    .local v7, "availableSegmentCount":I
    if-lt v3, v7, :cond_b

    .line 307
    iget-boolean v11, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->hasEndTag:Z

    if-eqz v11, :cond_a

    .line 308
    if-nez p6, :cond_9

    if-nez v7, :cond_8

    goto :goto_5

    .line 312
    :cond_8
    add-int/lit8 v3, v7, -0x1

    move-object/from16 v12, v18

    goto :goto_6

    .line 309
    :cond_9
    :goto_5
    const/4 v1, 0x1

    iput-boolean v1, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->endOfStream:Z

    .line 310
    return-void

    .line 314
    :cond_a
    move-object/from16 v12, v18

    .end local v18    # "selectedPlaylistUrl":Landroid/net/Uri;
    .restart local v12    # "selectedPlaylistUrl":Landroid/net/Uri;
    iput-object v12, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->playlistUrl:Landroid/net/Uri;

    .line 315
    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->seenExpectedPlaylistError:Z

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->expectedPlaylistUrl:Landroid/net/Uri;

    invoke-virtual {v12, v11}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v11

    and-int/2addr v1, v11

    iput-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->seenExpectedPlaylistError:Z

    .line 316
    iput-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->expectedPlaylistUrl:Landroid/net/Uri;

    .line 317
    return-void

    .line 306
    .end local v12    # "selectedPlaylistUrl":Landroid/net/Uri;
    .restart local v18    # "selectedPlaylistUrl":Landroid/net/Uri;
    :cond_b
    move-object/from16 v12, v18

    .line 321
    .end local v18    # "selectedPlaylistUrl":Landroid/net/Uri;
    .restart local v12    # "selectedPlaylistUrl":Landroid/net/Uri;
    :goto_6
    const/4 v1, 0x0

    iput-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->seenExpectedPlaylistError:Z

    .line 322
    const/4 v1, 0x0

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->expectedPlaylistUrl:Landroid/net/Uri;

    .line 325
    iget-object v1, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;

    .line 328
    .local v1, "segment":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;
    iget-object v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;->initializationSegment:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;

    invoke-static {v4, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->getFullEncryptionKeyUri(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;)Landroid/net/Uri;

    move-result-object v11

    .line 329
    .local v11, "initSegmentKeyUri":Landroid/net/Uri;
    invoke-direct {v0, v11, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->maybeCreateEncryptionChunkFor(Landroid/net/Uri;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    move-result-object v13

    iput-object v13, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->chunk:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    .line 330
    iget-object v13, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->chunk:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    if-eqz v13, :cond_c

    .line 331
    return-void

    .line 333
    :cond_c
    invoke-static {v4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->getFullEncryptionKeyUri(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;)Landroid/net/Uri;

    move-result-object v13

    .line 334
    .local v13, "mediaSegmentKeyUri":Landroid/net/Uri;
    move-object/from16 v32, v1

    .end local v1    # "segment":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;
    .local v32, "segment":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist$Segment;
    invoke-direct {v0, v13, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->maybeCreateEncryptionChunkFor(Landroid/net/Uri;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    move-result-object v1

    iput-object v1, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->chunk:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    .line 335
    iget-object v1, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->chunk:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    if-eqz v1, :cond_d

    .line 336
    return-void

    .line 339
    :cond_d
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->extractorFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;

    move-object/from16 v18, v12

    .end local v12    # "selectedPlaylistUrl":Landroid/net/Uri;
    .restart local v18    # "selectedPlaylistUrl":Landroid/net/Uri;
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->mediaDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    move-object/from16 v16, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    aget-object v1, v1, v10

    move-object/from16 v17, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->muxedCaptionFormats:Ljava/util/List;

    move-object/from16 v19, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 349
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getSelectionReason()I

    move-result v20

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 350
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getSelectionData()Ljava/lang/Object;

    move-result-object v21

    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->isTimestampMaster:Z

    move/from16 v22, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->timestampAdjusterProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;

    move-object/from16 v23, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->keyCache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;

    .line 354
    invoke-virtual {v1, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;->get(Landroid/net/Uri;)[B

    move-result-object v25

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->keyCache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;

    .line 355
    invoke-virtual {v1, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;->get(Landroid/net/Uri;)[B

    move-result-object v26

    .line 340
    move-object/from16 v1, v17

    move/from16 v17, v3

    move-object v3, v13

    move-object v13, v1

    move-object v1, v11

    move-object/from16 v11, v16

    move-object/from16 v16, v4

    .end local v4    # "mediaPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;
    .end local v11    # "initSegmentKeyUri":Landroid/net/Uri;
    .end local v13    # "mediaSegmentKeyUri":Landroid/net/Uri;
    .local v1, "initSegmentKeyUri":Landroid/net/Uri;
    .local v3, "mediaSegmentKeyUri":Landroid/net/Uri;
    .local v16, "mediaPlaylist":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;
    .local v17, "segmentIndexInPlaylist":I
    invoke-static/range {v11 .. v26}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;->createInstance(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsMediaPlaylist;ILandroid/net/Uri;Ljava/util/List;ILjava/lang/Object;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/TimestampAdjusterProvider;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;[B[B)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsMediaChunk;

    move-result-object v4

    iput-object v4, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$HlsChunkHolder;->chunk:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    .line 356
    return-void
.end method

.method public getTrackGroup()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .locals 1

    .line 178
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackGroup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    return-object v0
.end method

.method public getTrackSelection()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .locals 1

    .line 192
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    return-object v0
.end method

.method public maybeBlacklistTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;J)Z
    .locals 4
    .param p1, "chunk"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;
    .param p2, "blacklistDurationMs"    # J

    .line 383
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackGroup:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;->trackFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 384
    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->indexOf(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v2

    invoke-interface {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->indexOf(I)I

    move-result v1

    .line 383
    invoke-interface {v0, v1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->blacklist(IJ)Z

    move-result v0

    return v0
.end method

.method public maybeThrowError()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 166
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->fatalError:Ljava/io/IOException;

    if-nez v0, :cond_1

    .line 169
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->expectedPlaylistUrl:Landroid/net/Uri;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->seenExpectedPlaylistError:Z

    if-eqz v0, :cond_0

    .line 170
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->expectedPlaylistUrl:Landroid/net/Uri;

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;->maybeThrowPlaylistRefreshError(Landroid/net/Uri;)V

    .line 172
    :cond_0
    return-void

    .line 167
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->fatalError:Ljava/io/IOException;

    throw v0
.end method

.method public onChunkLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;)V
    .locals 4
    .param p1, "chunk"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/Chunk;

    .line 365
    instance-of v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$EncryptionKeyChunk;

    if-eqz v0, :cond_0

    .line 366
    move-object v0, p1

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$EncryptionKeyChunk;

    .line 367
    .local v0, "encryptionKeyChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$EncryptionKeyChunk;
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$EncryptionKeyChunk;->getDataHolder()[B

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->scratchSpace:[B

    .line 368
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->keyCache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$EncryptionKeyChunk;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->uri:Landroid/net/Uri;

    .line 369
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$EncryptionKeyChunk;->getResult()[B

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 368
    invoke-virtual {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/FullSegmentEncryptionKeyCache;->put(Landroid/net/Uri;[B)[B

    .line 371
    .end local v0    # "encryptionKeyChunk":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource$EncryptionKeyChunk;
    :cond_0
    return-void
.end method

.method public onPlaylistError(Landroid/net/Uri;J)Z
    .locals 6
    .param p1, "playlistUrl"    # Landroid/net/Uri;
    .param p2, "blacklistDurationMs"    # J

    .line 396
    const/4 v0, -0x1

    .line 397
    .local v0, "trackGroupIndex":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistUrls:[Landroid/net/Uri;

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 398
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->playlistUrls:[Landroid/net/Uri;

    aget-object v2, v2, v1

    invoke-virtual {v2, p1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 399
    move v0, v1

    .line 400
    goto :goto_1

    .line 397
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 403
    .end local v1    # "i":I
    :cond_1
    :goto_1
    const/4 v1, -0x1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_2

    .line 404
    return v2

    .line 406
    :cond_2
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    invoke-interface {v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->indexOf(I)I

    move-result v3

    .line 407
    .local v3, "trackSelectionIndex":I
    if-ne v3, v1, :cond_3

    .line 408
    return v2

    .line 410
    :cond_3
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->seenExpectedPlaylistError:Z

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->expectedPlaylistUrl:Landroid/net/Uri;

    invoke-virtual {p1, v4}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v1, v4

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->seenExpectedPlaylistError:Z

    .line 411
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, p2, v4

    if-eqz v1, :cond_5

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 412
    invoke-interface {v1, v3, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->blacklist(IJ)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_2

    :cond_4
    const/4 v2, 0x0

    goto :goto_3

    :cond_5
    :goto_2
    nop

    .line 411
    :goto_3
    return v2
.end method

.method public reset()V
    .locals 1

    .line 199
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->fatalError:Ljava/io/IOException;

    .line 200
    return-void
.end method

.method public setIsTimestampMaster(Z)V
    .locals 0
    .param p1, "isTimestampMaster"    # Z

    .line 209
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->isTimestampMaster:Z

    .line 210
    return-void
.end method

.method public setTrackSelection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;)V
    .locals 0
    .param p1, "trackSelection"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 187
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsChunkSource;->trackSelection:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 188
    return-void
.end method
