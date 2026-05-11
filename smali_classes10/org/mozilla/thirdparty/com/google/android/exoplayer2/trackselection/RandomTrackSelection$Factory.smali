.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/RandomTrackSelection$Factory;
.super Ljava/lang/Object;
.source "RandomTrackSelection.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Factory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/RandomTrackSelection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Factory"
.end annotation


# instance fields
.field private final random:Ljava/util/Random;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/RandomTrackSelection$Factory;->random:Ljava/util/Random;

    .line 43
    return-void
.end method

.method public constructor <init>(I)V
    .locals 3
    .param p1, "seed"    # I

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Ljava/util/Random;

    int-to-long v1, p1

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/RandomTrackSelection$Factory;->random:Ljava/util/Random;

    .line 50
    return-void
.end method


# virtual methods
.method public createTrackSelections([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .locals 1
    .param p1, "definitions"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;
    .param p2, "bandwidthMeter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;

    .line 55
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/RandomTrackSelection$Factory$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/RandomTrackSelection$Factory$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/RandomTrackSelection$Factory;)V

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionUtil;->createTrackSelectionsForDefinitions([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionUtil$AdaptiveTrackSelectionFactory;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$createTrackSelections$0$org-mozilla-thirdparty-com-google-android-exoplayer2-trackselection-RandomTrackSelection$Factory(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .locals 4
    .param p1, "definition"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;

    .line 57
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/RandomTrackSelection;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;->group:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection$Definition;->tracks:[I

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/RandomTrackSelection$Factory;->random:Ljava/util/Random;

    invoke-direct {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/RandomTrackSelection;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;[ILjava/util/Random;)V

    return-object v0
.end method
