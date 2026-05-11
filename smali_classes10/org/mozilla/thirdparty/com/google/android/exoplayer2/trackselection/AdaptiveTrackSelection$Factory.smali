.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;
.super Ljava/lang/Object;
.source "AdaptiveTrackSelection.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Factory"
.end annotation


# instance fields
.field private final bandwidthFraction:F

.field private final bandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

.field private final bufferedFractionToLiveEdgeForQualityIncrease:F

.field private final clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

.field private final maxDurationForQualityDecreaseMs:I

.field private final minDurationForQualityIncreaseMs:I

.field private final minDurationToRetainAfterDiscardMs:I

.field private final minTimeBetweenBufferReevaluationMs:J


# direct methods
.method public constructor <init>()V
    .locals 9

    .line 53
    const-wide/16 v6, 0x7d0

    sget-object v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    const/16 v1, 0x2710

    const/16 v2, 0x61a8

    const/16 v3, 0x61a8

    const v4, 0x3f333333    # 0.7f

    const/high16 v5, 0x3f400000    # 0.75f

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;-><init>(IIIFFJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V

    .line 61
    return-void
.end method

.method public constructor <init>(IIIF)V
    .locals 9
    .param p1, "minDurationForQualityIncreaseMs"    # I
    .param p2, "maxDurationForQualityDecreaseMs"    # I
    .param p3, "minDurationToRetainAfterDiscardMs"    # I
    .param p4, "bandwidthFraction"    # F

    .line 101
    const-wide/16 v6, 0x7d0

    sget-object v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    const/high16 v5, 0x3f400000    # 0.75f

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .end local p1    # "minDurationForQualityIncreaseMs":I
    .end local p2    # "maxDurationForQualityDecreaseMs":I
    .end local p3    # "minDurationToRetainAfterDiscardMs":I
    .end local p4    # "bandwidthFraction":F
    .local v1, "minDurationForQualityIncreaseMs":I
    .local v2, "maxDurationForQualityDecreaseMs":I
    .local v3, "minDurationToRetainAfterDiscardMs":I
    .local v4, "bandwidthFraction":F
    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;-><init>(IIIFFJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V

    .line 109
    return-void
.end method

.method public constructor <init>(IIIFFJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V
    .locals 10
    .param p1, "minDurationForQualityIncreaseMs"    # I
    .param p2, "maxDurationForQualityDecreaseMs"    # I
    .param p3, "minDurationToRetainAfterDiscardMs"    # I
    .param p4, "bandwidthFraction"    # F
    .param p5, "bufferedFractionToLiveEdgeForQualityIncrease"    # F
    .param p6, "minTimeBetweenBufferReevaluationMs"    # J
    .param p8, "clock"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    .line 169
    const/4 v1, 0x0

    move-object v0, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;IIIFFJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V

    .line 178
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;)V
    .locals 10
    .param p1, "bandwidthMeter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 70
    const-wide/16 v7, 0x7d0

    sget-object v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    const/16 v2, 0x2710

    const/16 v3, 0x61a8

    const/16 v4, 0x61a8

    const v5, 0x3f333333    # 0.7f

    const/high16 v6, 0x3f400000    # 0.75f

    move-object v0, p0

    move-object v1, p1

    .end local p1    # "bandwidthMeter":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .local v1, "bandwidthMeter":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    invoke-direct/range {v0 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;IIIFFJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V

    .line 79
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;IIIF)V
    .locals 10
    .param p1, "bandwidthMeter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .param p2, "minDurationForQualityIncreaseMs"    # I
    .param p3, "maxDurationForQualityDecreaseMs"    # I
    .param p4, "minDurationToRetainAfterDiscardMs"    # I
    .param p5, "bandwidthFraction"    # F
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 123
    const-wide/16 v7, 0x7d0

    sget-object v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    const/high16 v6, 0x3f400000    # 0.75f

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    .end local p1    # "bandwidthMeter":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .end local p2    # "minDurationForQualityIncreaseMs":I
    .end local p3    # "maxDurationForQualityDecreaseMs":I
    .end local p4    # "minDurationToRetainAfterDiscardMs":I
    .end local p5    # "bandwidthFraction":F
    .local v1, "bandwidthMeter":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .local v2, "minDurationForQualityIncreaseMs":I
    .local v3, "maxDurationForQualityDecreaseMs":I
    .local v4, "minDurationToRetainAfterDiscardMs":I
    .local v5, "bandwidthFraction":F
    invoke-direct/range {v0 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;IIIFFJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V

    .line 132
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;IIIFFJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)V
    .locals 0
    .param p1, "bandwidthMeter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .param p2, "minDurationForQualityIncreaseMs"    # I
    .param p3, "maxDurationForQualityDecreaseMs"    # I
    .param p4, "minDurationToRetainAfterDiscardMs"    # I
    .param p5, "bandwidthFraction"    # F
    .param p6, "bufferedFractionToLiveEdgeForQualityIncrease"    # F
    .param p7, "minTimeBetweenBufferReevaluationMs"    # J
    .param p9, "clock"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 195
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;->bandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

    .line 196
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;->minDurationForQualityIncreaseMs:I

    .line 197
    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;->maxDurationForQualityDecreaseMs:I

    .line 198
    iput p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;->minDurationToRetainAfterDiscardMs:I

    .line 199
    iput p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;->bandwidthFraction:F

    .line 200
    iput p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;->bufferedFractionToLiveEdgeForQualityIncrease:F

    .line 202
    iput-wide p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;->minTimeBetweenBufferReevaluationMs:J

    .line 203
    iput-object p9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    .line 204
    return-void
.end method


# virtual methods
.method protected createAdaptiveTrackSelection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;[II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;
    .locals 16
    .param p1, "group"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;
    .param p2, "bandwidthMeter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
    .param p3, "tracks"    # [I
    .param p4, "totalFixedTrackBandwidth"    # I

    .line 273
    move-object/from16 v0, p0

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;

    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;->bandwidthFraction:F

    move/from16 v3, p4

    int-to-long v5, v3

    move-object/from16 v7, p2

    invoke-direct {v4, v7, v2, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$DefaultBandwidthProvider;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;FJ)V

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;->minDurationForQualityIncreaseMs:I

    int-to-long v5, v2

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;->maxDurationForQualityDecreaseMs:I

    int-to-long v8, v2

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;->minDurationToRetainAfterDiscardMs:I

    int-to-long v10, v2

    move-wide v7, v8

    move-wide v9, v10

    iget v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;->bufferedFractionToLiveEdgeForQualityIncrease:F

    iget-wide v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;->minTimeBetweenBufferReevaluationMs:J

    iget-object v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    const/4 v15, 0x0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    invoke-direct/range {v1 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[ILorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$BandwidthProvider;JJJFJLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$1;)V

    return-object v1
.end method

.method public final createTrackSelections([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .locals 11
    .param p1, "definitions"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;
    .param p2, "bandwidthMeter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

    .line 209
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;->bandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

    if-eqz v0, :cond_0

    .line 210
    iget-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;->bandwidthMeter:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

    .line 212
    :cond_0
    array-length v0, p1

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 213
    .local v0, "selections":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    const/4 v1, 0x0

    .line 214
    .local v1, "totalFixedBandwidth":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, p1

    const/4 v4, 0x1

    if-ge v2, v3, :cond_2

    .line 215
    aget-object v3, p1, v2

    .line 216
    .local v3, "definition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;
    if-eqz v3, :cond_1

    iget-object v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;->tracks:[I

    array-length v5, v5

    if-ne v5, v4, :cond_1

    .line 218
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection;

    iget-object v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;->group:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    iget-object v6, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;->tracks:[I

    const/4 v7, 0x0

    aget v6, v6, v7

    iget v8, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;->reason:I

    iget-object v9, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;->data:Ljava/lang/Object;

    invoke-direct {v4, v5, v6, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/FixedTrackSelection;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;IILjava/lang/Object;)V

    aput-object v4, v0, v2

    .line 221
    iget-object v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;->group:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    iget-object v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;->tracks:[I

    aget v5, v5, v7

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v4

    iget v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    .line 222
    .local v4, "trackBitrate":I
    const/4 v5, -0x1

    if-eq v4, v5, :cond_1

    .line 223
    add-int/2addr v1, v4

    .line 214
    .end local v3    # "definition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;
    .end local v4    # "trackBitrate":I
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 227
    .end local v2    # "i":I
    :cond_2
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 228
    .local v2, "adaptiveSelections":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    array-length v5, p1

    if-ge v3, v5, :cond_4

    .line 229
    aget-object v5, p1, v3

    .line 230
    .local v5, "definition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;
    if-eqz v5, :cond_3

    iget-object v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;->tracks:[I

    array-length v6, v6

    if-le v6, v4, :cond_3

    .line 231
    iget-object v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;->group:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    iget-object v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;->tracks:[I

    .line 232
    invoke-virtual {p0, v6, p2, v7, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection$Factory;->createAdaptiveTrackSelection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;[II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;

    move-result-object v6

    .line 234
    .local v6, "adaptiveSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 235
    aput-object v6, v0, v3

    .line 228
    .end local v5    # "definition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;
    .end local v6    # "adaptiveSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 238
    .end local v3    # "i":I
    :cond_4
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-le v3, v4, :cond_7

    .line 239
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [[J

    .line 240
    .local v3, "adaptiveTrackBitrates":[[J
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_2
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_6

    .line 241
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;

    .line 242
    .restart local v6    # "adaptiveSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->length()I

    move-result v7

    new-array v7, v7, [J

    aput-object v7, v3, v5

    .line 243
    const/4 v7, 0x0

    .local v7, "j":I
    :goto_3
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->length()I

    move-result v8

    if-ge v7, v8, :cond_5

    .line 244
    aget-object v8, v3, v5

    .line 245
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->length()I

    move-result v9

    sub-int/2addr v9, v7

    sub-int/2addr v9, v4

    invoke-virtual {v6, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->getFormat(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v9

    iget v9, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    int-to-long v9, v9

    aput-wide v9, v8, v7

    .line 243
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 240
    .end local v6    # "adaptiveSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;
    .end local v7    # "j":I
    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 248
    .end local v5    # "i":I
    :cond_6
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->access$000([[J)[[[J

    move-result-object v4

    .line 249
    .local v4, "bandwidthCheckpoints":[[[J
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_4
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_7

    .line 250
    nop

    .line 251
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;

    aget-object v7, v4, v5

    .line 252
    invoke-virtual {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/AdaptiveTrackSelection;->experimental_setBandwidthAllocationCheckpoints([[J)V

    .line 249
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 255
    .end local v3    # "adaptiveTrackBitrates":[[J
    .end local v4    # "bandwidthCheckpoints":[[[J
    .end local v5    # "i":I
    :cond_7
    return-object v0
.end method
