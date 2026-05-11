.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;
.source "DefaultTrackSelector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Parameters"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;",
            ">;"
        }
    .end annotation
.end field

.field public static final DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DEFAULT_WITHOUT_CONTEXT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

.field public static final DEFAULT_WITHOUT_VIEWPORT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field public final allowAudioMixedChannelCountAdaptiveness:Z

.field public final allowAudioMixedMimeTypeAdaptiveness:Z

.field public final allowAudioMixedSampleRateAdaptiveness:Z

.field public final allowMixedMimeAdaptiveness:Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public final allowNonSeamlessAdaptiveness:Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public final allowVideoMixedMimeTypeAdaptiveness:Z

.field public final allowVideoNonSeamlessAdaptiveness:Z

.field public final exceedAudioConstraintsIfNecessary:Z

.field public final exceedRendererCapabilitiesIfNecessary:Z

.field public final exceedVideoConstraintsIfNecessary:Z

.field public final forceHighestSupportedBitrate:Z

.field public final forceLowestBitrate:Z

.field public final maxAudioBitrate:I

.field public final maxAudioChannelCount:I

.field public final maxVideoBitrate:I

.field public final maxVideoFrameRate:I

.field public final maxVideoHeight:I

.field public final maxVideoWidth:I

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

.field public final tunnelingAudioSessionId:I

.field public final viewportHeight:I

.field public final viewportOrientationMayChange:Z

