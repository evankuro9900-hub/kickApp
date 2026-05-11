.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;
.super Ljava/lang/Object;
.source "DefaultBandwidthMeter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

.field private final context:Landroid/content/Context;

.field private initialBitrateEstimates:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private resetOnNetworkTypeChange:Z

.field private slidingWindowMaxWeight:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    if-nez p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->context:Landroid/content/Context;

    .line 102
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getCountryCode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->getInitialBitrateEstimatesForCountry(Ljava/lang/String;)Landroid/util/SparseArray;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->initialBitrateEstimates:Landroid/util/SparseArray;

    .line 103
    const/16 v0, 0x7d0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->slidingWindowMaxWeight:I

    .line 104
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    .line 105
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->resetOnNetworkTypeChange:Z

    .line 106
    return-void
.end method

.method private static getCountryGroupIndices(Ljava/lang/String;)[I
    .locals 4
    .param p0, "countryCode"    # Ljava/lang/String;

    .line 214
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->DEFAULT_INITIAL_BITRATE_COUNTRY_GROUPS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 216
    .local v0, "groupIndices":[I
    if-nez v0, :cond_0

    const/4 v1, 0x4

    new-array v1, v1, [I

    const/4 v2, 0x0

    const/4 v3, 0x2

    aput v3, v1, v2

    const/4 v2, 0x1

    aput v3, v1, v2

    aput v3, v1, v3

    const/4 v2, 0x3

    aput v3, v1, v2

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    return-object v1
.end method

.method private static getInitialBitrateEstimatesForCountry(Ljava/lang/String;)Landroid/util/SparseArray;
    .locals 8
    .param p0, "countryCode"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/SparseArray<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 199
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->getCountryGroupIndices(Ljava/lang/String;)[I

    move-result-object v0

    .line 200
    .local v0, "groupIndices":[I
    new-instance v1, Landroid/util/SparseArray;

    const/4 v2, 0x6

    invoke-direct {v1, v2}, Landroid/util/SparseArray;-><init>(I)V

    .line 201
    .local v1, "result":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    const-wide/32 v2, 0xf4240

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 202
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->DEFAULT_INITIAL_BITRATE_ESTIMATES_WIFI:[J

    aget v4, v0, v3

    aget-wide v4, v2, v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v4, 0x2

    invoke-virtual {v1, v4, v2}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 203
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->DEFAULT_INITIAL_BITRATE_ESTIMATES_2G:[J

    const/4 v5, 0x1

    aget v5, v0, v5

    aget-wide v5, v2, v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v5, 0x3

    invoke-virtual {v1, v5, v2}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 204
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->DEFAULT_INITIAL_BITRATE_ESTIMATES_3G:[J

    aget v4, v0, v4

    aget-wide v6, v2, v4

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v4, 0x4

    invoke-virtual {v1, v4, v2}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 205
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->DEFAULT_INITIAL_BITRATE_ESTIMATES_4G:[J

    aget v4, v0, v5

    aget-wide v4, v2, v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v4, 0x5

    invoke-virtual {v1, v4, v2}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 207
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->DEFAULT_INITIAL_BITRATE_ESTIMATES_WIFI:[J

    aget v4, v0, v3

    aget-wide v4, v2, v4

    .line 208
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 207
    const/4 v4, 0x7

    invoke-virtual {v1, v4, v2}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 209
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->DEFAULT_INITIAL_BITRATE_ESTIMATES_WIFI:[J

    aget v3, v0, v3

    aget-wide v3, v2, v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/16 v3, 0x9

    invoke-virtual {v1, v3, v2}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 210
    return-object v1
.end method


# virtual methods
.method public build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;
    .locals 7

    .line 190
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->context:Landroid/content/Context;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->initialBitrateEstimates:Landroid/util/SparseArray;

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->slidingWindowMaxWeight:I

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->resetOnNetworkTypeChange:Z

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;-><init>(Landroid/content/Context;Landroid/util/SparseArray;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$1;)V

    return-object v0
.end method

.method public setClock(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;
    .locals 0
    .param p1, "clock"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    .line 169
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    .line 170
    return-object p0
.end method

.method public setInitialBitrateEstimate(IJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;
    .locals 2
    .param p1, "networkType"    # I
    .param p2, "initialBitrateEstimate"    # J

    .line 143
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->initialBitrateEstimates:Landroid/util/SparseArray;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 144
    return-object p0
.end method

.method public setInitialBitrateEstimate(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;
    .locals 3
    .param p1, "initialBitrateEstimate"    # J

    .line 127
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->initialBitrateEstimates:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 128
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->initialBitrateEstimates:Landroid/util/SparseArray;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/util/SparseArray;->setValueAt(ILjava/lang/Object;)V

    .line 127
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 130
    .end local v0    # "i":I
    :cond_0
    return-object p0
.end method

.method public setInitialBitrateEstimate(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;
    .locals 1
    .param p1, "countryCode"    # Ljava/lang/String;

    .line 156
    nop

    .line 157
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->toUpperInvariant(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->getInitialBitrateEstimatesForCountry(Ljava/lang/String;)Landroid/util/SparseArray;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->initialBitrateEstimates:Landroid/util/SparseArray;

    .line 158
    return-object p0
.end method

.method public setResetOnNetworkTypeChange(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;
    .locals 0
    .param p1, "resetOnNetworkTypeChange"    # Z

    .line 180
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->resetOnNetworkTypeChange:Z

    .line 181
    return-object p0
.end method

.method public setSlidingWindowMaxWeight(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;
    .locals 0
    .param p1, "slidingWindowMaxWeight"    # I

    .line 115
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->slidingWindowMaxWeight:I

    .line 116
    return-object p0
.end method
