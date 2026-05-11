.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;
.source "DefaultTrackSelector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ParametersBuilder"
.end annotation


# instance fields
.field private allowAudioMixedChannelCountAdaptiveness:Z

.field private allowAudioMixedMimeTypeAdaptiveness:Z

.field private allowAudioMixedSampleRateAdaptiveness:Z

.field private allowVideoMixedMimeTypeAdaptiveness:Z

.field private allowVideoNonSeamlessAdaptiveness:Z

.field private exceedAudioConstraintsIfNecessary:Z

.field private exceedRendererCapabilitiesIfNecessary:Z

.field private exceedVideoConstraintsIfNecessary:Z

.field private forceHighestSupportedBitrate:Z

.field private forceLowestBitrate:Z

.field private maxAudioBitrate:I

.field private maxAudioChannelCount:I

.field private maxVideoBitrate:I

.field private maxVideoFrameRate:I

.field private maxVideoHeight:I

.field private maxVideoWidth:I

.field private final rendererDisabledFlags:Landroid/util/SparseBooleanArray;

.field private final selectionOverrides:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/Map<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;",
            ">;>;"
        }
    .end annotation
.end field

.field private tunnelingAudioSessionId:I

.field private viewportHeight:I

.field private viewportOrientationMayChange:Z

.field private viewportWidth:I


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 201
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;-><init>()V

    .line 202
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setInitialValuesWithoutContext()V

    .line 203
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->selectionOverrides:Landroid/util/SparseArray;

    .line 204
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->rendererDisabledFlags:Landroid/util/SparseBooleanArray;

    .line 205
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 214
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;-><init>(Landroid/content/Context;)V

    .line 215
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setInitialValuesWithoutContext()V

    .line 216
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->selectionOverrides:Landroid/util/SparseArray;

    .line 217
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->rendererDisabledFlags:Landroid/util/SparseBooleanArray;

    .line 218
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setViewportSizeToPhysicalDisplaySize(Landroid/content/Context;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    .line 219
    return-void
.end method

.method private constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V
    .locals 1
    .param p1, "initialValues"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 226
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;)V

    .line 228
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoWidth:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxVideoWidth:I

    .line 229
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoHeight:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxVideoHeight:I

    .line 230
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoFrameRate:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxVideoFrameRate:I

    .line 231
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoBitrate:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxVideoBitrate:I

    .line 232
    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedVideoConstraintsIfNecessary:Z

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->exceedVideoConstraintsIfNecessary:Z

    .line 233
    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowVideoMixedMimeTypeAdaptiveness:Z

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowVideoMixedMimeTypeAdaptiveness:Z

    .line 234
    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowVideoNonSeamlessAdaptiveness:Z

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowVideoNonSeamlessAdaptiveness:Z

    .line 235
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportWidth:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->viewportWidth:I

    .line 236
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportHeight:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->viewportHeight:I

    .line 237
    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportOrientationMayChange:Z

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->viewportOrientationMayChange:Z

    .line 239
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxAudioChannelCount:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxAudioChannelCount:I

    .line 240
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxAudioBitrate:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxAudioBitrate:I

    .line 241
    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedAudioConstraintsIfNecessary:Z

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->exceedAudioConstraintsIfNecessary:Z

    .line 242
    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedMimeTypeAdaptiveness:Z

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowAudioMixedMimeTypeAdaptiveness:Z

    .line 243
    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedSampleRateAdaptiveness:Z

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowAudioMixedSampleRateAdaptiveness:Z

    .line 244
    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedChannelCountAdaptiveness:Z

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowAudioMixedChannelCountAdaptiveness:Z

    .line 247
    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceLowestBitrate:Z

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->forceLowestBitrate:Z

    .line 248
    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceHighestSupportedBitrate:Z

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->forceHighestSupportedBitrate:Z

    .line 249
    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedRendererCapabilitiesIfNecessary:Z

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->exceedRendererCapabilitiesIfNecessary:Z

    .line 250
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->tunnelingAudioSessionId:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->tunnelingAudioSessionId:I

    .line 252
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->cloneSelectionOverrides(Landroid/util/SparseArray;)Landroid/util/SparseArray;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->selectionOverrides:Landroid/util/SparseArray;

    .line 253
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Landroid/util/SparseBooleanArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseBooleanArray;->clone()Landroid/util/SparseBooleanArray;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->rendererDisabledFlags:Landroid/util/SparseBooleanArray;

    .line 254
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$1;)V
    .locals 0
    .param p1, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .param p2, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$1;

    .line 164
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V

    return-void
