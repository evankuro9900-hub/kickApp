.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;
.source "DefaultTrackSelector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$TextTrackScore;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;
    }
.end annotation


# static fields
.field private static final FRACTION_TO_CONSIDER_FULLSCREEN:F = 0.98f

.field private static final NO_TRACKS:[I

.field private static final WITHIN_RENDERER_CAPABILITIES_BONUS:I = 0x3e8


# instance fields
.field private allowMultipleAdaptiveSelections:Z

.field private final parametersReference:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;",
            ">;"
        }
    .end annotation
.end field

.field private final trackSelectionFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1451
    const/4 v0, 0x0

    new-array v0, v0, [I

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->NO_TRACKS:[I

    return-void
.end method

.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1463
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;-><init>()V

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;)V

    .line 1464
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 1485
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;-><init>()V

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;)V

    .line 1486
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "trackSelectionFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;

    .line 1493
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->getDefaults(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;)V

    .line 1494
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;)V
    .locals 1
    .param p1, "parameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .param p2, "trackSelectionFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;

    .line 1500
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector;-><init>()V

    .line 1501
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->trackSelectionFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;

    .line 1502
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->parametersReference:Ljava/util/concurrent/atomic/AtomicReference;

    .line 1503
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;)V
    .locals 1
    .param p1, "trackSelectionFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1480
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->DEFAULT_WITHOUT_CONTEXT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;)V

    .line 1481
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;)V
    .locals 1
    .param p1, "bandwidthMeter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1474
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;)V

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;)V

    .line 1475
    return-void
.end method

