.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/ConstantBitrateSeeker;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ConstantBitrateSeekMap;
.source "ConstantBitrateSeeker.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;


# direct methods
.method public constructor <init>(JJLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;)V
    .locals 7
    .param p1, "inputLength"    # J
    .param p3, "firstFramePosition"    # J
    .param p5, "mpegAudioHeader"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;

    .line 34
    iget v5, p5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->bitrate:I

    iget v6, p5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->frameSize:I

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    .end local p1    # "inputLength":J
    .end local p3    # "firstFramePosition":J
    .local v1, "inputLength":J
    .local v3, "firstFramePosition":J
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ConstantBitrateSeekMap;-><init>(JJII)V

    .line 35
    return-void
.end method


# virtual methods
.method public getDataEndPosition()J
    .locals 2

    .line 44
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public getTimeUs(J)J
    .locals 2
    .param p1, "position"    # J

    .line 39
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/ConstantBitrateSeeker;->getTimeUsAtPosition(J)J

    move-result-wide v0

    return-wide v0
.end method