.end method

.method private static cloneSelectionOverrides(Landroid/util/SparseArray;)Landroid/util/SparseArray;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Ljava/util/Map<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;",
            ">;>;)",
            "Landroid/util/SparseArray<",
            "Ljava/util/Map<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;",
            ">;>;"
        }
    .end annotation

    .line 788
    .local p0, "selectionOverrides":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/util/Map<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;>;"
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 790
    .local v0, "clone":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/util/Map<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 791
    invoke-virtual {p0, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    new-instance v3, Ljava/util/HashMap;

    invoke-virtual {p0, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-direct {v3, v4}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 790
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 793
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method private setInitialValuesWithoutContext()V
    .locals 3

    .line 761
    const v0, 0x7fffffff

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxVideoWidth:I

    .line 762
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxVideoHeight:I

    .line 763
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxVideoFrameRate:I

    .line 764
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxVideoBitrate:I

    .line 765
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->exceedVideoConstraintsIfNecessary:Z

    .line 766
    const/4 v2, 0x0

    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowVideoMixedMimeTypeAdaptiveness:Z

    .line 767
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowVideoNonSeamlessAdaptiveness:Z

    .line 768
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->viewportWidth:I

    .line 769
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->viewportHeight:I

    .line 770
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->viewportOrientationMayChange:Z

    .line 772
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxAudioChannelCount:I

    .line 773
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxAudioBitrate:I

    .line 774
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->exceedAudioConstraintsIfNecessary:Z

    .line 775
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowAudioMixedMimeTypeAdaptiveness:Z

    .line 776
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowAudioMixedSampleRateAdaptiveness:Z

    .line 777
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowAudioMixedChannelCountAdaptiveness:Z

    .line 779
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->forceLowestBitrate:Z

    .line 780
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->forceHighestSupportedBitrate:Z

    .line 781
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->exceedRendererCapabilitiesIfNecessary:Z

    .line 782
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->tunnelingAudioSessionId:I

    .line 783
    return-void
.end method


# virtual methods
.method public build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .locals 30

    .line 725
    move-object/from16 v0, p0

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxVideoWidth:I

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxVideoHeight:I

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxVideoFrameRate:I

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxVideoBitrate:I

    iget-boolean v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->exceedVideoConstraintsIfNecessary:Z

    iget-boolean v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowVideoMixedMimeTypeAdaptiveness:Z

    iget-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowVideoNonSeamlessAdaptiveness:Z

    iget v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->viewportWidth:I

    iget v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->viewportHeight:I

    iget-boolean v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->viewportOrientationMayChange:Z

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->preferredAudioLanguage:Ljava/lang/String;

    iget v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxAudioChannelCount:I

    iget v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxAudioBitrate:I

    iget-boolean v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->exceedAudioConstraintsIfNecessary:Z

    move-object/from16 v16, v1

    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowAudioMixedMimeTypeAdaptiveness:Z

    move/from16 v17, v1

    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowAudioMixedSampleRateAdaptiveness:Z

    move/from16 v18, v1

    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowAudioMixedChannelCountAdaptiveness:Z

    move/from16 v19, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->preferredTextLanguage:Ljava/lang/String;

    move-object/from16 v20, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->preferredTextRoleFlags:I

    move/from16 v21, v1

    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->selectUndeterminedTextLanguage:Z

    move/from16 v22, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->disabledTextTrackSelectionFlags:I

    move/from16 v23, v1

    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->forceLowestBitrate:Z

    move/from16 v24, v1

    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->forceHighestSupportedBitrate:Z

    move/from16 v25, v1

    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->exceedRendererCapabilitiesIfNecessary:Z

    move/from16 v26, v1

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->tunnelingAudioSessionId:I

    move/from16 v27, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->selectionOverrides:Landroid/util/SparseArray;

    move-object/from16 v28, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->rendererDisabledFlags:Landroid/util/SparseBooleanArray;

    move-object/from16 v29, v28

    move-object/from16 v28, v1

    move-object/from16 v1, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move/from16 v18, v19

    move-object/from16 v19, v20

    move/from16 v20, v21

    move/from16 v21, v22

    move/from16 v22, v23

    move/from16 v23, v24

    move/from16 v24, v25

    move/from16 v25, v26

    move/from16 v26, v27

    move-object/from16 v27, v29

    invoke-direct/range {v1 .. v28}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;-><init>(IIIIZZZIIZLjava/lang/String;IIZZZZLjava/lang/String;IZIZZZILandroid/util/SparseArray;Landroid/util/SparseBooleanArray;)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public bridge synthetic build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;
    .locals 1

    .line 164
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v0

    return-object v0
.end method

.method public final clearSelectionOverride(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 2
    .param p1, "rendererIndex"    # I
    .param p2, "groups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 677
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->selectionOverrides:Landroid/util/SparseArray;

    .line 678
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 679
    .local v0, "overrides":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;"
    if-eqz v0, :cond_2

    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 683
    :cond_0
    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 684
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 685
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->selectionOverrides:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 687
    :cond_1
    return-object p0

    .line 681
    :cond_2
    :goto_0
    return-object p0
.end method

.method public final clearSelectionOverrides()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 1

    .line 713
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->selectionOverrides:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 715
    return-object p0

    .line 717
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->selectionOverrides:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 718
    return-object p0
.end method

.method public final clearSelectionOverrides(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 2
    .param p1, "rendererIndex"    # I

    .line 697
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->selectionOverrides:Landroid/util/SparseArray;

    .line 698
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 699
    .local v0, "overrides":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;"
    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 703
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->selectionOverrides:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 704
    return-object p0

    .line 701
    :cond_1
    :goto_0
    return-object p0
.end method

.method public clearVideoSizeConstraints()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 1

    .line 273
    const v0, 0x7fffffff

    invoke-virtual {p0, v0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setMaxVideoSize(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    return-object v0
.end method

.method public clearViewportSizeConstraints()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 2

    .line 379
    const v0, 0x7fffffff

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setViewportSize(IIZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    return-object v0
.end method

.method public setAllowAudioMixedChannelCountAdaptiveness(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "allowAudioMixedChannelCountAdaptiveness"    # Z

    .line 485
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowAudioMixedChannelCountAdaptiveness:Z

    .line 486
    return-object p0
.end method

.method public setAllowAudioMixedMimeTypeAdaptiveness(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "allowAudioMixedMimeTypeAdaptiveness"    # Z

    .line 455
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowAudioMixedMimeTypeAdaptiveness:Z

    .line 456
    return-object p0
.end method

.method public setAllowAudioMixedSampleRateAdaptiveness(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "allowAudioMixedSampleRateAdaptiveness"    # Z

    .line 470
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowAudioMixedSampleRateAdaptiveness:Z

    .line 471
    return-object p0
.end method

.method public setAllowMixedMimeAdaptiveness(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "allowMixedMimeAdaptiveness"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 558
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setAllowAudioMixedMimeTypeAdaptiveness(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    .line 559
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setAllowVideoMixedMimeTypeAdaptiveness(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    .line 560
    return-object p0
.end method

.method public setAllowNonSeamlessAdaptiveness(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 1
    .param p1, "allowNonSeamlessAdaptiveness"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 566
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setAllowVideoNonSeamlessAdaptiveness(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    return-object v0
.end method

.method public setAllowVideoMixedMimeTypeAdaptiveness(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "allowVideoMixedMimeTypeAdaptiveness"    # Z

    .line 338
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowVideoMixedMimeTypeAdaptiveness:Z

    .line 339
    return-object p0
.end method

.method public setAllowVideoNonSeamlessAdaptiveness(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "allowVideoNonSeamlessAdaptiveness"    # Z

    .line 352
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->allowVideoNonSeamlessAdaptiveness:Z

    .line 353
    return-object p0
.end method

.method public setDisabledTextTrackSelectionFlags(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "disabledTextTrackSelectionFlags"    # I

    .line 520
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->setDisabledTextTrackSelectionFlags(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;

    .line 521
    return-object p0
.end method

.method public bridge synthetic setDisabledTextTrackSelectionFlags(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;
    .locals 0

    .line 164
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setDisabledTextTrackSelectionFlags(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object p1

    return-object p1
.end method

.method public setExceedAudioConstraintsIfNecessary(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "exceedAudioConstraintsIfNecessary"    # Z

    .line 440
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->exceedAudioConstraintsIfNecessary:Z

    .line 441
    return-object p0
.end method

.method public setExceedRendererCapabilitiesIfNecessary(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "exceedRendererCapabilitiesIfNecessary"    # Z

    .line 583
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->exceedRendererCapabilitiesIfNecessary:Z

    .line 584
    return-object p0
.end method

.method public setExceedVideoConstraintsIfNecessary(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "exceedVideoConstraintsIfNecessary"    # Z

    .line 321
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->exceedVideoConstraintsIfNecessary:Z

    .line 322
    return-object p0
.end method

.method public setForceHighestSupportedBitrate(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "forceHighestSupportedBitrate"    # Z

    .line 548
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->forceHighestSupportedBitrate:Z

    .line 549
    return-object p0
.end method

.method public setForceLowestBitrate(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "forceLowestBitrate"    # Z

    .line 535
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->forceLowestBitrate:Z

    .line 536
    return-object p0
.end method

.method public setMaxAudioBitrate(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "maxAudioBitrate"    # I

    .line 426
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxAudioBitrate:I

    .line 427
    return-object p0
.end method

.method public setMaxAudioChannelCount(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "maxAudioChannelCount"    # I

    .line 415
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxAudioChannelCount:I

    .line 416
    return-object p0
.end method

.method public setMaxVideoBitrate(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "maxVideoBitrate"    # I

    .line 307
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxVideoBitrate:I

    .line 308
    return-object p0
.end method

.method public setMaxVideoFrameRate(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "maxVideoFrameRate"    # I

    .line 296
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxVideoFrameRate:I

    .line 297
    return-object p0
.end method

.method public setMaxVideoSize(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "maxVideoWidth"    # I
    .param p2, "maxVideoHeight"    # I

    .line 284
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxVideoWidth:I

    .line 285
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->maxVideoHeight:I

    .line 286
    return-object p0
.end method

.method public setMaxVideoSizeSd()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 2

    .line 264
    const/16 v0, 0x4ff

    const/16 v1, 0x2cf

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setMaxVideoSize(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    return-object v0
.end method

.method public setPreferredAudioLanguage(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "preferredAudioLanguage"    # Ljava/lang/String;

    .line 404
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->setPreferredAudioLanguage(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;

    .line 405
    return-object p0
.end method

.method public bridge synthetic setPreferredAudioLanguage(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;
    .locals 0

    .line 164
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setPreferredAudioLanguage(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object p1

    return-object p1
.end method

.method public setPreferredTextLanguage(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "preferredTextLanguage"    # Ljava/lang/String;

    .line 500
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->setPreferredTextLanguage(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;

    .line 501
    return-object p0
.end method

.method public bridge synthetic setPreferredTextLanguage(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;
    .locals 0

    .line 164
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setPreferredTextLanguage(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object p1

    return-object p1
.end method

.method public setPreferredTextLanguageAndRoleFlagsToCaptioningManagerSettings(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 494
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->setPreferredTextLanguageAndRoleFlagsToCaptioningManagerSettings(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;

    .line 495
    return-object p0
.end method

.method public bridge synthetic setPreferredTextLanguageAndRoleFlagsToCaptioningManagerSettings(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;
    .locals 0

    .line 164
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setPreferredTextLanguageAndRoleFlagsToCaptioningManagerSettings(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object p1

    return-object p1
.end method

.method public setPreferredTextRoleFlags(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "preferredTextRoleFlags"    # I

    .line 506
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->setPreferredTextRoleFlags(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;

    .line 507
    return-object p0
.end method

.method public bridge synthetic setPreferredTextRoleFlags(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;
    .locals 0

    .line 164
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setPreferredTextRoleFlags(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object p1

    return-object p1
.end method

.method public final setRendererDisabled(IZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 2
    .param p1, "rendererIndex"    # I
    .param p2, "disabled"    # Z

    .line 616
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->rendererDisabledFlags:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v0

    if-ne v0, p2, :cond_0

    .line 618
    return-object p0

    .line 621
    :cond_0
    nop

    .line 624
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->rendererDisabledFlags:Landroid/util/SparseBooleanArray;

    .line 621
    if-eqz p2, :cond_1

    .line 622
    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseBooleanArray;->put(IZ)V

    goto :goto_0

    .line 624
    :cond_1
    invoke-virtual {v0, p1}, Landroid/util/SparseBooleanArray;->delete(I)V

    .line 626
    :goto_0
    return-object p0
.end method

.method public setSelectUndeterminedTextLanguage(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "selectUndeterminedTextLanguage"    # Z

    .line 513
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->setSelectUndeterminedTextLanguage(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;

    .line 514
    return-object p0
.end method

.method public bridge synthetic setSelectUndeterminedTextLanguage(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;
    .locals 0

    .line 164
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setSelectUndeterminedTextLanguage(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object p1

    return-object p1
.end method

.method public final setSelectionOverride(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 2
    .param p1, "rendererIndex"    # I
    .param p2, "groups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .param p3, "override"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    .line 654
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->selectionOverrides:Landroid/util/SparseArray;

    .line 655
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 656
    .local v0, "overrides":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;"
    if-nez v0, :cond_0

    .line 657
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    move-object v0, v1

    .line 658
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->selectionOverrides:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 660
    :cond_0
    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 662
    return-object p0

    .line 664
    :cond_1
    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 665
    return-object p0
.end method

.method public setTunnelingAudioSessionId(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "tunnelingAudioSessionId"    # I

    .line 601
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->tunnelingAudioSessionId:I

    .line 602
    return-object p0
.end method

.method public setViewportSize(IIZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 0
    .param p1, "viewportWidth"    # I
    .param p2, "viewportHeight"    # I
    .param p3, "viewportOrientationMayChange"    # Z

    .line 394
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->viewportWidth:I

    .line 395
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->viewportHeight:I

    .line 396
    iput-boolean p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->viewportOrientationMayChange:Z

    .line 397
    return-object p0
.end method

.method public setViewportSizeToPhysicalDisplaySize(Landroid/content/Context;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "viewportOrientationMayChange"    # Z

    .line 368
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getCurrentDisplayModeSize(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object v0

    .line 369
    .local v0, "viewportSize":Landroid/graphics/Point;
    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v2, v0, Landroid/graphics/Point;->y:I

    invoke-virtual {p0, v1, v2, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->setViewportSize(IIZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v1

    return-object v1
.end method
