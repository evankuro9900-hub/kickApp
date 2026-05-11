.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$DownloadTrackSelection$Factory;
.super Ljava/lang/Object;
.source "DownloadHelper.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$DownloadTrackSelection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Factory"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$1;)V
    .locals 0
    .param p1, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$1;

    .line 1104
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$DownloadTrackSelection$Factory;-><init>()V

    return-void
.end method


# virtual methods
.method public createTrackSelections([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .locals 5
    .param p1, "definitions"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;
    .param p2, "bandwidthMeter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

    .line 1109
    array-length v0, p1

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 1110
    .local v0, "selections":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    .line 1111
    nop

    .line 1112
    aget-object v2, p1, v1

    if-nez v2, :cond_0

    .line 1113
    const/4 v2, 0x0

    goto :goto_1

    .line 1114
    :cond_0
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$DownloadTrackSelection;

    aget-object v3, p1, v1

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;->group:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    aget-object v4, p1, v1

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;->tracks:[I

    invoke-direct {v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadHelper$DownloadTrackSelection;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[I)V

    :goto_1
    aput-object v2, v0, v1

    .line 1110
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1116
    .end local v1    # "i":I
    :cond_1
    return-object v0
.end method