.field public final viewportWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 820
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;-><init>()V

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->DEFAULT_WITHOUT_CONTEXT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 826
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->DEFAULT_WITHOUT_CONTEXT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->DEFAULT_WITHOUT_VIEWPORT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 833
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->DEFAULT_WITHOUT_CONTEXT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 1232
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters$1;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters$1;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>(IIIIZZZIIZLjava/lang/String;IIZZZZLjava/lang/String;IZIZZZILandroid/util/SparseArray;Landroid/util/SparseBooleanArray;)V
    .locals 16
    .param p1, "maxVideoWidth"    # I
    .param p2, "maxVideoHeight"    # I
    .param p3, "maxVideoFrameRate"    # I
    .param p4, "maxVideoBitrate"    # I
    .param p5, "exceedVideoConstraintsIfNecessary"    # Z
    .param p6, "allowVideoMixedMimeTypeAdaptiveness"    # Z
    .param p7, "allowVideoNonSeamlessAdaptiveness"    # Z
    .param p8, "viewportWidth"    # I
    .param p9, "viewportHeight"    # I
    .param p10, "viewportOrientationMayChange"    # Z
    .param p11, "preferredAudioLanguage"    # Ljava/lang/String;
    .param p12, "maxAudioChannelCount"    # I
    .param p13, "maxAudioBitrate"    # I
    .param p14, "exceedAudioConstraintsIfNecessary"    # Z
    .param p15, "allowAudioMixedMimeTypeAdaptiveness"    # Z
    .param p16, "allowAudioMixedSampleRateAdaptiveness"    # Z
    .param p17, "allowAudioMixedChannelCountAdaptiveness"    # Z
    .param p18, "preferredTextLanguage"    # Ljava/lang/String;
    .param p19, "preferredTextRoleFlags"    # I
    .param p20, "selectUndeterminedTextLanguage"    # Z
    .param p21, "disabledTextTrackSelectionFlags"    # I
    .param p22, "forceLowestBitrate"    # Z
    .param p23, "forceHighestSupportedBitrate"    # Z
    .param p24, "exceedRendererCapabilitiesIfNecessary"    # Z
    .param p25, "tunnelingAudioSessionId"    # I
    .param p27, "rendererDisabledFlags"    # Landroid/util/SparseBooleanArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIZZZIIZ",
            "Ljava/lang/String;",
            "IIZZZZ",
            "Ljava/lang/String;",
            "IZIZZZI",
            "Landroid/util/SparseArray<",
            "Ljava/util/Map<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;",
            ">;>;",
            "Landroid/util/SparseBooleanArray;",
            ")V"
        }
    .end annotation

    .line 1011
    .local p26, "selectionOverrides":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/util/Map<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;>;"
    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v0, p0

    move-object/from16 v1, p11

    move-object/from16 v2, p18

    move/from16 v3, p19

    move/from16 v4, p20

    move/from16 v5, p21

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;-><init>(Ljava/lang/String;Ljava/lang/String;IZI)V

    .line 1018
    move/from16 v1, p1

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoWidth:I

    .line 1019
    move/from16 v2, p2

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoHeight:I

    .line 1020
    move/from16 v3, p3

    iput v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoFrameRate:I

    .line 1021
    move/from16 v4, p4

    iput v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoBitrate:I

    .line 1022
    move/from16 v5, p5

    iput-boolean v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedVideoConstraintsIfNecessary:Z

    .line 1023
    iput-boolean v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowVideoMixedMimeTypeAdaptiveness:Z

    .line 1024
    iput-boolean v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowVideoNonSeamlessAdaptiveness:Z

    .line 1025
    move/from16 v8, p8

    iput v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportWidth:I

    .line 1026
    move/from16 v9, p9

    iput v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportHeight:I

    .line 1027
    move/from16 v10, p10

    iput-boolean v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportOrientationMayChange:Z

    .line 1029
    move/from16 v11, p12

    iput v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxAudioChannelCount:I

    .line 1030
    move/from16 v12, p13

    iput v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxAudioBitrate:I

    .line 1031
    move/from16 v13, p14

    iput-boolean v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedAudioConstraintsIfNecessary:Z

    .line 1032
    move/from16 v14, p15

    iput-boolean v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedMimeTypeAdaptiveness:Z

    .line 1033
    move/from16 v15, p16

    iput-boolean v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedSampleRateAdaptiveness:Z

    .line 1034
    move/from16 v1, p17

    iput-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedChannelCountAdaptiveness:Z

    .line 1036
    move/from16 v1, p22

    iput-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceLowestBitrate:Z

    .line 1037
    move/from16 v1, p23

    iput-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceHighestSupportedBitrate:Z

    .line 1038
    move/from16 v1, p24

    iput-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedRendererCapabilitiesIfNecessary:Z

    .line 1039
    move/from16 v1, p25

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->tunnelingAudioSessionId:I

    .line 1041
    iput-boolean v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowMixedMimeAdaptiveness:Z

    .line 1042
    iput-boolean v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowNonSeamlessAdaptiveness:Z

    .line 1044
    move-object/from16 v1, p26

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->selectionOverrides:Landroid/util/SparseArray;

    .line 1045
    move-object/from16 v1, p27

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->rendererDisabledFlags:Landroid/util/SparseBooleanArray;

    .line 1046
    return-void
.end method

.method constructor <init>(Landroid/os/Parcel;)V
    .locals 1
    .param p1, "in"    # Landroid/os/Parcel;

    .line 1050
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;-><init>(Landroid/os/Parcel;)V

    .line 1052
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoWidth:I

    .line 1053
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoHeight:I

    .line 1054
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoFrameRate:I

    .line 1055
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoBitrate:I

    .line 1056
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedVideoConstraintsIfNecessary:Z

    .line 1057
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowVideoMixedMimeTypeAdaptiveness:Z

    .line 1058
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowVideoNonSeamlessAdaptiveness:Z

    .line 1059
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportWidth:I

    .line 1060
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportHeight:I

    .line 1061
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportOrientationMayChange:Z

    .line 1063
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxAudioChannelCount:I

    .line 1064
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxAudioBitrate:I

    .line 1065
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedAudioConstraintsIfNecessary:Z

    .line 1066
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedMimeTypeAdaptiveness:Z

    .line 1067
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedSampleRateAdaptiveness:Z

    .line 1068
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedChannelCountAdaptiveness:Z

    .line 1070
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceLowestBitrate:Z

    .line 1071
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceHighestSupportedBitrate:Z

    .line 1072
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedRendererCapabilitiesIfNecessary:Z

    .line 1073
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->tunnelingAudioSessionId:I

    .line 1075
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->readSelectionOverrides(Landroid/os/Parcel;)Landroid/util/SparseArray;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->selectionOverrides:Landroid/util/SparseArray;

    .line 1076
    invoke-virtual {p1}, Landroid/os/Parcel;->readSparseBooleanArray()Landroid/util/SparseBooleanArray;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseBooleanArray;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->rendererDisabledFlags:Landroid/util/SparseBooleanArray;

    .line 1078
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowVideoMixedMimeTypeAdaptiveness:Z

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowMixedMimeAdaptiveness:Z

    .line 1079
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowVideoNonSeamlessAdaptiveness:Z

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowNonSeamlessAdaptiveness:Z

    .line 1080
    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Landroid/util/SparseArray;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 801
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->selectionOverrides:Landroid/util/SparseArray;

    return-object v0
