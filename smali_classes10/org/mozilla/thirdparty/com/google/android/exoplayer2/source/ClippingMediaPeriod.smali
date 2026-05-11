.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;
.super Ljava/lang/Object;
.source "ClippingMediaPeriod.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;
    }
.end annotation


# instance fields
.field private callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

.field endUs:J

.field public final mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

.field private pendingInitialDiscontinuityPositionUs:J

.field private sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

.field startUs:J


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;ZJJ)V
    .locals 2
    .param p1, "mediaPeriod"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    .param p2, "enableInitialDiscontinuity"    # Z
    .param p3, "startUs"    # J
    .param p5, "endUs"    # J

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 65
    const/4 v0, 0x0

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    .line 66
    if-eqz p2, :cond_0

    move-wide v0, p3

    goto :goto_0

    :cond_0
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    :goto_0
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->pendingInitialDiscontinuityPositionUs:J

    .line 67
    iput-wide p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    .line 68
    iput-wide p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    .line 69
    return-void
.end method

.method private clipSeekParameters(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;
    .locals 8
    .param p1, "positionUs"    # J
    .param p3, "seekParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 236
    iget-wide v0, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;->toleranceBeforeUs:J

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    sub-long v4, p1, v2

    .line 237
    const-wide/16 v2, 0x0

    invoke-static/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(JJJ)J

    move-result-wide v0

    .line 239
    .local v0, "toleranceBeforeUs":J
    iget-wide v2, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;->toleranceAfterUs:J

    .line 243
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    const-wide/high16 v6, -0x8000000000000000L

    cmp-long v4, v4, v6

    if-nez v4, :cond_0

    const-wide v4, 0x7fffffffffffffffL

    goto :goto_0

    :cond_0
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    sub-long/2addr v4, p1

    :goto_0
    move-wide v6, v4

    .line 240
    const-wide/16 v4, 0x0

    invoke-static/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(JJJ)J

    move-result-wide v2

    .line 244
    .local v2, "toleranceAfterUs":J
    iget-wide v4, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;->toleranceBeforeUs:J

    cmp-long v4, v0, v4

    if-nez v4, :cond_1

    iget-wide v4, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;->toleranceAfterUs:J

    cmp-long v4, v2, v4

    if-nez v4, :cond_1

    .line 246
    return-object p3

    .line 248
    :cond_1
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    invoke-direct {v4, v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;-><init>(JJ)V

    return-object v4
.end method

.method private static shouldKeepInitialDiscontinuity(J[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;)Z
    .locals 6
    .param p0, "startUs"    # J
    .param p2, "selections"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    .line 263
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 264
    array-length v0, p2

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p2, v2

    .line 265
    .local v3, "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    if-eqz v3, :cond_0

    .line 266
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;->getSelectedFormat()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v4

    .line 267
    .local v4, "selectedFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget-object v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->isAudio(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 268
    const/4 v0, 0x1

    return v0

    .line 264
    .end local v3    # "trackSelection":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .end local v4    # "selectedFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 273
    :cond_1
    return v1
.end method


# virtual methods
.method public continueLoading(J)Z
    .locals 1
    .param p1, "positionUs"    # J

    .line 211
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->continueLoading(J)Z

    move-result v0

    return v0
.end method

.method public discardBuffer(JZ)V
    .locals 1
    .param p1, "positionUs"    # J
    .param p3, "toKeyframe"    # Z

    .line 138
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->discardBuffer(JZ)V

    .line 139
    return-void
.end method

.method public getAdjustedSeekPositionUs(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)J
    .locals 3
    .param p1, "positionUs"    # J
    .param p3, "seekParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 191
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    .line 193
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    return-wide v0

    .line 195
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->clipSeekParameters(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    move-result-object v0

    .line 196
    .local v0, "clippedSeekParameters":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v1, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getAdjustedSeekPositionUs(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)J

    move-result-wide v1

    return-wide v1
.end method

.method public getBufferedPositionUs()J
    .locals 6

    .line 166
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getBufferedPositionUs()J

    move-result-wide v0

    .line 167
    .local v0, "bufferedPositionUs":J
    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    cmp-long v4, v4, v2

    if-eqz v4, :cond_0

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    cmp-long v4, v0, v4

    if-ltz v4, :cond_0

    goto :goto_0

    .line 171
    :cond_0
    return-wide v0

    .line 169
    :cond_1
    :goto_0
    return-wide v2
.end method

.method public getNextLoadPositionUs()J
    .locals 6

    .line 201
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getNextLoadPositionUs()J

    move-result-wide v0

    .line 202
    .local v0, "nextLoadPositionUs":J
    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    cmp-long v4, v4, v2

    if-eqz v4, :cond_0

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    cmp-long v4, v0, v4

    if-ltz v4, :cond_0

    goto :goto_0

    .line 206
    :cond_0
    return-wide v0

    .line 204
    :cond_1
    :goto_0
    return-wide v2
.end method

.method public getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .locals 1

    .line 96
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v0

    return-object v0
.end method

.method public isLoading()Z
    .locals 1

    .line 216
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->isLoading()Z

    move-result v0

    return v0
.end method

.method isPendingInitialDiscontinuity()Z
    .locals 4

    .line 232
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->pendingInitialDiscontinuityPositionUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public maybeThrowPrepareError()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->maybeThrowPrepareError()V

    .line 92
    return-void
.end method

.method public onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 1
    .param p1, "source"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 228
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-interface {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    .line 229
    return-void
.end method

.method public bridge synthetic onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V
    .locals 0

    .line 35
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    return-void
.end method

.method public onPrepared(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 1
    .param p1, "mediaPeriod"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 223
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-interface {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onPrepared(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    .line 224
    return-void
.end method

.method public prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;J)V
    .locals 1
    .param p1, "callback"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;
    .param p2, "positionUs"    # J

    .line 85
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    .line 86
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0, p0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;J)V

    .line 87
    return-void
.end method

.method public readDiscontinuity()J
    .locals 9

    .line 148
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->isPendingInitialDiscontinuity()Z

    move-result v0

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v0, :cond_1

    .line 149
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->pendingInitialDiscontinuityPositionUs:J

    .line 150
    .local v3, "initialDiscontinuityUs":J
    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->pendingInitialDiscontinuityPositionUs:J

    .line 152
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->readDiscontinuity()J

    move-result-wide v5

    .line 153
    .local v5, "childDiscontinuityUs":J
    cmp-long v0, v5, v1

    if-eqz v0, :cond_0

    move-wide v0, v5

    goto :goto_0

    :cond_0
    move-wide v0, v3

    :goto_0
    return-wide v0

    .line 155
    .end local v3    # "initialDiscontinuityUs":J
    .end local v5    # "childDiscontinuityUs":J
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->readDiscontinuity()J

    move-result-wide v3

    .line 156
    .local v3, "discontinuityUs":J
    cmp-long v0, v3, v1

    if-nez v0, :cond_2

    .line 157
    return-wide v1

    .line 159
    :cond_2
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    cmp-long v0, v3, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_3

    move v0, v1

    goto :goto_1

    :cond_3
    move v0, v2

    :goto_1
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 160
    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    const-wide/high16 v7, -0x8000000000000000L

    cmp-long v0, v5, v7

    if-eqz v0, :cond_5

    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    cmp-long v0, v3, v5

    if-gtz v0, :cond_4

    goto :goto_2

    :cond_4
    move v1, v2

    :cond_5
    :goto_2
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 161
    return-wide v3
.end method

.method public reevaluateBuffer(J)V
    .locals 1
    .param p1, "positionUs"    # J

    .line 143
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->reevaluateBuffer(J)V

    .line 144
    return-void
.end method

.method public seekToUs(J)J
    .locals 7
    .param p1, "positionUs"    # J

    .line 176
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->pendingInitialDiscontinuityPositionUs:J

    .line 177
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 178
    .local v4, "sampleStream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;
    if-eqz v4, :cond_0

    .line 179
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->clearSentEos()V

    .line 177
    .end local v4    # "sampleStream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 182
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->seekToUs(J)J

    move-result-wide v0

    .line 183
    .local v0, "seekUs":J
    cmp-long v3, v0, p1

    if-eqz v3, :cond_2

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    cmp-long v3, v0, v3

    if-ltz v3, :cond_3

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    const-wide/high16 v5, -0x8000000000000000L

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    cmp-long v3, v0, v3

    if-gtz v3, :cond_3

    :cond_2
    const/4 v2, 0x1

    :cond_3
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 186
    return-wide v0
.end method

.method public selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;[Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;[ZJ)J
    .locals 9
    .param p1, "selections"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .param p2, "mayRetainStreamFlags"    # [Z
    .param p3, "streams"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    .param p4, "streamResetFlags"    # [Z
    .param p5, "positionUs"    # J

    .line 106
    array-length v0, p3

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    .line 107
    array-length v0, p3

    new-array v4, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    .line 108
    .local v4, "childStreams":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p3

    const/4 v8, 0x0

    if-ge v0, v1, :cond_1

    .line 109
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    aget-object v2, p3, v0

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    aput-object v2, v1, v0

    .line 110
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    aget-object v1, v1, v0

    iget-object v8, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->childStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    :cond_0
    aput-object v8, v4, v0

    .line 108
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 112
    .end local v0    # "i":I
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 113
    move-object v2, p1

    move-object v3, p2

    move-object v5, p4

    move-wide v6, p5

    .end local p1    # "selections":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .end local p2    # "mayRetainStreamFlags":[Z
    .end local p4    # "streamResetFlags":[Z
    .end local p5    # "positionUs":J
    .local v2, "selections":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .local v3, "mayRetainStreamFlags":[Z
    .local v5, "streamResetFlags":[Z
    .local v6, "positionUs":J
    invoke-interface/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;[Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;[ZJ)J

    move-result-wide p1

    .line 115
    .local p1, "enablePositionUs":J
    nop

    .line 118
    nop

    .line 116
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->isPendingInitialDiscontinuity()Z

    move-result p4

    if-eqz p4, :cond_2

    iget-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    cmp-long p4, v6, p4

    if-nez p4, :cond_2

    iget-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    .line 118
    invoke-static {p4, p5, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->shouldKeepInitialDiscontinuity(J[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;)Z

    move-result p4

    if-eqz p4, :cond_2

    .line 119
    move-wide p4, p1

    goto :goto_1

    .line 120
    :cond_2
    const-wide p4, -0x7fffffffffffffffL    # -4.9E-324

    :goto_1
    iput-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->pendingInitialDiscontinuityPositionUs:J

    .line 121
    cmp-long p4, p1, v6

    if-eqz p4, :cond_4

    iget-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    cmp-long p4, p1, p4

    if-ltz p4, :cond_3

    iget-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    const-wide/high16 v0, -0x8000000000000000L

    cmp-long p4, p4, v0

    if-eqz p4, :cond_4

    iget-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    cmp-long p4, p1, p4

    if-gtz p4, :cond_3

    goto :goto_2

    :cond_3
    const/4 p4, 0x0

    goto :goto_3

    :cond_4
    :goto_2
    const/4 p4, 0x1

    :goto_3
    invoke-static {p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 125
    const/4 p4, 0x0

    .local p4, "i":I
    :goto_4
    array-length p5, p3

    if-ge p4, p5, :cond_8

    .line 126
    aget-object p5, v4, p4

    .line 128
    iget-object p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    .line 126
    if-nez p5, :cond_5

    .line 127
    aput-object v8, p6, p4

    goto :goto_5

    .line 128
    :cond_5
    aget-object p5, p6, p4

    if-eqz p5, :cond_6

    iget-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    aget-object p5, p5, p4

    iget-object p5, p5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;->childStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;

    aget-object p6, v4, p4

    if-eq p5, p6, :cond_7

    .line 129
    :cond_6
    iget-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    new-instance p6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    aget-object v0, v4, p4

    invoke-direct {p6, p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;)V

    aput-object p6, p5, p4

    .line 131
    :cond_7
    :goto_5
    iget-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->sampleStreams:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod$ClippingSampleStream;

    aget-object p5, p5, p4

    aput-object p5, p3, p4

    .line 125
    add-int/lit8 p4, p4, 0x1

    goto :goto_4

    .line 133
    .end local p4    # "i":I
    :cond_8
    return-wide p1
.end method

.method public updateClipping(JJ)V
    .locals 0
    .param p1, "startUs"    # J
    .param p3, "endUs"    # J

    .line 79
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->startUs:J

    .line 80
    iput-wide p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ClippingMediaPeriod;->endUs:J

    .line 81
    return-void
.end method
