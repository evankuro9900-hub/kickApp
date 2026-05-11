.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;
.source "MappingTrackSelector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    }
.end annotation


# instance fields
.field private currentMappedTrackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelector;-><init>()V

    return-void
.end method

.method private static findRenderer([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[IZ)I
    .locals 8
    .param p0, "rendererCapabilities"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;
    .param p1, "group"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .param p2, "rendererTrackGroupCounts"    # [I
    .param p3, "preferUnassociatedRenderer"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 476
    array-length v0, p0

    .line 477
    .local v0, "bestRendererIndex":I
    const/4 v1, 0x0

    .line 478
    .local v1, "bestFormatSupportLevel":I
    const/4 v2, 0x1

    .line 479
    .local v2, "bestRendererIsUnassociated":Z
    const/4 v3, 0x0

    .local v3, "rendererIndex":I
    :goto_0
    array-length v4, p0

    if-ge v3, v4, :cond_4

    .line 480
    aget-object v4, p0, v3

    .line 481
    .local v4, "rendererCapability":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;
    const/4 v5, 0x0

    .line 482
    .local v5, "formatSupportLevel":I
    const/4 v6, 0x0

    .local v6, "trackIndex":I
    :goto_1
    iget v7, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    if-ge v6, v7, :cond_0

    .line 484
    nop

    .line 486
    invoke-virtual {p1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v7

    invoke-interface {v4, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v7

    .line 485
    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->getFormatSupport(I)I

    move-result v7

    .line 487
    .local v7, "trackFormatSupportLevel":I
    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 482
    .end local v7    # "trackFormatSupportLevel":I
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 489
    .end local v6    # "trackIndex":I
    :cond_0
    aget v6, p2, v3

    if-nez v6, :cond_1

    const/4 v6, 0x1

    goto :goto_2

    :cond_1
    const/4 v6, 0x0

    .line 490
    .local v6, "rendererIsUnassociated":Z
    :goto_2
    if-gt v5, v1, :cond_2

    if-ne v5, v1, :cond_3

    if-eqz p3, :cond_3

    if-nez v2, :cond_3

    if-eqz v6, :cond_3

    .line 495
    :cond_2
    move v0, v3

    .line 496
    move v1, v5

    .line 497
    move v2, v6

    .line 479
    .end local v4    # "rendererCapability":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;
    .end local v5    # "formatSupportLevel":I
    .end local v6    # "rendererIsUnassociated":Z
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 500
    .end local v3    # "rendererIndex":I
    :cond_4
    return v0
.end method

.method private static getFormatSupport(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)[I
    .locals 3
    .param p0, "rendererCapabilities"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;
    .param p1, "group"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 515
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    new-array v0, v0, [I

    .line 516
    .local v0, "formatSupport":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    if-ge v1, v2, :cond_0

    .line 517
    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v2

    invoke-interface {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I

    move-result v2

    aput v2, v0, v1

    .line 516
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 519
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method private static getMixedMimeTypeAdaptationSupports([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;)[I
    .locals 3
    .param p0, "rendererCapabilities"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 534
    array-length v0, p0

    new-array v0, v0, [I

    .line 535
    .local v0, "mixedMimeTypeAdaptationSupport":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 536
    aget-object v2, p0, v1

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->supportsMixedMimeTypeAdaptation()I

    move-result v2

    aput v2, v0, v1

    .line 535
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 538
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method


# virtual methods
.method public final getCurrentMappedTrackInfo()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .locals 1

    .line 325
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;->currentMappedTrackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;

    return-object v0
.end method

.method public final onSelectionActivated(Ljava/lang/Object;)V
    .locals 1
    .param p1, "info"    # Ljava/lang/Object;

    .line 332
    move-object v0, p1

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;->currentMappedTrackInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;

    .line 333
    return-void
.end method

.method protected abstract selectTracks(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;[[[I[I)Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;",
            "[[[I[I)",
            "Landroid/util/Pair<",
            "[",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;",
            "[",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation
.end method

.method public final selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    .locals 16
    .param p1, "rendererCapabilities"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;
    .param p2, "trackGroups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .param p3, "periodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p4, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 345
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    array-length v2, v0

    const/4 v3, 0x1

    add-int/2addr v2, v3

    new-array v2, v2, [I

    .line 346
    .local v2, "rendererTrackGroupCounts":[I
    array-length v4, v0

    add-int/2addr v4, v3

    new-array v4, v4, [[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    .line 347
    .local v4, "rendererTrackGroups":[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    array-length v5, v0

    add-int/2addr v5, v3

    new-array v10, v5, [[[I

    .line 348
    .local v10, "rendererFormatSupports":[[[I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    array-length v6, v4

    if-ge v5, v6, :cond_0

    .line 349
    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    new-array v6, v6, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    aput-object v6, v4, v5

    .line 350
    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    new-array v6, v6, [[I

    aput-object v6, v10, v5

    .line 348
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 355
    .end local v5    # "i":I
    :cond_0
    nop

    .line 356
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;->getMixedMimeTypeAdaptationSupports([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;)[I

    move-result-object v9

    .line 360
    .local v9, "rendererMixedMimeTypeAdaptationSupports":[I
    const/4 v5, 0x0

    .local v5, "groupIndex":I
    :goto_1
    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    if-ge v5, v6, :cond_3

    .line 361
    invoke-virtual {v1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v6

    .line 363
    .local v6, "group":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    nop

    .line 364
    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v8

    iget-object v8, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->getTrackType(Ljava/lang/String;)I

    move-result v8

    const/4 v11, 0x4

    if-ne v8, v11, :cond_1

    move v7, v3

    .line 365
    .local v7, "preferUnassociatedRenderer":Z
    :cond_1
    nop

    .line 366
    invoke-static {v0, v6, v2, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;->findRenderer([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[IZ)I

    move-result v8

    .line 371
    .local v8, "rendererIndex":I
    array-length v11, v0

    if-ne v8, v11, :cond_2

    .line 372
    iget v11, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    new-array v11, v11, [I

    goto :goto_2

    .line 373
    :cond_2
    aget-object v11, v0, v8

    invoke-static {v11, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;->getFormatSupport(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)[I

    move-result-object v11

    :goto_2
    nop

    .line 375
    .local v11, "rendererFormatSupport":[I
    aget v12, v2, v8

    .line 376
    .local v12, "rendererTrackGroupCount":I
    aget-object v13, v4, v8

    aput-object v6, v13, v12

    .line 377
    aget-object v13, v10, v8

    aput-object v11, v13, v12

    .line 378
    aget v13, v2, v8

    add-int/2addr v13, v3

    aput v13, v2, v8

    .line 360
    .end local v6    # "group":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .end local v7    # "preferUnassociatedRenderer":Z
    .end local v8    # "rendererIndex":I
    .end local v11    # "rendererFormatSupport":[I
    .end local v12    # "rendererTrackGroupCount":I
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 382
    .end local v5    # "groupIndex":I
    :cond_3
    array-length v3, v0

    new-array v8, v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 383
    .local v8, "rendererTrackGroupArrays":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    array-length v3, v0

    new-array v7, v3, [I

    .line 384
    .local v7, "rendererTrackTypes":[I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_3
    array-length v5, v0

    if-ge v3, v5, :cond_4

    .line 385
    aget v5, v2, v3

    .line 386
    .local v5, "rendererTrackGroupCount":I
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    aget-object v11, v4, v3

    .line 388
    invoke-static {v11, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->nullSafeArrayCopy([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {v6, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)V

    aput-object v6, v8, v3

    .line 389
    aget-object v6, v10, v3

    .line 390
    invoke-static {v6, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->nullSafeArrayCopy([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [[I

    aput-object v6, v10, v3

    .line 391
    aget-object v6, v0, v3

    invoke-interface {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->getTrackType()I

    move-result v6

    aput v6, v7, v3

    .line 384
    .end local v5    # "rendererTrackGroupCount":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 395
    .end local v3    # "i":I
    :cond_4
    array-length v3, v0

    aget v3, v2, v3

    .line 396
    .local v3, "unmappedTrackGroupCount":I
    new-instance v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    array-length v5, v0

    aget-object v5, v4, v5

    .line 398
    invoke-static {v5, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->nullSafeArrayCopy([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {v11, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)V

    .line 402
    .local v11, "unmappedTrackGroupArray":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;

    invoke-direct/range {v6 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;-><init>([I[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;[I[[[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;)V

    .line 410
    .local v6, "mappedTrackInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    nop

    .line 411
    move-object/from16 v5, p0

    invoke-virtual {v5, v6, v10, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;->selectTracks(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;[[[I[I)Landroid/util/Pair;

    move-result-object v12

    .line 413
    .local v12, "result":Landroid/util/Pair;, "Landroid/util/Pair<[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;>;"
    new-instance v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    iget-object v14, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v14, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    iget-object v15, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v15, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    invoke-direct {v13, v14, v15, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;Ljava/lang/Object;)V

    return-object v13
.end method