.end method

.method static synthetic access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Landroid/util/SparseBooleanArray;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 801
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->rendererDisabledFlags:Landroid/util/SparseBooleanArray;

    return-object v0
.end method

.method private static areRendererDisabledFlagsEqual(Landroid/util/SparseBooleanArray;Landroid/util/SparseBooleanArray;)Z
    .locals 4
    .param p0, "first"    # Landroid/util/SparseBooleanArray;
    .param p1, "second"    # Landroid/util/SparseBooleanArray;

    .line 1292
    invoke-virtual {p0}, Landroid/util/SparseBooleanArray;->size()I

    move-result v0

    .line 1293
    .local v0, "firstSize":I
    invoke-virtual {p1}, Landroid/util/SparseBooleanArray;->size()I

    move-result v1

    const/4 v2, 0x0

    if-eq v1, v0, :cond_0

    .line 1294
    return v2

    .line 1297
    :cond_0
    const/4 v1, 0x0

    .local v1, "indexInFirst":I
    :goto_0
    if-ge v1, v0, :cond_2

    .line 1298
    invoke-virtual {p0, v1}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v3

    if-gez v3, :cond_1

    .line 1299
    return v2

    .line 1297
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1302
    .end local v1    # "indexInFirst":I
    :cond_2
    const/4 v1, 0x1

    return v1
.end method

