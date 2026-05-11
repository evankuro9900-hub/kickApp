.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;
.super Ljava/lang/Object;
.source "Mp4Extractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Mp4Track"
.end annotation


# instance fields
.field public sampleIndex:I

.field public final sampleTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

.field public final track:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

.field public final trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;)V
    .locals 0
    .param p1, "track"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;
    .param p2, "sampleTable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;
    .param p3, "trackOutput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 816
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 817
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->track:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;

    .line 818
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->sampleTable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/TrackSampleTable;

    .line 819
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor$Mp4Track;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 820
    return-void
.end method
