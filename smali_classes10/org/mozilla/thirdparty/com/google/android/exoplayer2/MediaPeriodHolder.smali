.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
.super Ljava/lang/Object;
.source "MediaPeriodHolder.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MediaPeriodHolder"


# instance fields
.field public hasEnabledTracks:Z

.field public info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

.field private final mayRetainStreamFlags:[Z

.field public final mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

.field private final mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

.field private next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

.field public prepared:Z

.field private final rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

.field private rendererPositionOffsetUs:J

.field public final sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

.field private trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

.field private final trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

.field private trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

.field public final uid:Ljava/lang/Object;


# direct methods
.method public constructor <init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)V
    .locals 9
    .param p1, "rendererCapabilities"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;
    .param p2, "rendererPositionOffsetUs"    # J
    .param p4, "trackSelector"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
    .param p5, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .param p6, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p7, "info"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;
    .param p8, "emptyTrackSelectorResult"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 85
    move-object/from16 v0, p7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    .line 87
    iput-wide p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererPositionOffsetUs:J

    .line 88
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

    .line 89
    move-object v2, p6

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 90
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->uid:Ljava/lang/Object;

    .line 91
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    .line 92
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 93
    move-object/from16 v8, p8

    iput-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 94
    array-length v1, p1

    new-array v1, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 95
    array-length v1, p1

    new-array v1, v1, [Z

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mayRetainStreamFlags:[Z

    .line 96
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    iget-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    .line 97
    move-object v3, p5

    invoke-static/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->createMediaPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 99
    return-void
.end method

.method private associateNoSampleRenderersWithEmptySampleStream([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;)V
    .locals 3
    .param p1, "sampleStreams"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 390
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 391
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    aget-object v1, v1, v0

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->getTrackType()I

    move-result v1

    const/4 v2, 0x6

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 392
    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 393
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/EmptySampleStream;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/EmptySampleStream;-><init>()V

    aput-object v1, p1, v0

    .line 390
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 396
    .end local v0    # "i":I
    :cond_1
    return-void
.end method

.method private static createMediaPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    .locals 7
    .param p0, "id"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p1, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p2, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .param p3, "startPositionUs"    # J
    .param p5, "endPositionUs"    # J

    .line 409
    invoke-interface {p1, p0, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    move-result-object v1

    .line 410
    .local v1, "mediaPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, p5, v2

    if-eqz v0, :cond_0

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v0, p5, v2

    if-eqz v0, :cond_0

    .line 411
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    move-wide v5, p5

    .end local p5    # "endPositionUs":J
    .local v5, "endPositionUs":J
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;ZJJ)V

    move-object v1, v0

    goto :goto_0

    .line 410
    .end local v5    # "endPositionUs":J
    .restart local p5    # "endPositionUs":J
    :cond_0
    move-wide v5, p5

    .line 415
    .end local p5    # "endPositionUs":J
    .restart local v5    # "endPositionUs":J
    :goto_0
    return-object v1
.end method

.method private disableTrackSelectionsInResult()V
    .locals 3

    .line 359
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->isLoadingMediaPeriod()Z

    move-result v0

    if-nez v0, :cond_0

    .line 360
    return-void

    .line 362
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->length:I

    if-ge v0, v1, :cond_2

    .line 363
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z

    move-result v1

    .line 364
    .local v1, "rendererEnabled":Z
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    invoke-virtual {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v2

    .line 365
    .local v2, "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    if-eqz v1, :cond_1

    if-eqz v2, :cond_1

    .line 366
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->disable()V

    .line 362
    .end local v1    # "rendererEnabled":Z
    .end local v2    # "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 369
    .end local v0    # "i":I
    :cond_2
    return-void
.end method

.method private disassociateNoSampleRenderersWithEmptySampleStream([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;)V
    .locals 3
    .param p1, "sampleStreams"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 377
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 378
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    aget-object v1, v1, v0

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->getTrackType()I

    move-result v1

    const/4 v2, 0x6

    if-ne v1, v2, :cond_0

    .line 379
    const/4 v1, 0x0

    aput-object v1, p1, v0

    .line 377
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 382
    .end local v0    # "i":I
    :cond_1
    return-void
.end method

.method private enableTrackSelectionsInResult()V
    .locals 3

    .line 346
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->isLoadingMediaPeriod()Z

    move-result v0

    if-nez v0, :cond_0

    .line 347
    return-void

    .line 349
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->length:I

    if-ge v0, v1, :cond_2

    .line 350
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z

    move-result v1

    .line 351
    .local v1, "rendererEnabled":Z
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    invoke-virtual {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v2

    .line 352
    .local v2, "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    if-eqz v1, :cond_1

    if-eqz v2, :cond_1

    .line 353
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->enable()V

    .line 349
    .end local v1    # "rendererEnabled":Z
    .end local v2    # "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 356
    .end local v0    # "i":I
    :cond_2
    return-void
.end method

.method private isLoadingMediaPeriod()Z
    .locals 1

    .line 399
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static releaseMediaPeriod(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 3
    .param p0, "endPositionUs"    # J
    .param p2, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p3, "mediaPeriod"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 422
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, p0, v0

    if-eqz v0, :cond_0

    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v0, p0, v0

    if-eqz v0, :cond_0

    .line 423
    :try_start_0
    move-object v0, p3

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->releasePeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    goto :goto_0

    .line 425
    :cond_0
    invoke-interface {p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->releasePeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 430
    :goto_0
    goto :goto_1

    .line 427
    :catch_0
    move-exception v0

    .line 429
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v1, "MediaPeriodHolder"

    const-string v2, "Period release failed."

    invoke-static {v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 431
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_1
    return-void
.end method


# virtual methods
.method public applyTrackSelection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;JZ)J
    .locals 7
    .param p1, "trackSelectorResult"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    .param p2, "positionUs"    # J
    .param p4, "forceRecreateStreams"    # Z

    .line 243
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    array-length v0, v0

    new-array v6, v0, [Z

    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    move v5, p4

    .end local p1    # "trackSelectorResult":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    .end local p2    # "positionUs":J
    .end local p4    # "forceRecreateStreams":Z
    .local v2, "trackSelectorResult":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    .local v3, "positionUs":J
    .local v5, "forceRecreateStreams":Z
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->applyTrackSelection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;JZ[Z)J

    move-result-wide p1

    return-wide p1
.end method

.method public applyTrackSelection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;JZ[Z)J
    .locals 11
    .param p1, "newTrackSelectorResult"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    .param p2, "positionUs"    # J
    .param p4, "forceRecreateStreams"    # Z
    .param p5, "streamResetFlags"    # [Z

    .line 267
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->length:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ge v0, v1, :cond_1

    .line 268
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mayRetainStreamFlags:[Z

    if-nez p4, :cond_0

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 269
    invoke-virtual {p1, v4, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->isEquivalent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;I)Z

    move-result v4

    if-eqz v4, :cond_0

    move v2, v3

    goto :goto_1

    :cond_0
    nop

    :goto_1
    aput-boolean v2, v1, v0

    .line 267
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 274
    .end local v0    # "i":I
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->disassociateNoSampleRenderersWithEmptySampleStream([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;)V

    .line 275
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->disableTrackSelectionsInResult()V

    .line 276
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 277
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->enableTrackSelectionsInResult()V

    .line 279
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    .line 280
    .local v0, "trackSelections":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 282
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->getAll()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v5

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mayRetainStreamFlags:[Z

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 281
    move-wide v9, p2

    move-object/from16 v8, p5

    invoke-interface/range {v4 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;[Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;[ZJ)J

    move-result-wide p2

    .line 287
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->associateNoSampleRenderersWithEmptySampleStream([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;)V

    .line 290
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->hasEnabledTracks:Z

    .line 291
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    array-length v4, v4

    if-ge v1, v4, :cond_5

    .line 292
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    aget-object v4, v4, v1

    if-eqz v4, :cond_2

    .line 293
    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z

    move-result v4

    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 295
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    aget-object v4, v4, v1

    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->getTrackType()I

    move-result v4

    const/4 v5, 0x6

    if-eq v4, v5, :cond_4

    .line 296
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->hasEnabledTracks:Z

    goto :goto_4

    .line 299
    :cond_2
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v4

    if-nez v4, :cond_3

    move v4, v3

    goto :goto_3

    :cond_3
    move v4, v2

    :goto_3
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 291
    :cond_4
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 302
    .end local v1    # "i":I
    :cond_5
    return-wide p2
.end method

.method public continueLoading(J)V
    .locals 3
    .param p1, "rendererPositionUs"    # J

    .line 203
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->isLoadingMediaPeriod()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 204
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->toPeriodTime(J)J

    move-result-wide v0

    .line 205
    .local v0, "loadingPeriodPositionUs":J
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->continueLoading(J)Z

    .line 206
    return-void
.end method

.method public getBufferedPositionUs()J
    .locals 5

    .line 149
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    if-nez v0, :cond_0

    .line 150
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    return-wide v0

    .line 153
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->hasEnabledTracks:Z

    const-wide/high16 v1, -0x8000000000000000L

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getBufferedPositionUs()J

    move-result-wide v3

    goto :goto_0

    :cond_1
    move-wide v3, v1

    .line 154
    .local v3, "bufferedPositionUs":J
    :goto_0
    cmp-long v0, v3, v1

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->durationUs:J

    goto :goto_1

    :cond_2
    move-wide v0, v3

    :goto_1
    return-wide v0
.end method

.method public getNext()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;
    .locals 1

    .line 332
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    return-object v0
.end method

.method public getNextLoadPositionUs()J
    .locals 2

    .line 162
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getNextLoadPositionUs()J

    move-result-wide v0

    :goto_0
    return-wide v0
.end method

.method public getRendererOffset()J
    .locals 2

    .line 119
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererPositionOffsetUs:J

    return-wide v0
.end method

.method public getStartPositionRendererTime()J
    .locals 4

    .line 133
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererPositionOffsetUs:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .locals 1

    .line 337
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    return-object v0
.end method

.method public getTrackSelectorResult()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    .locals 1

    .line 342
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelectorResult:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    return-object v0
.end method

.method public handlePrepared(FLorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 7
    .param p1, "playbackSpeed"    # F
    .param p2, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 173
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    .line 174
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackGroups:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 175
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->selectTracks(FLorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object v0

    .line 176
    .local v0, "selectorResult":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    .line 177
    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->applyTrackSelection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;JZ)J

    move-result-wide v1

    .line 179
    .local v1, "newStartPositionUs":J
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererPositionOffsetUs:J

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->startPositionUs:J

    sub-long/2addr v5, v1

    add-long/2addr v3, v5

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererPositionOffsetUs:J

    .line 180
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    invoke-virtual {v3, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->copyWithStartPositionUs(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    move-result-object v3

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    .line 181
    return-void
.end method

.method public isFullyBuffered()Z
    .locals 4

    .line 138
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->hasEnabledTracks:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 139
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getBufferedPositionUs()J

    move-result-wide v0

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 138
    :goto_0
    return v0
.end method

.method public reevaluateBuffer(J)V
    .locals 3
    .param p1, "rendererPositionUs"    # J

    .line 190
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->isLoadingMediaPeriod()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 191
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->prepared:Z

    if-eqz v0, :cond_0

    .line 192
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->toPeriodTime(J)J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->reevaluateBuffer(J)V

    .line 194
    :cond_0
    return-void
.end method

.method public release()V
    .locals 4

    .line 307
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->disableTrackSelectionsInResult()V

    .line 308
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->endPositionUs:J

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-static {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->releaseMediaPeriod(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    .line 309
    return-void
.end method

.method public selectTracks(FLorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    .locals 5
    .param p1, "playbackSpeed"    # F
    .param p2, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 221
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->trackSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererCapabilities:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;

    .line 222
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->info:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodInfo;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v0, v1, v2, v3, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;->selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    move-result-object v0

    .line 223
    .local v0, "selectorResult":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->getAll()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 224
    .local v4, "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    if-eqz v4, :cond_0

    .line 225
    invoke-interface {v4, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->onPlaybackSpeed(F)V

    .line 223
    .end local v4    # "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 228
    :cond_1
    return-object v0
.end method

.method public setNext(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;)V
    .locals 1
    .param p1, "nextMediaPeriodHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 318
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    if-ne p1, v0, :cond_0

    .line 319
    return-void

    .line 321
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->disableTrackSelectionsInResult()V

    .line 322
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->next:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;

    .line 323
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->enableTrackSelectionsInResult()V

    .line 324
    return-void
.end method

.method public setRendererOffset(J)V
    .locals 0
    .param p1, "rendererPositionOffsetUs"    # J

    .line 128
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->rendererPositionOffsetUs:J

    .line 129
    return-void
.end method

.method public toPeriodTime(J)J
    .locals 2
    .param p1, "rendererTimeUs"    # J

    .line 114
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getRendererOffset()J

    move-result-wide v0

    sub-long v0, p1, v0

    return-wide v0
.end method

.method public toRendererTime(J)J
    .locals 2
    .param p1, "periodTimeUs"    # J

    .line 106
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/MediaPeriodHolder;->getRendererOffset()J

    move-result-wide v0

    add-long/2addr v0, p1

    return-wide v0
.end method