.method private static areSelectionOverridesEqual(Landroid/util/SparseArray;Landroid/util/SparseArray;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Ljava/util/Map<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;",
            ">;>;",
            "Landroid/util/SparseArray<",
            "Ljava/util/Map<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;",
            ">;>;)Z"
        }
    .end annotation

    .line 1308
    .local p0, "first":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/util/Map<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;>;"
    .local p1, "second":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/util/Map<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;>;"
    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result v0

    .line 1309
    .local v0, "firstSize":I
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v1

    const/4 v2, 0x0

    if-eq v1, v0, :cond_0

    .line 1310
    return v2

    .line 1312
    :cond_0
    const/4 v1, 0x0

    .local v1, "indexInFirst":I
    :goto_0
    if-ge v1, v0, :cond_3

    .line 1313
    invoke-virtual {p0, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v3

    .line 1314
    .local v3, "indexInSecond":I
    if-ltz v3, :cond_2

    .line 1316
    invoke-virtual {p0, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-virtual {p1, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    .line 1315
    invoke-static {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->areSelectionOverridesEqual(Ljava/util/Map;Ljava/util/Map;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 1312
    .end local v3    # "indexInSecond":I
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1317
    .restart local v3    # "indexInSecond":I
    :cond_2
    :goto_1
    return v2

    .line 1320
    .end local v1    # "indexInFirst":I
    .end local v3    # "indexInSecond":I
    :cond_3
    const/4 v1, 0x1

    return v1
.end method

.method private static areSelectionOverridesEqual(Ljava/util/Map;Ljava/util/Map;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;",
            ">;",
            "Ljava/util/Map<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;",
            ">;)Z"
        }
    .end annotation

    .line 1326
    .local p0, "first":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;"
    .local p1, "second":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;"
    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result v0

    .line 1327
    .local v0, "firstSize":I
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    const/4 v2, 0x0

    if-eq v1, v0, :cond_0

    .line 1328
    return v2

    .line 1331
    :cond_0
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 1332
    .local v3, "firstEntry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 1333
    .local v4, "key":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    invoke-interface {p1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    .line 1336
    .end local v3    # "firstEntry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;"
    .end local v4    # "key":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    :cond_1
    goto :goto_0

    .line 1334
    .restart local v3    # "firstEntry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;"
    .restart local v4    # "key":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    :cond_2
    :goto_1
    return v2

    .line 1337
    .end local v3    # "firstEntry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;"
    .end local v4    # "key":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    :cond_3
    const/4 v1, 0x1

    return v1
.end method

.method public static getDefaults(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .line 837
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    invoke-direct {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;->build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v0

    return-object v0
.end method

.method private static readSelectionOverrides(Landroid/os/Parcel;)Landroid/util/SparseArray;
    .locals 9
    .param p0, "in"    # Landroid/os/Parcel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Parcel;",
            ")",
            "Landroid/util/SparseArray<",
            "Ljava/util/Map<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;",
            ">;>;"
        }
    .end annotation

    .line 1250
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1251
    .local v0, "renderersWithOverridesCount":I
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1, v0}, Landroid/util/SparseArray;-><init>(I)V

    .line 1253
    .local v1, "selectionOverrides":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/util/Map<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_1

    .line 1254
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 1255
    .local v3, "rendererIndex":I
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 1256
    .local v4, "overrideCount":I
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5, v4}, Ljava/util/HashMap;-><init>(I)V

    .line 1258
    .local v5, "overrides":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;"
    const/4 v6, 0x0

    .local v6, "j":I
    :goto_1
    if-ge v6, v4, :cond_0

    .line 1259
    const-class v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 1260
    invoke-virtual {v7}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v7

    invoke-virtual {p0, v7}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v7

    check-cast v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 1262
    .local v7, "trackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    const-class v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    invoke-virtual {v8}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v8

    invoke-virtual {p0, v8}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v8

    check-cast v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    .line 1263
    .local v8, "override":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;
    invoke-interface {v5, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1258
    .end local v7    # "trackGroups":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .end local v8    # "override":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 1265
    .end local v6    # "j":I
    :cond_0
    invoke-virtual {v1, v3, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1253
    .end local v3    # "rendererIndex":I
    .end local v4    # "overrideCount":I
    .end local v5    # "overrides":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;"
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1267
    .end local v2    # "i":I
    :cond_1
    return-object v1
.end method

.method private static writeSelectionOverridesToParcel(Landroid/os/Parcel;Landroid/util/SparseArray;)V
    .locals 9
    .param p0, "dest"    # Landroid/os/Parcel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Parcel;",
            "Landroid/util/SparseArray<",
            "Ljava/util/Map<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;",
            ">;>;)V"
        }
    .end annotation

    .line 1273
    .local p1, "selectionOverrides":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/util/Map<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;>;"
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v0

    .line 1274
    .local v0, "renderersWithOverridesCount":I
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1275
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_1

    .line 1276
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 1277
    .local v2, "rendererIndex":I
    nop

    .line 1278
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    .line 1279
    .local v3, "overrides":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;"
    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v4

    .line 1280
    .local v4, "overrideCount":I
    invoke-virtual {p0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1281
    invoke-virtual {p0, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1283
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 1284
    .local v6, "override":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;"
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/os/Parcelable;

    const/4 v8, 0x0

    invoke-virtual {p0, v7, v8}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 1285
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/os/Parcelable;

    invoke-virtual {p0, v7, v8}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 1286
    .end local v6    # "override":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;"
    goto :goto_1

    .line 1275
    .end local v2    # "rendererIndex":I
    .end local v3    # "overrides":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;"
    .end local v4    # "overrideCount":I
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1288
    .end local v1    # "i":I
    :cond_1
    return-void
.end method


# virtual methods
.method public buildUpon()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;
    .locals 2

    .line 1122
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$1;)V

    return-object v0
.end method

.method public bridge synthetic buildUpon()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;
    .locals 1

    .line 801
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->buildUpon()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$ParametersBuilder;

    move-result-object v0

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    .line 1198
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "obj"    # Ljava/lang/Object;

    .line 1127
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 1128
    return v0

    .line 1130
    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto/16 :goto_1

    .line 1133
    :cond_1
    move-object v2, p1

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 1134
    .local v2, "other":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoWidth:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoWidth:I

    if-ne v3, v4, :cond_2

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoHeight:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoHeight:I

    if-ne v3, v4, :cond_2

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoFrameRate:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoFrameRate:I

    if-ne v3, v4, :cond_2

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoBitrate:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoBitrate:I

    if-ne v3, v4, :cond_2

    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedVideoConstraintsIfNecessary:Z

    iget-boolean v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedVideoConstraintsIfNecessary:Z

    if-ne v3, v4, :cond_2

    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowVideoMixedMimeTypeAdaptiveness:Z

    iget-boolean v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowVideoMixedMimeTypeAdaptiveness:Z

    if-ne v3, v4, :cond_2

    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowVideoNonSeamlessAdaptiveness:Z

    iget-boolean v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowVideoNonSeamlessAdaptiveness:Z

    if-ne v3, v4, :cond_2

    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportOrientationMayChange:Z

    iget-boolean v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportOrientationMayChange:Z

    if-ne v3, v4, :cond_2

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportWidth:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportWidth:I

    if-ne v3, v4, :cond_2

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportHeight:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportHeight:I

    if-ne v3, v4, :cond_2

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxAudioChannelCount:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxAudioChannelCount:I

    if-ne v3, v4, :cond_2

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxAudioBitrate:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxAudioBitrate:I

    if-ne v3, v4, :cond_2

    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedAudioConstraintsIfNecessary:Z

    iget-boolean v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedAudioConstraintsIfNecessary:Z

    if-ne v3, v4, :cond_2

    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedMimeTypeAdaptiveness:Z

    iget-boolean v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedMimeTypeAdaptiveness:Z

    if-ne v3, v4, :cond_2

    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedSampleRateAdaptiveness:Z

    iget-boolean v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedSampleRateAdaptiveness:Z

    if-ne v3, v4, :cond_2

    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedChannelCountAdaptiveness:Z

    iget-boolean v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedChannelCountAdaptiveness:Z

    if-ne v3, v4, :cond_2

    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceLowestBitrate:Z

    iget-boolean v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceLowestBitrate:Z

    if-ne v3, v4, :cond_2

    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceHighestSupportedBitrate:Z

    iget-boolean v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceHighestSupportedBitrate:Z

    if-ne v3, v4, :cond_2

    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedRendererCapabilitiesIfNecessary:Z

    iget-boolean v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedRendererCapabilitiesIfNecessary:Z

    if-ne v3, v4, :cond_2

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->tunnelingAudioSessionId:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->tunnelingAudioSessionId:I

    if-ne v3, v4, :cond_2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->rendererDisabledFlags:Landroid/util/SparseBooleanArray;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->rendererDisabledFlags:Landroid/util/SparseBooleanArray;

    .line 1160
    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->areRendererDisabledFlagsEqual(Landroid/util/SparseBooleanArray;Landroid/util/SparseBooleanArray;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->selectionOverrides:Landroid/util/SparseArray;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->selectionOverrides:Landroid/util/SparseArray;

    .line 1161
    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->areSelectionOverridesEqual(Landroid/util/SparseArray;Landroid/util/SparseArray;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    .line 1134
    :goto_0
    return v0

    .line 1131
    .end local v2    # "other":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    :cond_3
    :goto_1
    return v1
.end method

.method public final getRendererDisabled(I)Z
    .locals 1
    .param p1, "rendererIndex"    # I

    .line 1089
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->rendererDisabledFlags:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v0

    return v0
.end method

.method public final getSelectionOverride(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;
    .locals 2
    .param p1, "rendererIndex"    # I
    .param p2, "groups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 1114
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->selectionOverrides:Landroid/util/SparseArray;

    .line 1115
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 1116
    .local v0, "overrides":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;"
    if-eqz v0, :cond_0

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public final hasSelectionOverride(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;)Z
    .locals 2
    .param p1, "rendererIndex"    # I
    .param p2, "groups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 1100
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->selectionOverrides:Landroid/util/SparseArray;

    .line 1101
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 1102
    .local v0, "overrides":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;>;"
    if-eqz v0, :cond_0

    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public hashCode()I
    .locals 3

    .line 1166
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;->hashCode()I

    move-result v0

    .line 1168
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoWidth:I

    add-int/2addr v1, v2

    .line 1169
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoHeight:I

    add-int/2addr v0, v2

    .line 1170
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoFrameRate:I

    add-int/2addr v1, v2

    .line 1171
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoBitrate:I

    add-int/2addr v0, v2

    .line 1172
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedVideoConstraintsIfNecessary:Z

    add-int/2addr v1, v2

    .line 1173
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowVideoMixedMimeTypeAdaptiveness:Z

    add-int/2addr v0, v2

    .line 1174
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowVideoNonSeamlessAdaptiveness:Z

    add-int/2addr v1, v2

    .line 1175
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportOrientationMayChange:Z

    add-int/2addr v0, v2

    .line 1176
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportWidth:I

    add-int/2addr v1, v2

    .line 1177
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportHeight:I

    add-int/2addr v0, v2

    .line 1179
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxAudioChannelCount:I

    add-int/2addr v1, v2

    .line 1180
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxAudioBitrate:I

    add-int/2addr v0, v2

    .line 1181
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedAudioConstraintsIfNecessary:Z

    add-int/2addr v1, v2

    .line 1182
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedMimeTypeAdaptiveness:Z

    add-int/2addr v0, v2

    .line 1183
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedSampleRateAdaptiveness:Z

    add-int/2addr v1, v2

    .line 1184
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedChannelCountAdaptiveness:Z

    add-int/2addr v0, v2

    .line 1186
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceLowestBitrate:Z

    add-int/2addr v1, v2

    .line 1187
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceHighestSupportedBitrate:Z

    add-int/2addr v0, v2

    .line 1188
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedRendererCapabilitiesIfNecessary:Z

    add-int/2addr v1, v2

    .line 1189
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->tunnelingAudioSessionId:I

    add-int/2addr v0, v2

    .line 1191
    .end local v1    # "result":I
    .restart local v0    # "result":I
    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 1203
    invoke-super {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;->writeToParcel(Landroid/os/Parcel;I)V

    .line 1205
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoWidth:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1206
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoHeight:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1207
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoFrameRate:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1208
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxVideoBitrate:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1209
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedVideoConstraintsIfNecessary:Z

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 1210
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowVideoMixedMimeTypeAdaptiveness:Z

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 1211
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowVideoNonSeamlessAdaptiveness:Z

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 1212
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportWidth:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1213
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportHeight:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1214
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->viewportOrientationMayChange:Z

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 1216
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxAudioChannelCount:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1217
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxAudioBitrate:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1218
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedAudioConstraintsIfNecessary:Z

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 1219
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedMimeTypeAdaptiveness:Z

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 1220
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedSampleRateAdaptiveness:Z

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 1221
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->allowAudioMixedChannelCountAdaptiveness:Z

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 1223
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceLowestBitrate:Z

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 1224
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceHighestSupportedBitrate:Z

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 1225
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->exceedRendererCapabilitiesIfNecessary:Z

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 1226
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->tunnelingAudioSessionId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1228
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->selectionOverrides:Landroid/util/SparseArray;

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->writeSelectionOverridesToParcel(Landroid/os/Parcel;Landroid/util/SparseArray;)V

    .line 1229
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->rendererDisabledFlags:Landroid/util/SparseBooleanArray;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeSparseBooleanArray(Landroid/util/SparseBooleanArray;)V

    .line 1230
    return-void
.end method