.method static synthetic access$300(II)I
    .locals 1
    .param p0, "x0"    # I
    .param p1, "x1"    # I

    .line 158
    invoke-static {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->compareInts(II)I

    move-result v0

    return v0
.end method

.method static synthetic access$400(II)I
    .locals 1
    .param p0, "x0"    # I
    .param p1, "x1"    # I

    .line 158
    invoke-static {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->compareFormatValues(II)I

    move-result v0

    return v0
.end method

.method private static compareFormatValues(II)I
    .locals 1
    .param p0, "first"    # I
    .param p1, "second"    # I

    .line 2449
    const/4 v0, -0x1

    if-ne p0, v0, :cond_0

    .line 2450
    if-ne p1, v0, :cond_2

    const/4 v0, 0x0

    goto :goto_0

    .line 2451
    :cond_0
    if-ne p1, v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    sub-int v0, p0, p1

    .line 2449
    :cond_2
    :goto_0
    return v0
.end method

.method private static compareInts(II)I
    .locals 1
    .param p0, "first"    # I
    .param p1, "second"    # I

    .line 2601
    if-le p0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    if-le p1, p0, :cond_1

    const/4 v0, -0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static filterAdaptiveVideoTrackCountForMimeType(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[IILjava/lang/String;IIIILjava/util/List;)V
    .locals 11
    .param p0, "group"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .param p1, "formatSupport"    # [I
    .param p2, "requiredAdaptiveSupport"    # I
    .param p3, "mimeType"    # Ljava/lang/String;
    .param p4, "maxVideoWidth"    # I
    .param p5, "maxVideoHeight"    # I
    .param p6, "maxVideoFrameRate"    # I
    .param p7, "maxVideoBitrate"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;",
            "[II",
            "Ljava/lang/String;",
            "IIII",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1968
    .local p8, "selectedTrackIndices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    move-object/from16 v0, p8

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_0
    if-ltz v1, :cond_1

    .line 1969
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 1970
    .local v2, "trackIndex":I
    nop

    .line 1971
    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v3

    aget v5, p1, v2

    .line 1970
    move v6, p2

    move-object v4, p3

    move v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    invoke-static/range {v3 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->isSupportedAdaptiveVideoTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/lang/String;IIIIII)Z

    move-result v3

    if-nez v3, :cond_0

    .line 1979
    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1968
    .end local v2    # "trackIndex":I
    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 1982
    .end local v1    # "i":I
    :cond_1
    return-void
.end method

.method private static getAdaptiveAudioTrackCount(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;IZZZ)I
    .locals 10
    .param p0, "group"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .param p1, "formatSupport"    # [I
    .param p2, "configuration"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;
    .param p3, "maxAudioBitrate"    # I
    .param p4, "allowMixedMimeTypeAdaptiveness"    # Z
    .param p5, "allowMixedSampleRateAdaptiveness"    # Z
    .param p6, "allowAudioMixedChannelCountAdaptiveness"    # Z

    .line 2214
    const/4 v0, 0x0

    .line 2215
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    if-ge v1, v2, :cond_1

    .line 2216
    nop

    .line 2217
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v3

    aget v4, p1, v1

    .line 2216
    move-object v5, p2

    move v6, p3

    move v7, p4

    move v8, p5

    move/from16 v9, p6

    invoke-static/range {v3 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->isSupportedAdaptiveAudioTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;IZZZ)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2224
    add-int/lit8 v0, v0, 0x1

    .line 2215
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2227
    .end local v1    # "i":I
    :cond_1
    return v0
.end method

.method private static getAdaptiveAudioTracks(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[IIZZZ)[I
    .locals 13
    .param p0, "group"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .param p1, "formatSupport"    # [I
    .param p2, "maxAudioBitrate"    # I
    .param p3, "allowMixedMimeTypeAdaptiveness"    # Z
    .param p4, "allowMixedSampleRateAdaptiveness"    # Z
    .param p5, "allowAudioMixedChannelCountAdaptiveness"    # Z

    .line 2159
    const/4 v1, 0x0

    .line 2160
    .local v1, "selectedConfigurationTrackCount":I
    const/4 v2, 0x0

    .line 2161
    .local v2, "selectedConfiguration":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    move-object v7, v3

    .line 2162
    .local v7, "seenConfigurationTuples":Ljava/util/HashSet;, "Ljava/util/HashSet<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;>;"
    const/4 v3, 0x0

    move v8, v1

    move-object v9, v2

    move v10, v3

    .end local v1    # "selectedConfigurationTrackCount":I
    .end local v2    # "selectedConfiguration":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;
    .local v8, "selectedConfigurationTrackCount":I
    .local v9, "selectedConfiguration":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;
    .local v10, "i":I
    :goto_0
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    if-ge v10, v1, :cond_1

    .line 2163
    invoke-virtual {p0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v11

    .line 2164
    .local v11, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;

    iget v1, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    iget v3, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    iget-object v4, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-direct {v2, v1, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;-><init>(IILjava/lang/String;)V

    .line 2167
    .local v2, "configuration":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;
    invoke-virtual {v7, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2168
    nop

    .line 2169
    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    invoke-static/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->getAdaptiveAudioTrackCount(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;IZZZ)I

    move-result v12

    .line 2177
    .local v12, "configurationCount":I
    if-le v12, v8, :cond_0

    .line 2178
    move-object v0, v2

    .line 2179
    .end local v9    # "selectedConfiguration":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;
    .local v0, "selectedConfiguration":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;
    move v1, v12

    move-object v9, v0

    move v8, v1

    .line 2162
    .end local v0    # "selectedConfiguration":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;
    .end local v2    # "configuration":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;
    .end local v11    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v12    # "configurationCount":I
    .restart local v9    # "selectedConfiguration":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;
    :cond_0
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 2184
    .end local v10    # "i":I
    :cond_1
    const/4 v0, 0x1

    if-le v8, v0, :cond_4

    .line 2185
    invoke-static {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2186
    new-array v10, v8, [I

    .line 2187
    .local v10, "adaptiveIndices":[I
    const/4 v0, 0x0

    .line 2188
    .local v0, "index":I
    const/4 v1, 0x0

    move v11, v0

    move v12, v1

    .end local v0    # "index":I
    .local v11, "index":I
    .local v12, "i":I
    :goto_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    if-ge v12, v0, :cond_3

    .line 2189
    invoke-virtual {p0, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    .line 2190
    .local v0, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    aget v1, p1, v12

    move v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move-object v2, v9

    .end local v9    # "selectedConfiguration":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;
    .local v2, "selectedConfiguration":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;
    invoke-static/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->isSupportedAdaptiveAudioTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;IZZZ)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2198
    add-int/lit8 v1, v11, 0x1

    .end local v11    # "index":I
    .local v1, "index":I
    aput v12, v10, v11

    move v11, v1

    .line 2188
    .end local v0    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v1    # "index":I
    .restart local v11    # "index":I
    :cond_2
    add-int/lit8 v12, v12, 0x1

    move-object v9, v2

    goto :goto_1

    .line 2201
    .end local v2    # "selectedConfiguration":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;
    .end local v12    # "i":I
    .restart local v9    # "selectedConfiguration":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;
    :cond_3
    return-object v10

    .line 2203
    .end local v10    # "adaptiveIndices":[I
    .end local v11    # "index":I
    :cond_4
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->NO_TRACKS:[I

    return-object v0
.end method

.method private static getAdaptiveVideoTrackCountForMimeType(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[IILjava/lang/String;IIIILjava/util/List;)I
    .locals 12
    .param p0, "group"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .param p1, "formatSupport"    # [I
    .param p2, "requiredAdaptiveSupport"    # I
    .param p3, "mimeType"    # Ljava/lang/String;
    .param p4, "maxVideoWidth"    # I
    .param p5, "maxVideoHeight"    # I
    .param p6, "maxVideoFrameRate"    # I
    .param p7, "maxVideoBitrate"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;",
            "[II",
            "Ljava/lang/String;",
            "IIII",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 1940
    .local p8, "selectedTrackIndices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    .line 1941
    .local v0, "adaptiveTrackCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-interface/range {p8 .. p8}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1942
    move-object/from16 v2, p8

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 1943
    .local v3, "trackIndex":I
    nop

    .line 1944
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v4

    aget v6, p1, v3

    .line 1943
    move v7, p2

    move-object v5, p3

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v11, p7

    invoke-static/range {v4 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->isSupportedAdaptiveVideoTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/lang/String;IIIIII)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1952
    add-int/lit8 v0, v0, 0x1

    .line 1941
    .end local v3    # "trackIndex":I
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    move-object/from16 v2, p8

    .line 1955
    .end local v1    # "i":I
    return v0
.end method

.method private static getAdaptiveVideoTracksForGroup(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[IZIIIIIIIZ)[I
    .locals 18
    .param p0, "group"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .param p1, "formatSupport"    # [I
    .param p2, "allowMixedMimeTypes"    # Z
    .param p3, "requiredAdaptiveSupport"    # I
    .param p4, "maxVideoWidth"    # I
    .param p5, "maxVideoHeight"    # I
    .param p6, "maxVideoFrameRate"    # I
    .param p7, "maxVideoBitrate"    # I
    .param p8, "viewportWidth"    # I
    .param p9, "viewportHeight"    # I
    .param p10, "viewportOrientationMayChange"    # Z

    .line 1877
    move-object/from16 v0, p0

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    const/4 v9, 0x2

    if-ge v1, v9, :cond_0

    .line 1878
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->NO_TRACKS:[I

    return-object v1

    .line 1881
    :cond_0
    move/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    invoke-static {v0, v10, v11, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->getViewportFilteredTrackIndices(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;IIZ)Ljava/util/List;

    move-result-object v8

    .line 1883
    .local v8, "selectedTrackIndices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v1

    if-ge v1, v9, :cond_1

    .line 1884
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->NO_TRACKS:[I

    return-object v1

    .line 1887
    :cond_1
    const/4 v1, 0x0

    .line 1888
    .local v1, "selectedMimeType":Ljava/lang/String;
    if-nez p2, :cond_5

    .line 1890
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    move-object v13, v2

    .line 1891
    .local v13, "seenMimeTypes":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    const/4 v2, 0x0

    .line 1892
    .local v2, "selectedMimeTypeTrackCount":I
    const/4 v3, 0x0

    move-object v14, v1

    move v15, v2

    move v1, v3

    .end local v2    # "selectedMimeTypeTrackCount":I
    .local v1, "i":I
    .local v14, "selectedMimeType":Ljava/lang/String;
    .local v15, "selectedMimeTypeTrackCount":I
    :goto_0
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 1893
    invoke-interface {v8, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 1894
    .local v2, "trackIndex":I
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v3

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 1895
    .local v3, "sampleMimeType":Ljava/lang/String;
    invoke-virtual {v13, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1896
    nop

    .line 1897
    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v16, v1

    move/from16 v17, v2

    move-object/from16 v1, p1

    move/from16 v2, p3

    .end local v1    # "i":I
    .end local v2    # "trackIndex":I
    .local v16, "i":I
    .local v17, "trackIndex":I
    invoke-static/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->getAdaptiveVideoTrackCountForMimeType(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[IILjava/lang/String;IIIILjava/util/List;)I

    move-result v9

    .line 1907
    .local v9, "countForMimeType":I
    if-le v9, v15, :cond_3

    .line 1908
    move-object v14, v3

    .line 1909
    move v0, v9

    move v15, v0

    .end local v15    # "selectedMimeTypeTrackCount":I
    .local v0, "selectedMimeTypeTrackCount":I
    goto :goto_1

    .line 1895
    .end local v0    # "selectedMimeTypeTrackCount":I
    .end local v9    # "countForMimeType":I
    .end local v16    # "i":I
    .end local v17    # "trackIndex":I
    .restart local v1    # "i":I
    .restart local v2    # "trackIndex":I
    .restart local v15    # "selectedMimeTypeTrackCount":I
    :cond_2
    move/from16 v16, v1

    move/from16 v17, v2

    .line 1892
    .end local v1    # "i":I
    .end local v2    # "trackIndex":I
    .end local v3    # "sampleMimeType":Ljava/lang/String;
    .restart local v16    # "i":I
    :cond_3
    :goto_1
    add-int/lit8 v1, v16, 0x1

    const/4 v9, 0x2

    move-object/from16 v0, p0

    .end local v16    # "i":I
    .restart local v1    # "i":I
    goto :goto_0

    :cond_4
    move/from16 v16, v1

    .end local v1    # "i":I
    .restart local v16    # "i":I
    move-object v3, v14

    goto :goto_2

    .line 1888
    .end local v13    # "seenMimeTypes":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .end local v14    # "selectedMimeType":Ljava/lang/String;
    .end local v15    # "selectedMimeTypeTrackCount":I
    .end local v16    # "i":I
    .local v1, "selectedMimeType":Ljava/lang/String;
    :cond_5
    move-object v3, v1

    .line 1916
    .end local v1    # "selectedMimeType":Ljava/lang/String;
    .local v3, "selectedMimeType":Ljava/lang/String;
    :goto_2
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    invoke-static/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->filterAdaptiveVideoTrackCountForMimeType(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[IILjava/lang/String;IIIILjava/util/List;)V

    .line 1927
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_6

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->NO_TRACKS:[I

    goto :goto_3

    :cond_6
    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->toArray(Ljava/util/List;)[I

    move-result-object v0

    :goto_3
    return-object v0
.end method

.method protected static getFormatLanguageScore(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/lang/String;Z)I
    .locals 5
    .param p0, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p1, "language"    # Ljava/lang/String;
    .param p2, "allowUndeterminedFormatLanguage"    # Z

    .line 2500
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2502
    const/4 v0, 0x4

    return v0

    .line 2504
    :cond_0
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->normalizeUndeterminedLanguageToNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2505
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->normalizeUndeterminedLanguageToNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2506
    .local v0, "formatLanguage":Ljava/lang/String;
    const/4 v1, 0x0

    if-eqz v0, :cond_5

    if-nez p1, :cond_1

    goto :goto_1

    .line 2510
    :cond_1
    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    .line 2514
    :cond_2
    const-string v2, "-"

    invoke-static {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->splitAtFirst(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v1

    .line 2515
    .local v3, "formatMainLanguage":Ljava/lang/String;
    invoke-static {p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->splitAtFirst(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v1

    .line 2516
    .local v2, "queryMainLanguage":Ljava/lang/String;
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 2518
    const/4 v1, 0x2

    return v1

    .line 2520
    :cond_3
    return v1

    .line 2512
    .end local v2    # "queryMainLanguage":Ljava/lang/String;
    .end local v3    # "formatMainLanguage":Ljava/lang/String;
    :cond_4
    :goto_0
    const/4 v1, 0x3

    return v1

    .line 2508
    :cond_5
    :goto_1
    if-eqz p2, :cond_6

    if-nez v0, :cond_6

    const/4 v1, 0x1

    :cond_6
    return v1
.end method

.method private static getMaxVideoSizeInViewport(ZIIII)Landroid/graphics/Point;
    .locals 3
    .param p0, "orientationMayChange"    # Z
    .param p1, "viewportWidth"    # I
    .param p2, "viewportHeight"    # I
    .param p3, "videoWidth"    # I
    .param p4, "videoHeight"    # I

    .line 2576
    if-eqz p0, :cond_2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-le p3, p4, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-le p1, p2, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    if-eq v2, v0, :cond_2

    .line 2578
    move v0, p1

    .line 2579
    .local v0, "tempViewportWidth":I
    move p1, p2

    .line 2580
    move p2, v0

    .line 2583
    .end local v0    # "tempViewportWidth":I
    :cond_2
    mul-int v0, p3, p2

    mul-int v1, p4, p1

    if-lt v0, v1, :cond_3

    .line 2585
    new-instance v0, Landroid/graphics/Point;

    mul-int v1, p1, p4

    invoke-static {v1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->ceilDivide(II)I

    move-result v1

    invoke-direct {v0, p1, v1}, Landroid/graphics/Point;-><init>(II)V

    return-object v0

    .line 2588
    :cond_3
    new-instance v0, Landroid/graphics/Point;

    mul-int v1, p2, p3

    invoke-static {v1, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->ceilDivide(II)I

    move-result v1

    invoke-direct {v0, v1, p2}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method private static getViewportFilteredTrackIndices(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;IIZ)Ljava/util/List;
    .locals 10
    .param p0, "group"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .param p1, "viewportWidth"    # I
    .param p2, "viewportHeight"    # I
    .param p3, "orientationMayChange"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;",
            "IIZ)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 2526
    new-instance v0, Ljava/util/ArrayList;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 2527
    .local v0, "selectedTrackIndices":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    if-ge v1, v2, :cond_0

    .line 2528
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2527
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2531
    .end local v1    # "i":I
    :cond_0
    const v1, 0x7fffffff

    if-eq p1, v1, :cond_7

    if-ne p2, v1, :cond_1

    goto :goto_3

    .line 2536
    :cond_1
    const v2, 0x7fffffff

    .line 2537
    .local v2, "maxVideoPixelsToRetain":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    if-ge v3, v4, :cond_3

    .line 2538
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v4

    .line 2542
    .local v4, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    if-lez v5, :cond_2

    iget v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    if-lez v5, :cond_2

    .line 2543
    iget v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget v6, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    invoke-static {p3, p1, p2, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->getMaxVideoSizeInViewport(ZIIII)Landroid/graphics/Point;

    move-result-object v5

    .line 2545
    .local v5, "maxVideoSizeInViewport":Landroid/graphics/Point;
    iget v6, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget v7, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    mul-int/2addr v6, v7

    .line 2546
    .local v6, "videoPixels":I
    iget v7, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget v8, v5, Landroid/graphics/Point;->x:I

    int-to-float v8, v8

    const v9, 0x3f7ae148    # 0.98f

    mul-float/2addr v8, v9

    float-to-int v8, v8

    if-lt v7, v8, :cond_2

    iget v7, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    iget v8, v5, Landroid/graphics/Point;->y:I

    int-to-float v8, v8

    mul-float/2addr v8, v9

    float-to-int v8, v8

    if-lt v7, v8, :cond_2

    if-ge v6, v2, :cond_2

    .line 2549
    move v2, v6

    .line 2537
    .end local v4    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v5    # "maxVideoSizeInViewport":Landroid/graphics/Point;
    .end local v6    # "videoPixels":I
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 2557
    .end local v3    # "i":I
    :cond_3
    if-eq v2, v1, :cond_6

    .line 2558
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .restart local v1    # "i":I
    :goto_2
    if-ltz v1, :cond_6

    .line 2559
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v3

    .line 2560
    .local v3, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->getPixelCount()I

    move-result v4

    .line 2561
    .local v4, "pixelCount":I
    const/4 v5, -0x1

    if-eq v4, v5, :cond_4

    if-le v4, v2, :cond_5

    .line 2562
    :cond_4
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 2558
    .end local v3    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v4    # "pixelCount":I
    :cond_5
    add-int/lit8 v1, v1, -0x1

    goto :goto_2

    .line 2567
    .end local v1    # "i":I
    :cond_6
    return-object v0

    .line 2533
    .end local v2    # "maxVideoPixelsToRetain":I
    :cond_7
    :goto_3
    return-object v0
.end method

.method protected static isSupported(IZ)Z
    .locals 2
    .param p0, "formatSupport"    # I
    .param p1, "allowExceedsCapabilities"    # Z

    .line 2468
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->getFormatSupport(I)I

    move-result v0

    .line 2469
    .local v0, "maskedSupport":I
    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    if-eqz p1, :cond_0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    return v1
.end method

.method private static isSupportedAdaptiveAudioTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;IZZZ)Z
    .locals 4
    .param p0, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p1, "formatSupport"    # I
    .param p2, "configuration"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;
    .param p3, "maxAudioBitrate"    # I
    .param p4, "allowMixedMimeTypeAdaptiveness"    # Z
    .param p5, "allowMixedSampleRateAdaptiveness"    # Z
    .param p6, "allowAudioMixedChannelCountAdaptiveness"    # Z

    .line 2238
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->isSupported(IZ)Z

    move-result v1

    if-eqz v1, :cond_4

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    if-gt v1, p3, :cond_4

    :cond_0
    if-nez p6, :cond_1

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    if-eq v1, v2, :cond_4

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    iget v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;->channelCount:I

    if-ne v1, v3, :cond_4

    :cond_1
    if-nez p4, :cond_2

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    iget-object v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;->mimeType:Ljava/lang/String;

    .line 2245
    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    :cond_2
    if-nez p5, :cond_3

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    if-eq v1, v2, :cond_4

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    iget v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioConfigurationTuple;->sampleRate:I

    if-ne v1, v2, :cond_4

    :cond_3
    const/4 v0, 0x1

    goto :goto_0

    :cond_4
    nop

    .line 2238
    :goto_0
    return v0
.end method

.method private static isSupportedAdaptiveVideoTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/lang/String;IIIIII)Z
    .locals 4
    .param p0, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p1, "mimeType"    # Ljava/lang/String;
    .param p2, "formatSupport"    # I
    .param p3, "requiredAdaptiveSupport"    # I
    .param p4, "maxVideoWidth"    # I
    .param p5, "maxVideoHeight"    # I
    .param p6, "maxVideoFrameRate"    # I
    .param p7, "maxVideoBitrate"    # I

    .line 1993
    const/4 v0, 0x0

    invoke-static {p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->isSupported(IZ)Z

    move-result v1

    if-eqz v1, :cond_5

    and-int v1, p2, p3

    if-eqz v1, :cond_5

    if-eqz p1, :cond_0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 1995
    invoke-static {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_0
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    if-gt v1, p4, :cond_5

    :cond_1
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    if-eq v1, v2, :cond_2

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    if-gt v1, p5, :cond_5

    :cond_2
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    const/high16 v3, -0x40800000    # -1.0f

    cmpl-float v1, v1, v3

    if-eqz v1, :cond_3

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    int-to-float v3, p6

    cmpg-float v1, v1, v3

    if-gtz v1, :cond_5

    :cond_3
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    if-eq v1, v2, :cond_4

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    if-gt v1, p7, :cond_5

    :cond_4
    const/4 v0, 0x1

    goto :goto_0

    :cond_5
    nop

    .line 1993
    :goto_0
    return v0
.end method

.method private static maybeConfigureRenderersForTunneling(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;[[[I[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;I)V
    .locals 10
    .param p0, "mappedTrackInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .param p1, "renderererFormatSupports"    # [[[I
    .param p2, "rendererConfigurations"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;
    .param p3, "trackSelections"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .param p4, "tunnelingAudioSessionId"    # I

    .line 2371
    if-nez p4, :cond_0

    .line 2372
    return-void

    .line 2376
    :cond_0
    const/4 v0, -0x1

    .line 2377
    .local v0, "tunnelingAudioRendererIndex":I
    const/4 v1, -0x1

    .line 2378
    .local v1, "tunnelingVideoRendererIndex":I
    const/4 v2, 0x1

    .line 2379
    .local v2, "enableTunneling":Z
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getRendererCount()I

    move-result v4

    const/4 v5, 0x1

    const/4 v6, -0x1

    if-ge v3, v4, :cond_6

    .line 2380
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getRendererType(I)I

    move-result v4

    .line 2381
    .local v4, "rendererType":I
    aget-object v7, p3, v3

    .line 2382
    .local v7, "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    if-eq v4, v5, :cond_1

    const/4 v8, 0x2

    if-ne v4, v8, :cond_5

    :cond_1
    if-eqz v7, :cond_5

    .line 2384
    aget-object v8, p1, v3

    .line 2385
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getTrackGroups(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v9

    .line 2384
    invoke-static {v8, v9, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->rendererSupportsTunneling([[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 2386
    if-ne v4, v5, :cond_3

    .line 2387
    if-eq v0, v6, :cond_2

    .line 2388
    const/4 v2, 0x0

    .line 2389
    goto :goto_2

    .line 2391
    :cond_2
    move v0, v3

    goto :goto_1

    .line 2394
    :cond_3
    if-eq v1, v6, :cond_4

    .line 2395
    const/4 v2, 0x0

    .line 2396
    goto :goto_2

    .line 2398
    :cond_4
    move v1, v3

    .line 2379
    .end local v4    # "rendererType":I
    .end local v7    # "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    :cond_5
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2404
    .end local v3    # "i":I
    :cond_6
    :goto_2
    if-eq v0, v6, :cond_7

    if-eq v1, v6, :cond_7

    goto :goto_3

    :cond_7
    const/4 v5, 0x0

    :goto_3
    and-int/2addr v2, v5

    .line 2405
    if-eqz v2, :cond_8

    .line 2406
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    invoke-direct {v3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;-><init>(I)V

    .line 2408
    .local v3, "tunnelingRendererConfiguration":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;
    aput-object v3, p2, v0

    .line 2409
    aput-object v3, p2, v1

    .line 2411
    .end local v3    # "tunnelingRendererConfiguration":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;
    :cond_8
    return-void
.end method

.method protected static normalizeUndeterminedLanguageToNull(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "language"    # Ljava/lang/String;

    .line 2481
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string/jumbo v0, "und"

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2483
    :cond_0
    move-object v0, p0

    goto :goto_1

    .line 2482
    :cond_1
    :goto_0
    const/4 v0, 0x0

    .line 2481
    :goto_1
    return-object v0
.end method

.method private static rendererSupportsTunneling([[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;)Z
    .locals 6
    .param p0, "formatSupports"    # [[I
    .param p1, "trackGroups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .param p2, "selection"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 2424
    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 2425
    return v0

    .line 2427
    :cond_0
    invoke-interface {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getTrackGroup()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->indexOf(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)I

    move-result v1

    .line 2428
    .local v1, "trackGroupIndex":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-interface {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 2430
    aget-object v3, p0, v1

    invoke-interface {p2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getIndexInTrackGroup(I)I

    move-result v4

    aget v3, v3, v4

    .line 2431
    .local v3, "trackFormatSupport":I
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->getTunnelingSupport(I)I

    move-result v4

    const/16 v5, 0x20

    if-eq v4, v5, :cond_1

    .line 2433
    return v0

    .line 2428
    .end local v3    # "trackFormatSupport":I
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2436
    .end local v2    # "i":I
    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method private static selectAdaptiveVideoTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;[[IILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;
    .locals 12
    .param p0, "groups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .param p1, "formatSupport"    # [[I
    .param p2, "mixedMimeTypeAdaptationSupports"    # I
    .param p3, "params"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 1837
    iget-boolean v0, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowVideoNonSeamlessAdaptiveness:Z

    if-eqz v0, :cond_0

    .line 1838
    const/16 v0, 0x18

    goto :goto_0

    .line 1839
    :cond_0
    const/16 v0, 0x10

    :goto_0
    move v4, v0

    .line 1840
    .local v4, "requiredAdaptiveSupport":I
    iget-boolean v0, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowVideoMixedMimeTypeAdaptiveness:Z

    if-eqz v0, :cond_1

    and-int v0, p2, v4

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    move v3, v0

    .line 1843
    .local v3, "allowMixedMimeTypes":Z
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_2
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    if-ge v0, v1, :cond_3

    .line 1844
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v1

    .line 1845
    .local v1, "group":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    aget-object v2, p1, v0

    iget v5, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoWidth:I

    iget v6, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoHeight:I

    iget v7, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoFrameRate:I

    iget v8, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoBitrate:I

    iget v9, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportWidth:I

    iget v10, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportHeight:I

    iget-boolean v11, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportOrientationMayChange:Z

    .line 1846
    invoke-static/range {v1 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->getAdaptiveVideoTracksForGroup(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[IZIIIIIIIZ)[I

    move-result-object v2

    .line 1858
    .local v2, "adaptiveTracks":[I
    array-length v5, v2

    if-lez v5, :cond_2

    .line 1859
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;

    invoke-direct {v5, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[I)V

    return-object v5

    .line 1843
    .end local v1    # "group":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .end local v2    # "adaptiveTracks":[I
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 1862
    .end local v0    # "i":I
    :cond_3
    const/4 v0, 0x0

    return-object v0
.end method

.method private static selectFixedVideoTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;[[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;
    .locals 21
    .param p0, "groups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .param p1, "formatSupports"    # [[I
    .param p2, "params"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 2005
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const/4 v2, 0x0

    .line 2006
    .local v2, "selectedGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    const/4 v3, 0x0

    .line 2007
    .local v3, "selectedTrackIndex":I
    const/4 v4, 0x0

    .line 2008
    .local v4, "selectedTrackScore":I
    const/4 v5, -0x1

    .line 2009
    .local v5, "selectedBitrate":I
    const/4 v6, -0x1

    .line 2010
    .local v6, "selectedPixelCount":I
    const/4 v7, 0x0

    .local v7, "groupIndex":I
    :goto_0
    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    if-ge v7, v8, :cond_11

    .line 2011
    invoke-virtual {v0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v8

    .line 2012
    .local v8, "trackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    iget v9, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportWidth:I

    iget v10, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportHeight:I

    iget-boolean v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportOrientationMayChange:Z

    invoke-static {v8, v9, v10, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->getViewportFilteredTrackIndices(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;IIZ)Ljava/util/List;

    move-result-object v9

    .line 2014
    .local v9, "selectedTrackIndices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    aget-object v10, p1, v7

    .line 2015
    .local v10, "trackFormatSupport":[I
    const/4 v11, 0x0

    .local v11, "trackIndex":I
    :goto_1
    iget v12, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    if-ge v11, v12, :cond_10

    .line 2016
    aget v12, v10, v11

    iget-boolean v13, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedRendererCapabilitiesIfNecessary:Z

    invoke-static {v12, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->isSupported(IZ)Z

    move-result v12

    if-eqz v12, :cond_f

    .line 2018
    invoke-virtual {v8, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v12

    .line 2019
    .local v12, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    nop

    .line 2020
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v9, v13}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_4

    iget v13, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    const/4 v15, -0x1

    if-eq v13, v15, :cond_0

    iget v13, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->width:I

    iget v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoWidth:I

    if-gt v13, v14, :cond_4

    :cond_0
    iget v13, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    if-eq v13, v15, :cond_1

    iget v13, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->height:I

    iget v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoHeight:I

    if-gt v13, v14, :cond_4

    :cond_1
    iget v13, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    const/high16 v14, -0x40800000    # -1.0f

    cmpl-float v13, v13, v14

    if-eqz v13, :cond_2

    iget v13, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->frameRate:F

    iget v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoFrameRate:I

    int-to-float v14, v14

    cmpg-float v13, v13, v14

    if-gtz v13, :cond_4

    :cond_2
    iget v13, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    if-eq v13, v15, :cond_3

    iget v13, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    iget v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoBitrate:I

    if-gt v13, v14, :cond_4

    :cond_3
    const/4 v13, 0x1

    goto :goto_2

    :cond_4
    const/4 v13, 0x0

    .line 2027
    .local v13, "isWithinConstraints":Z
    :goto_2
    if-nez v13, :cond_5

    iget-boolean v14, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedVideoConstraintsIfNecessary:Z

    if-nez v14, :cond_5

    .line 2029
    goto/16 :goto_a

    .line 2031
    :cond_5
    if-eqz v13, :cond_6

    const/4 v14, 0x2

    goto :goto_3

    :cond_6
    const/4 v14, 0x1

    .line 2032
    .local v14, "trackScore":I
    :goto_3
    aget v15, v10, v11

    const/4 v0, 0x0

    invoke-static {v15, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->isSupported(IZ)Z

    move-result v15

    .line 2033
    .local v15, "isWithinCapabilities":Z
    if-eqz v15, :cond_7

    .line 2034
    add-int/lit16 v14, v14, 0x3e8

    .line 2036
    :cond_7
    if-le v14, v4, :cond_8

    const/16 v17, 0x1

    goto :goto_4

    :cond_8
    move/from16 v17, v0

    .line 2037
    .local v17, "selectTrack":Z
    :goto_4
    if-ne v14, v4, :cond_e

    .line 2038
    iget v0, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    invoke-static {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->compareFormatValues(II)I

    move-result v0

    .line 2039
    .local v0, "bitrateComparison":I
    move/from16 v18, v0

    .end local v0    # "bitrateComparison":I
    .local v18, "bitrateComparison":I
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceLowestBitrate:Z

    if-eqz v0, :cond_a

    if-eqz v18, :cond_a

    .line 2041
    if-gez v18, :cond_9

    const/16 v16, 0x1

    goto :goto_5

    :cond_9
    const/16 v16, 0x0

    :goto_5
    move/from16 v17, v16

    goto :goto_9

    .line 2047
    :cond_a
    invoke-virtual {v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->getPixelCount()I

    move-result v0

    .line 2048
    .local v0, "formatPixelCount":I
    if-eq v0, v6, :cond_b

    .line 2049
    invoke-static {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->compareFormatValues(II)I

    move-result v19

    move/from16 v20, v19

    move/from16 v19, v0

    move/from16 v0, v20

    goto :goto_6

    .line 2050
    :cond_b
    move/from16 v19, v0

    .end local v0    # "formatPixelCount":I
    .local v19, "formatPixelCount":I
    iget v0, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    invoke-static {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->compareFormatValues(II)I

    move-result v0

    :goto_6
    nop

    .line 2051
    .local v0, "comparisonResult":I
    if-eqz v15, :cond_c

    if-eqz v13, :cond_c

    .line 2052
    if-lez v0, :cond_d

    goto :goto_7

    :cond_c
    if-gez v0, :cond_d

    :goto_7
    const/16 v16, 0x1

    goto :goto_8

    :cond_d
    const/16 v16, 0x0

    :goto_8
    move/from16 v17, v16

    .line 2055
    .end local v0    # "comparisonResult":I
    .end local v18    # "bitrateComparison":I
    .end local v19    # "formatPixelCount":I
    :cond_e
    :goto_9
    if-eqz v17, :cond_f

    .line 2056
    move-object v2, v8

    .line 2057
    move v3, v11

    .line 2058
    move v4, v14

    .line 2059
    iget v5, v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    .line 2060
    invoke-virtual {v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->getPixelCount()I

    move-result v6

    .line 2015
    .end local v12    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v13    # "isWithinConstraints":Z
    .end local v14    # "trackScore":I
    .end local v15    # "isWithinCapabilities":Z
    .end local v17    # "selectTrack":Z
    :cond_f
    :goto_a
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, p0

    goto/16 :goto_1

    .line 2010
    .end local v8    # "trackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .end local v9    # "selectedTrackIndices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v10    # "trackFormatSupport":[I
    .end local v11    # "trackIndex":I
    :cond_10
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p0

    goto/16 :goto_0

    .line 2065
    .end local v7    # "groupIndex":I
    :cond_11
    if-nez v2, :cond_12

    .line 2066
    const/4 v0, 0x0

    goto :goto_b

    .line 2067
    :cond_12
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;

    filled-new-array {v3}, [I

    move-result-object v7

    invoke-direct {v0, v2, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[I)V

    .line 2065
    :goto_b
    return-object v0
.end method


# virtual methods
.method public buildUponParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 1

    .line 1537
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->getParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->buildUpon()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    return-object v0
.end method

.method public final clearSelectionOverride(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;)V
    .locals 1
    .param p1, "rendererIndex"    # I
    .param p2, "groups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1578
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->buildUponParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->clearSelectionOverride(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->setParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;)V

    .line 1579
    return-void
.end method

.method public final clearSelectionOverrides()V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1590
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->buildUponParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->clearSelectionOverrides()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->setParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;)V

    .line 1591
    return-void
.end method

.method public final clearSelectionOverrides(I)V
    .locals 1
    .param p1, "rendererIndex"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1584
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->buildUponParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->clearSelectionOverrides(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->setParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;)V

    .line 1585
    return-void
.end method

.method public experimental_allowMultipleAdaptiveSelections()V
    .locals 1

    .line 1605
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->allowMultipleAdaptiveSelections:Z

    .line 1606
    return-void
.end method

.method public getParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .locals 1

    .line 1532
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->parametersReference:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    return-object v0
.end method

.method public final getRendererDisabled(I)Z
    .locals 1
    .param p1, "rendererIndex"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1549
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->getParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->getRendererDisabled(I)Z

    move-result v0

    return v0
.end method

.method public final getSelectionOverride(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;
    .locals 1
    .param p1, "rendererIndex"    # I
    .param p2, "groups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1572
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->getParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->getSelectionOverride(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    move-result-object v0

    return-object v0
.end method

.method public final hasSelectionOverride(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;)Z
    .locals 1
    .param p1, "rendererIndex"    # I
    .param p2, "groups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1565
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->getParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->hasSelectionOverride(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;)Z

    move-result v0

    return v0
.end method

.method protected selectAllTracks(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;[[[I[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;
    .locals 19
    .param p1, "mappedTrackInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .param p2, "rendererFormatSupports"    # [[[I
    .param p3, "rendererMixedMimeTypeAdaptationSupports"    # [I
    .param p4, "params"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1698
    move-object/from16 v6, p1

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getRendererCount()I

    move-result v7

    .line 1699
    .local v7, "rendererCount":I
    new-array v8, v7, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;

    .line 1702
    .local v8, "definitions":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;
    const/4 v0, 0x0

    .line 1703
    .local v0, "seenVideoRendererWithMappedTracks":Z
    const/4 v1, 0x0

    .line 1704
    .local v1, "selectedVideoTracks":Z
    const/4 v2, 0x0

    move v9, v0

    move v10, v1

    move v11, v2

    .end local v0    # "seenVideoRendererWithMappedTracks":Z
    .end local v1    # "selectedVideoTracks":Z
    .local v9, "seenVideoRendererWithMappedTracks":Z
    .local v10, "selectedVideoTracks":Z
    .local v11, "i":I
    :goto_0
    const/4 v13, 0x1

    if-ge v11, v7, :cond_4

    .line 1705
    const/4 v0, 0x2

    invoke-virtual {v6, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getRendererType(I)I

    move-result v1

    if-ne v0, v1, :cond_3

    .line 1706
    if-nez v10, :cond_1

    .line 1707
    nop

    .line 1709
    invoke-virtual {v6, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getTrackGroups(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v1

    aget-object v2, p2, v11

    aget v3, p3, v11

    .line 1708
    const/4 v5, 0x1

    move-object/from16 v0, p0

    move-object/from16 v4, p4

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->selectVideoTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;[[IILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;

    move-result-object v1

    aput-object v1, v8, v11

    .line 1714
    aget-object v1, v8, v11

    if-eqz v1, :cond_0

    move v1, v13

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_1
    move v10, v1

    goto :goto_2

    .line 1706
    :cond_1
    move-object/from16 v0, p0

    .line 1716
    :goto_2
    invoke-virtual {v6, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getTrackGroups(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v1

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    if-lez v1, :cond_2

    move v12, v13

    goto :goto_3

    :cond_2
    const/4 v12, 0x0

    :goto_3
    or-int v1, v9, v12

    move v9, v1

    .end local v9    # "seenVideoRendererWithMappedTracks":Z
    .local v1, "seenVideoRendererWithMappedTracks":Z
    goto :goto_4

    .line 1705
    .end local v1    # "seenVideoRendererWithMappedTracks":Z
    .restart local v9    # "seenVideoRendererWithMappedTracks":Z
    :cond_3
    move-object/from16 v0, p0

    .line 1704
    :goto_4
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    :cond_4
    move-object/from16 v0, p0

    .line 1720
    .end local v11    # "i":I
    const/4 v1, 0x0

    .line 1721
    .local v1, "selectedAudioTrackScore":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;
    const/4 v2, 0x0

    .line 1722
    .local v2, "selectedAudioLanguage":Ljava/lang/String;
    const/4 v3, -0x1

    .line 1723
    .local v3, "selectedAudioRendererIndex":I
    const/4 v4, 0x0

    move-object v11, v1

    move-object v14, v2

    move v15, v3

    move v1, v4

    .end local v2    # "selectedAudioLanguage":Ljava/lang/String;
    .end local v3    # "selectedAudioRendererIndex":I
    .local v1, "i":I
    .local v11, "selectedAudioTrackScore":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;
    .local v14, "selectedAudioLanguage":Ljava/lang/String;
    .local v15, "selectedAudioRendererIndex":I
    :goto_5
    const/16 v16, 0x0

    const/4 v2, -0x1

    if-ge v1, v7, :cond_b

    .line 1724
    invoke-virtual {v6, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getRendererType(I)I

    move-result v3

    if-ne v13, v3, :cond_9

    .line 1725
    iget-boolean v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->allowMultipleAdaptiveSelections:Z

    if-nez v3, :cond_6

    if-nez v9, :cond_5

    goto :goto_6

    :cond_5
    const/4 v5, 0x0

    goto :goto_7

    :cond_6
    :goto_6
    move v5, v13

    .line 1727
    .local v5, "enableAdaptiveTrackSelection":Z
    :goto_7
    nop

    .line 1729
    move v4, v1

    .end local v1    # "i":I
    .local v4, "i":I
    invoke-virtual {v6, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getTrackGroups(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v1

    move v3, v2

    aget-object v2, p2, v4

    move/from16 v17, v3

    aget v3, p3, v4

    .line 1728
    move/from16 v12, v17

    const/16 v18, 0x0

    move/from16 v17, v4

    move-object/from16 v4, p4

    .end local v4    # "i":I
    .local v17, "i":I
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->selectAudioTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;[[IILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;Z)Landroid/util/Pair;

    move-result-object v1

    .line 1734
    .local v1, "audioSelection":Landroid/util/Pair;, "Landroid/util/Pair<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;>;"
    if-eqz v1, :cond_a

    if-eqz v11, :cond_7

    iget-object v2, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;

    .line 1736
    invoke-virtual {v2, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->compareTo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;)I

    move-result v2

    if-lez v2, :cond_a

    .line 1737
    :cond_7
    if-eq v15, v12, :cond_8

    .line 1740
    aput-object v16, v8, v15

    .line 1742
    :cond_8
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;

    .line 1743
    .local v2, "definition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;
    aput-object v2, v8, v17

    .line 1745
    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;->group:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    iget-object v12, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;->tracks:[I

    aget v12, v12, v18

    invoke-virtual {v3, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v3

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    .line 1746
    .end local v14    # "selectedAudioLanguage":Ljava/lang/String;
    .local v3, "selectedAudioLanguage":Ljava/lang/String;
    iget-object v12, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v11, v12

    check-cast v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;

    .line 1747
    move/from16 v12, v17

    move-object v14, v3

    move v15, v12

    .end local v15    # "selectedAudioRendererIndex":I
    .local v12, "selectedAudioRendererIndex":I
    goto :goto_8

    .line 1724
    .end local v2    # "definition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;
    .end local v3    # "selectedAudioLanguage":Ljava/lang/String;
    .end local v5    # "enableAdaptiveTrackSelection":Z
    .end local v12    # "selectedAudioRendererIndex":I
    .end local v17    # "i":I
    .local v1, "i":I
    .restart local v14    # "selectedAudioLanguage":Ljava/lang/String;
    .restart local v15    # "selectedAudioRendererIndex":I
    :cond_9
    move-object/from16 v4, p4

    move/from16 v17, v1

    const/16 v18, 0x0

    .line 1723
    .end local v1    # "i":I
    .restart local v17    # "i":I
    :cond_a
    :goto_8
    add-int/lit8 v1, v17, 0x1

    .end local v17    # "i":I
    .restart local v1    # "i":I
    goto :goto_5

    :cond_b
    move-object/from16 v4, p4

    move/from16 v17, v1

    move v12, v2

    .line 1752
    .end local v1    # "i":I
    const/4 v1, 0x0

    .line 1753
    .local v1, "selectedTextTrackScore":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$TextTrackScore;
    const/4 v2, -0x1

    .line 1754
    .local v2, "selectedTextRendererIndex":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_9
    if-ge v3, v7, :cond_f

    .line 1755
    invoke-virtual {v6, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getRendererType(I)I

    move-result v5

    .line 1756
    .local v5, "trackType":I
    packed-switch v5, :pswitch_data_0

    .line 1782
    nop

    .line 1784
    invoke-virtual {v6, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getTrackGroups(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v12

    aget-object v13, p2, v3

    .line 1783
    invoke-virtual {v0, v5, v12, v13, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->selectOtherTrack(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;[[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;

    move-result-object v12

    aput-object v12, v8, v3

    goto :goto_a

    .line 1762
    :pswitch_0
    nop

    .line 1764
    invoke-virtual {v6, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getTrackGroups(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v13

    aget-object v12, p2, v3

    .line 1763
    invoke-virtual {v0, v13, v12, v4, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->selectTextTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;[[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v12

    .line 1768
    .local v12, "textSelection":Landroid/util/Pair;, "Landroid/util/Pair<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$TextTrackScore;>;"
    if-eqz v12, :cond_e

    if-eqz v1, :cond_c

    iget-object v13, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$TextTrackScore;

    .line 1770
    invoke-virtual {v13, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$TextTrackScore;->compareTo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$TextTrackScore;)I

    move-result v13

    if-lez v13, :cond_e

    .line 1771
    :cond_c
    const/4 v13, -0x1

    if-eq v2, v13, :cond_d

    .line 1774
    aput-object v16, v8, v2

    .line 1776
    :cond_d
    iget-object v13, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;

    aput-object v13, v8, v3

    .line 1777
    iget-object v13, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v1, v13

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$TextTrackScore;

    .line 1778
    move v2, v3

    goto :goto_a

    .line 1760
    .end local v12    # "textSelection":Landroid/util/Pair;, "Landroid/util/Pair<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$TextTrackScore;>;"
    :pswitch_1
    nop

    .line 1754
    .end local v5    # "trackType":I
    :cond_e
    :goto_a
    add-int/lit8 v3, v3, 0x1

    const/4 v12, -0x1

    goto :goto_9

    .line 1789
    .end local v3    # "i":I
    :cond_f
    return-object v8

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected selectAudioTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;[[IILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;Z)Landroid/util/Pair;
    .locals 10
    .param p1, "groups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .param p2, "formatSupports"    # [[I
    .param p3, "mixedMimeTypeAdaptationSupports"    # I
    .param p4, "params"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .param p5, "enableAdaptiveTrackSelection"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;",
            "[[II",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;",
            "Z)",
            "Landroid/util/Pair<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 2096
    const/4 v0, -0x1

    .line 2097
    .local v0, "selectedTrackIndex":I
    const/4 v1, -0x1

    .line 2098
    .local v1, "selectedGroupIndex":I
    const/4 v2, 0x0

    .line 2099
    .local v2, "selectedTrackScore":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;
    const/4 v3, 0x0

    .local v3, "groupIndex":I
    :goto_0
    iget v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    if-ge v3, v4, :cond_4

    .line 2100
    invoke-virtual {p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v4

    .line 2101
    .local v4, "trackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    aget-object v5, p2, v3

    .line 2102
    .local v5, "trackFormatSupport":[I
    const/4 v6, 0x0

    .local v6, "trackIndex":I
    :goto_1
    iget v7, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    if-ge v6, v7, :cond_3

    .line 2103
    aget v7, v5, v6

    iget-boolean v8, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedRendererCapabilitiesIfNecessary:Z

    invoke-static {v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->isSupported(IZ)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 2105
    invoke-virtual {v4, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v7

    .line 2106
    .local v7, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    new-instance v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;

    aget v9, v5, v6

    invoke-direct {v8, v7, p4, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;I)V

    .line 2108
    .local v8, "trackScore":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;
    iget-boolean v9, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->isWithinConstraints:Z

    if-nez v9, :cond_0

    iget-boolean v9, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedAudioConstraintsIfNecessary:Z

    if-nez v9, :cond_0

    .line 2110
    goto :goto_2

    .line 2112
    :cond_0
    if-eqz v2, :cond_1

    invoke-virtual {v8, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->compareTo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;)I

    move-result v9

    if-lez v9, :cond_2

    .line 2113
    :cond_1
    move v1, v3

    .line 2114
    move v0, v6

    .line 2115
    move-object v2, v8

    .line 2102
    .end local v7    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v8    # "trackScore":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;
    :cond_2
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 2099
    .end local v4    # "trackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .end local v5    # "trackFormatSupport":[I
    .end local v6    # "trackIndex":I
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2121
    .end local v3    # "groupIndex":I
    :cond_4
    const/4 v3, -0x1

    if-ne v1, v3, :cond_5

    .line 2122
    const/4 v3, 0x0

    return-object v3

    .line 2125
    :cond_5
    invoke-virtual {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v4

    .line 2127
    .local v4, "selectedGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    const/4 v3, 0x0

    .line 2128
    .local v3, "definition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;
    iget-boolean v5, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceHighestSupportedBitrate:Z

    if-nez v5, :cond_6

    iget-boolean v5, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceLowestBitrate:Z

    if-nez v5, :cond_6

    if-eqz p5, :cond_6

    .line 2132
    aget-object v5, p2, v1

    iget v6, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxAudioBitrate:I

    iget-boolean v7, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedMimeTypeAdaptiveness:Z

    iget-boolean v8, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedSampleRateAdaptiveness:Z

    iget-boolean v9, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedChannelCountAdaptiveness:Z

    .line 2133
    invoke-static/range {v4 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->getAdaptiveAudioTracks(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[IIZZZ)[I

    move-result-object v5

    .line 2140
    .local v5, "adaptiveTracks":[I
    array-length v6, v5

    if-lez v6, :cond_6

    .line 2141
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;

    invoke-direct {v6, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[I)V

    move-object v3, v6

    .line 2144
    .end local v5    # "adaptiveTracks":[I
    :cond_6
    if-nez v3, :cond_7

    .line 2146
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;

    filled-new-array {v0}, [I

    move-result-object v6

    invoke-direct {v5, v4, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[I)V

    move-object v3, v5

    .line 2149
    :cond_7
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;

    invoke-static {v3, v5}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v5

    return-object v5
.end method

.method protected selectOtherTrack(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;[[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;
    .locals 14
    .param p1, "trackType"    # I
    .param p2, "groups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .param p3, "formatSupport"    # [[I
    .param p4, "params"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 2321
    move-object/from16 v0, p2

    const/4 v1, 0x0

    .line 2322
    .local v1, "selectedGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    const/4 v2, 0x0

    .line 2323
    .local v2, "selectedTrackIndex":I
    const/4 v3, 0x0

    .line 2324
    .local v3, "selectedTrackScore":I
    const/4 v4, 0x0

    .local v4, "groupIndex":I
    :goto_0
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    if-ge v4, v5, :cond_5

    .line 2325
    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v5

    .line 2326
    .local v5, "trackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    aget-object v6, p3, v4

    .line 2327
    .local v6, "trackFormatSupport":[I
    const/4 v7, 0x0

    .local v7, "trackIndex":I
    :goto_1
    iget v8, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    if-ge v7, v8, :cond_4

    .line 2328
    aget v8, v6, v7

    move-object/from16 v9, p4

    iget-boolean v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedRendererCapabilitiesIfNecessary:Z

    invoke-static {v8, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->isSupported(IZ)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 2330
    invoke-virtual {v5, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v8

    .line 2331
    .local v8, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget v10, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    const/4 v11, 0x1

    and-int/2addr v10, v11

    const/4 v12, 0x0

    if-eqz v10, :cond_0

    move v10, v11

    goto :goto_2

    :cond_0
    move v10, v12

    .line 2332
    .local v10, "isDefault":Z
    :goto_2
    if-eqz v10, :cond_1

    const/4 v11, 0x2

    .line 2333
    .local v11, "trackScore":I
    :cond_1
    aget v13, v6, v7

    invoke-static {v13, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->isSupported(IZ)Z

    move-result v12

    if-eqz v12, :cond_2

    .line 2334
    add-int/lit16 v11, v11, 0x3e8

    .line 2336
    :cond_2
    if-le v11, v3, :cond_3

    .line 2337
    move-object v1, v5

    .line 2338
    move v2, v7

    .line 2339
    move v3, v11

    .line 2327
    .end local v8    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v10    # "isDefault":Z
    .end local v11    # "trackScore":I
    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_4
    move-object/from16 v9, p4

    .line 2324
    .end local v5    # "trackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .end local v6    # "trackFormatSupport":[I
    .end local v7    # "trackIndex":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_5
    move-object/from16 v9, p4

    .line 2344
    .end local v4    # "groupIndex":I
    if-nez v1, :cond_6

    .line 2345
    const/4 v4, 0x0

    goto :goto_3

    .line 2346
    :cond_6
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;

    filled-new-array {v2}, [I

    move-result-object v5

    invoke-direct {v4, v1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[I)V

    .line 2344
    :goto_3
    return-object v4
.end method

.method protected selectTextTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;[[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;Ljava/lang/String;)Landroid/util/Pair;
    .locals 10
    .param p1, "groups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .param p2, "formatSupport"    # [[I
    .param p3, "params"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .param p4, "selectedAudioLanguage"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;",
            "[[I",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/Pair<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$TextTrackScore;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 2274
    const/4 v0, 0x0

    .line 2275
    .local v0, "selectedGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    const/4 v1, -0x1

    .line 2276
    .local v1, "selectedTrackIndex":I
    const/4 v2, 0x0

    .line 2277
    .local v2, "selectedTrackScore":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$TextTrackScore;
    const/4 v3, 0x0

    .local v3, "groupIndex":I
    :goto_0
    iget v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    if-ge v3, v4, :cond_3

    .line 2278
    invoke-virtual {p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v4

    .line 2279
    .local v4, "trackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    aget-object v5, p2, v3

    .line 2280
    .local v5, "trackFormatSupport":[I
    const/4 v6, 0x0

    .local v6, "trackIndex":I
    :goto_1
    iget v7, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->length:I

    if-ge v6, v7, :cond_2

    .line 2281
    aget v7, v5, v6

    iget-boolean v8, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedRendererCapabilitiesIfNecessary:Z

    invoke-static {v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->isSupported(IZ)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 2283
    invoke-virtual {v4, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v7

    .line 2284
    .local v7, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    new-instance v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$TextTrackScore;

    aget v9, v5, v6

    invoke-direct {v8, v7, p3, v9, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$TextTrackScore;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;ILjava/lang/String;)V

    .line 2287
    .local v8, "trackScore":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$TextTrackScore;
    iget-boolean v9, v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$TextTrackScore;->isWithinConstraints:Z

    if-eqz v9, :cond_1

    if-eqz v2, :cond_0

    .line 2288
    invoke-virtual {v8, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$TextTrackScore;->compareTo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$TextTrackScore;)I

    move-result v9

    if-lez v9, :cond_1

    .line 2289
    :cond_0
    move-object v0, v4

    .line 2290
    move v1, v6

    .line 2291
    move-object v2, v8

    .line 2280
    .end local v7    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v8    # "trackScore":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$TextTrackScore;
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 2277
    .end local v4    # "trackGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .end local v5    # "trackFormatSupport":[I
    .end local v6    # "trackIndex":I
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2296
    .end local v3    # "groupIndex":I
    :cond_3
    if-nez v0, :cond_4

    .line 2297
    const/4 v3, 0x0

    goto :goto_2

    .line 2298
    :cond_4
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;

    filled-new-array {v1}, [I

    move-result-object v4

    invoke-direct {v3, v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[I)V

    .line 2300
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$TextTrackScore;

    .line 2298
    invoke-static {v3, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    .line 2296
    :goto_2
    return-object v3
.end method

.method protected final selectTracks(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;[[[I[I)Landroid/util/Pair;
    .locals 11
    .param p1, "mappedTrackInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;
    .param p2, "rendererFormatSupports"    # [[[I
    .param p3, "rendererMixedMimeTypeAdaptationSupports"    # [I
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

    .line 1617
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->parametersReference:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 1618
    .local v0, "params":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getRendererCount()I

    move-result v1

    .line 1619
    .local v1, "rendererCount":I
    nop

    .line 1620
    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->selectAllTracks(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;[[[I[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;

    move-result-object v2

    .line 1627
    .local v2, "definitions":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    const/4 v4, 0x0

    if-ge v3, v1, :cond_3

    .line 1628
    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->getRendererDisabled(I)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1629
    aput-object v4, v2, v3

    .line 1630
    goto :goto_2

    .line 1632
    :cond_0
    invoke-virtual {p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getTrackGroups(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v5

    .line 1633
    .local v5, "rendererTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    invoke-virtual {v0, v3, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->hasSelectionOverride(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 1634
    invoke-virtual {v0, v3, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->getSelectionOverride(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    move-result-object v6

    .line 1635
    .local v6, "override":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;
    nop

    .line 1636
    if-nez v6, :cond_1

    .line 1637
    goto :goto_1

    .line 1638
    :cond_1
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;

    iget v7, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;->groupIndex:I

    .line 1639
    invoke-virtual {v5, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    move-result-object v7

    iget-object v8, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;->tracks:[I

    iget v9, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;->reason:I

    iget v10, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;->data:I

    .line 1642
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-direct {v4, v7, v8, v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[IILjava/lang/Object;)V

    :goto_1
    aput-object v4, v2, v3

    .line 1627
    .end local v5    # "rendererTrackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .end local v6    # "override":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;
    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1647
    .end local v3    # "i":I
    :cond_3
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->trackSelectionFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;

    .line 1648
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->getBandwidthMeter()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

    move-result-object v5

    invoke-interface {v3, v2, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;->createTrackSelections([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v3

    .line 1652
    .local v3, "rendererTrackSelections":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    new-array v5, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    .line 1654
    .local v5, "rendererConfigurations":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_3
    if-ge v6, v1, :cond_7

    .line 1655
    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->getRendererDisabled(I)Z

    move-result v7

    .line 1656
    .local v7, "forceRendererDisabled":Z
    if-nez v7, :cond_5

    .line 1658
    invoke-virtual {p1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;->getRendererType(I)I

    move-result v8

    const/4 v9, 0x6

    if-eq v8, v9, :cond_4

    aget-object v8, v3, v6

    if-eqz v8, :cond_5

    :cond_4
    const/4 v8, 0x1

    goto :goto_4

    :cond_5
    const/4 v8, 0x0

    .line 1660
    .local v8, "rendererEnabled":Z
    :goto_4
    if-eqz v8, :cond_6

    sget-object v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    goto :goto_5

    :cond_6
    move-object v9, v4

    :goto_5
    aput-object v9, v5, v6

    .line 1654
    .end local v7    # "forceRendererDisabled":Z
    .end local v8    # "rendererEnabled":Z
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 1664
    .end local v6    # "i":I
    :cond_7
    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->tunnelingAudioSessionId:I

    invoke-static {p1, p2, v5, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->maybeConfigureRenderersForTunneling(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/MappingTrackSelector$MappedTrackInfo;[[[I[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;I)V

    .line 1671
    invoke-static {v5, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v4

    return-object v4
.end method

.method protected selectVideoTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;[[IILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;
    .locals 2
    .param p1, "groups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .param p2, "formatSupports"    # [[I
    .param p3, "mixedMimeTypeAdaptationSupports"    # I
    .param p4, "params"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .param p5, "enableAdaptiveTrackSelection"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation

    .line 1817
    const/4 v0, 0x0

    .line 1818
    .local v0, "definition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;
    iget-boolean v1, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceHighestSupportedBitrate:Z

    if-nez v1, :cond_0

    iget-boolean v1, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceLowestBitrate:Z

    if-nez v1, :cond_0

    if-eqz p5, :cond_0

    .line 1821
    nop

    .line 1822
    invoke-static {p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->selectAdaptiveVideoTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;[[IILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;

    move-result-object v0

    .line 1824
    :cond_0
    if-nez v0, :cond_1

    .line 1825
    invoke-static {p1, p2, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->selectFixedVideoTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;[[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;

    move-result-object v0

    .line 1827
    :cond_1
    return-object v0
.end method

.method public setParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V
    .locals 1
    .param p1, "parameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 1511
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1512
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->parametersReference:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1513
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->invalidate()V

    .line 1515
    :cond_0
    return-void
.end method

.method public setParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;)V
    .locals 1
    .param p1, "parametersBuilder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    .line 1523
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->setParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V

    .line 1524
    return-void
.end method

.method public final setRendererDisabled(IZ)V
    .locals 1
    .param p1, "rendererIndex"    # I
    .param p2, "disabled"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1543
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->buildUponParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setRendererDisabled(IZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->setParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;)V

    .line 1544
    return-void
.end method

.method public final setSelectionOverride(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;)V
    .locals 1
    .param p1, "rendererIndex"    # I
    .param p2, "groups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .param p3, "override"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1559
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->buildUponParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setSelectionOverride(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->setParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;)V

    .line 1560
    return-void
.end method

.method public setTunnelingAudioSessionId(I)V
    .locals 1
    .param p1, "tunnelingAudioSessionId"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1596
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->buildUponParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setTunnelingAudioSessionId(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->setParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;)V

    .line 1597
    return-void
.end method
