.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;
.super Ljava/lang/Object;
.source "MaskingMediaPeriod.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod$PrepareErrorListener;
    }
.end annotation


# instance fields
.field private final allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

.field private callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

.field public final id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

.field private listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod$PrepareErrorListener;

.field private mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

.field public final mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

.field private notifiedPrepareError:Z

.field private preparePositionOverrideUs:J

.field private preparePositionUs:J


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)V
    .locals 2
    .param p1, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p2, "id"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p3, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .param p4, "preparePositionUs"    # J

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 71
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

    .line 72
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 73
    iput-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->preparePositionUs:J

    .line 74
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->preparePositionOverrideUs:J

    .line 75
    return-void
.end method

.method private getPreparePositionWithOverride(J)J
    .locals 4
    .param p1, "preparePositionUs"    # J

    .line 232
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->preparePositionOverrideUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 233
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->preparePositionOverrideUs:J

    goto :goto_0

    .line 234
    :cond_0
    move-wide v0, p1

    .line 232
    :goto_0
    return-wide v0
.end method


# virtual methods
.method public continueLoading(J)Z
    .locals 1
    .param p1, "positionUs"    # J

    .line 211
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->continueLoading(J)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V
    .locals 4
    .param p1, "id"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 111
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->preparePositionUs:J

    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->getPreparePositionWithOverride(J)J

    move-result-wide v0

    .line 112
    .local v0, "preparePositionUs":J
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;

    invoke-interface {v2, p1, v3, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 113
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    if-eqz v2, :cond_0

    .line 114
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v2, p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;J)V

    .line 116
    :cond_0
    return-void
.end method

.method public discardBuffer(JZ)V
    .locals 1
    .param p1, "positionUs"    # J
    .param p3, "toKeyframe"    # Z

    .line 176
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->discardBuffer(JZ)V

    .line 177
    return-void
.end method

.method public getAdjustedSeekPositionUs(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)J
    .locals 2
    .param p1, "positionUs"    # J
    .param p3, "seekParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 196
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getAdjustedSeekPositionUs(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getBufferedPositionUs()J
    .locals 2

    .line 186
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getBufferedPositionUs()J

    move-result-wide v0

    return-wide v0
.end method

.method public getNextLoadPositionUs()J
    .locals 2

    .line 201
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getNextLoadPositionUs()J

    move-result-wide v0

    return-wide v0
.end method

.method public getPreparePositionUs()J
    .locals 2

    .line 90
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->preparePositionUs:J

    return-wide v0
.end method

.method public getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .locals 1

    .line 156
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v0

    return-object v0
.end method

.method public isLoading()Z
    .locals 1

    .line 216
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public maybeThrowPrepareError()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    if-eqz v0, :cond_0

    .line 139
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->maybeThrowPrepareError()V

    goto :goto_0

    .line 141
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->maybeThrowSourceInfoRefreshError()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 151
    :goto_0
    goto :goto_1

    .line 143
    :catch_0
    move-exception v0

    .line 144
    .local v0, "e":Ljava/io/IOException;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod$PrepareErrorListener;

    if-eqz v1, :cond_2

    .line 147
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->notifiedPrepareError:Z

    if-nez v1, :cond_1

    .line 148
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->notifiedPrepareError:Z

    .line 149
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod$PrepareErrorListener;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-interface {v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod$PrepareErrorListener;->onPrepareError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Ljava/io/IOException;)V

    .line 152
    .end local v0    # "e":Ljava/io/IOException;
    :cond_1
    :goto_1
    return-void

    .line 145
    .restart local v0    # "e":Ljava/io/IOException;
    :cond_2
    throw v0
.end method

.method public onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 1
    .param p1, "source"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 221
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-interface {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    .line 222
    return-void
.end method

.method public bridge synthetic onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V
    .locals 0

    .line 35
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->onContinueLoadingRequested(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    return-void
.end method

.method public onPrepared(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 1
    .param p1, "mediaPeriod"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 228
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    invoke-interface {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onPrepared(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    .line 229
    return-void
.end method

.method public overridePreparePositionUs(J)V
    .locals 0
    .param p1, "preparePositionUs"    # J

    .line 100
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->preparePositionOverrideUs:J

    .line 101
    return-void
.end method

.method public prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;J)V
    .locals 3
    .param p1, "callback"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;
    .param p2, "preparePositionUs"    # J

    .line 129
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;

    .line 130
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    if-eqz v0, :cond_0

    .line 131
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->preparePositionUs:J

    invoke-direct {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->getPreparePositionWithOverride(J)J

    move-result-wide v1

    invoke-interface {v0, p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;J)V

    .line 133
    :cond_0
    return-void
.end method

.method public readDiscontinuity()J
    .locals 2

    .line 181
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->readDiscontinuity()J

    move-result-wide v0

    return-wide v0
.end method

.method public reevaluateBuffer(J)V
    .locals 1
    .param p1, "positionUs"    # J

    .line 206
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->reevaluateBuffer(J)V

    .line 207
    return-void
.end method

.method public releasePeriod()V
    .locals 2

    .line 122
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    if-eqz v0, :cond_0

    .line 123
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->releasePeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    .line 125
    :cond_0
    return-void
.end method

.method public seekToUs(J)J
    .locals 2
    .param p1, "positionUs"    # J

    .line 191
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->seekToUs(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;[Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;[ZJ)J
    .locals 11
    .param p1, "selections"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .param p2, "mayRetainStreamFlags"    # [Z
    .param p3, "streams"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    .param p4, "streamResetFlags"    # [Z
    .param p5, "positionUs"    # J

    .line 166
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->preparePositionOverrideUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->preparePositionUs:J

    cmp-long v0, p5, v0

    if-nez v0, :cond_0

    .line 167
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->preparePositionOverrideUs:J

    .line 168
    .end local p5    # "positionUs":J
    .local v0, "positionUs":J
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->preparePositionOverrideUs:J

    move-wide v9, v0

    goto :goto_0

    .line 170
    .end local v0    # "positionUs":J
    .restart local p5    # "positionUs":J
    :cond_0
    move-wide/from16 v9, p5

    .end local p5    # "positionUs":J
    .local v9, "positionUs":J
    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaPeriod:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 171
    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    invoke-interface/range {v4 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;->selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;[Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;[ZJ)J

    move-result-wide v0

    .line 170
    return-wide v0
.end method

.method public setPrepareErrorListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod$PrepareErrorListener;)V
    .locals 0
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod$PrepareErrorListener;

    .line 85
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod$PrepareErrorListener;

    .line 86
    return-void
.end method
