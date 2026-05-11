.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;
.super Ljava/lang/Object;
.source "ProgressiveMediaPeriod.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PreparedState"
.end annotation


# instance fields
.field public final seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

.field public final trackEnabledStates:[Z

.field public final trackIsAudioVideoFlags:[Z

.field public final trackNotifiedDownstreamFormats:[Z

.field public final tracks:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;[Z)V
    .locals 1
    .param p1, "seekMap"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;
    .param p2, "tracks"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .param p3, "trackIsAudioVideoFlags"    # [Z

    .line 1117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1118
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    .line 1119
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;->tracks:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 1120
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;->trackIsAudioVideoFlags:[Z

    .line 1121
    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    new-array v0, v0, [Z

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;->trackEnabledStates:[Z

    .line 1122
    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;->length:I

    new-array v0, v0, [Z

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$PreparedState;->trackNotifiedDownstreamFormats:[Z

    .line 1123
    return-void
.end method
