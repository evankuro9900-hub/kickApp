.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;
.super Ljava/lang/Object;
.source "SingleSampleMediaPeriod.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback<",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;",
        ">;"
    }
.end annotation


# static fields
.field private static final INITIAL_SAMPLE_SIZE:I = 0x400


# instance fields
.field private final dataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

.field private final dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

.field private final durationUs:J

.field private final eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

.field final format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private final loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

.field final loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

.field loadingFinished:Z

.field notifiedReadingStarted:Z

.field sampleData:[B

.field sampleSize:I

.field private final sampleStreams:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;",
            ">;"
        }
    .end annotation
.end field

.field private final tracks:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

.field private final transferListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

.field final treatLoadErrorsAsEndOfStream:Z


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;Z)V
    .locals 5
    .param p1, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .param p2, "dataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .param p3, "transferListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;
    .param p4, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p5, "durationUs"    # J
    .param p7, "loadErrorHandlingPolicy"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;
    .param p8, "eventDispatcher"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;
    .param p9, "treatLoadErrorsAsEndOfStream"    # Z

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 83
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->dataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

    .line 84
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->transferListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    .line 85
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 86
    iput-wide p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->durationUs:J

    .line 87
    iput-object p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 88
    iput-object p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    .line 89
    iput-boolean p9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->treatLoadErrorsAsEndOfStream:Z

    .line 90
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    const/4 v1, 0x1

    new-array v2, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;

    new-array v1, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    const/4 v4, 0x0

    aput-object p4, v1, v4

    invoke-direct {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    aput-object v3, v2, v4

    invoke-direct {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroup;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->tracks:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    .line 91
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->sampleStreams:Ljava/util/ArrayList;

    .line 92
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    const-string v1, "Loader:SingleSampleMediaPeriod"

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    .line 93
    invoke-virtual {p8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->mediaPeriodCreated()V

    .line 94
    return-void
.end method

.method static synthetic access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;

    .line 46
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    return-object v0
.end method


# virtual methods
.method public continueLoading(J)Z
    .locals 19
    .param p1, "positionUs"    # J

    .line 150
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loadingFinished:Z

    if-nez v1, :cond_2

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->isLoading()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->hasFatalError()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 153
    :cond_0
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->dataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;->createDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    move-result-object v1

    .line 154
    .local v1, "dataSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->transferListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    if-eqz v2, :cond_1

    .line 155
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->transferListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    invoke-interface {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->addTransferListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 157
    :cond_1
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    invoke-direct {v3, v4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 161
    const/4 v5, 0x1

    invoke-interface {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;->getMinimumLoadableRetryCount(I)I

    move-result v4

    .line 158
    invoke-virtual {v2, v3, v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->startLoading(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;I)J

    move-result-wide v17

    .line 162
    .local v17, "elapsedRealtimeMs":J
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    const-wide/16 v13, 0x0

    iget-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->durationUs:J

    const/4 v8, 0x1

    const/4 v9, -0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-wide v15, v2

    invoke-virtual/range {v6 .. v18}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->loadStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJ)V

    .line 172
    return v5

    .line 151
    .end local v1    # "dataSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .end local v17    # "elapsedRealtimeMs":J
    :cond_2
    :goto_0
    const/4 v1, 0x0

    return v1
.end method

.method public discardBuffer(JZ)V
    .locals 0
    .param p1, "positionUs"    # J
    .param p3, "toKeyframe"    # Z

    .line 141
    return-void
.end method

.method public getAdjustedSeekPositionUs(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;)J
    .locals 0
    .param p1, "positionUs"    # J
    .param p3, "seekParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SeekParameters;

    .line 209
    return-wide p1
.end method

.method public getBufferedPositionUs()J
    .locals 2

    .line 196
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loadingFinished:Z

    if-eqz v0, :cond_0

    const-wide/high16 v0, -0x8000000000000000L

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method

.method public getNextLoadPositionUs()J
    .locals 2

    .line 191
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loadingFinished:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const-wide/high16 v0, -0x8000000000000000L

    :goto_1
    return-wide v0
.end method

.method public getTrackGroups()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .locals 1

    .line 113
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->tracks:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;

    return-object v0
.end method

.method public isLoading()Z
    .locals 1

    .line 177
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->isLoading()Z

    move-result v0

    return v0
.end method

.method public maybeThrowPrepareError()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    return-void
.end method

.method public onLoadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;JJZ)V
    .locals 20
    .param p1, "loadable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;
    .param p2, "elapsedRealtimeMs"    # J
    .param p4, "loadDurationMs"    # J
    .param p6, "released"    # Z

    .line 239
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    move-object/from16 v2, p1

    iget-object v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 241
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    move-result-object v4

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getLastOpenedUri()Landroid/net/Uri;

    move-result-object v4

    .line 242
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    move-result-object v5

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getLastResponseHeaders()Ljava/util/Map;

    move-result-object v5

    iget-wide v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->durationUs:J

    .line 252
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    move-result-object v6

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getBytesRead()J

    move-result-wide v18

    .line 239
    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    const/4 v5, 0x1

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    move-wide/from16 v14, p2

    move-wide/from16 v16, p4

    invoke-virtual/range {v1 .. v19}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->loadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Landroid/net/Uri;Ljava/util/Map;IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJ)V

    .line 253
    return-void
.end method

.method public bridge synthetic onLoadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;JJZ)V
    .locals 7

    .line 46
    move-object v1, p1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->onLoadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;JJZ)V

    return-void
.end method

.method public onLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;JJ)V
    .locals 21
    .param p1, "loadable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;
    .param p2, "elapsedRealtimeMs"    # J
    .param p4, "loadDurationMs"    # J

    .line 217
    move-object/from16 v0, p0

    invoke-static/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getBytesRead()J

    move-result-wide v1

    long-to-int v1, v1

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->sampleSize:I

    .line 218
    invoke-static/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;)[B

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->sampleData:[B

    .line 219
    const/4 v1, 0x1

    iput-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loadingFinished:Z

    .line 220
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    move-object/from16 v1, p1

    iget-object v3, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 222
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    move-result-object v4

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getLastOpenedUri()Landroid/net/Uri;

    move-result-object v4

    .line 223
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    move-result-object v5

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getLastResponseHeaders()Ljava/util/Map;

    move-result-object v5

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-wide v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->durationUs:J

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->sampleSize:I

    int-to-long v6, v6

    .line 220
    move-wide/from16 v19, v6

    const/4 v6, 0x1

    const/4 v7, -0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    move-wide/from16 v15, p2

    move-wide/from16 v17, p4

    invoke-virtual/range {v2 .. v20}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->loadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Landroid/net/Uri;Ljava/util/Map;IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJ)V

    .line 234
    return-void
.end method

.method public bridge synthetic onLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;JJ)V
    .locals 6

    .line 46
    move-object v1, p1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->onLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;JJ)V

    return-void
.end method

.method public onLoadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;JJLjava/io/IOException;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    .locals 26
    .param p1, "loadable"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;
    .param p2, "elapsedRealtimeMs"    # J
    .param p4, "loadDurationMs"    # J
    .param p6, "error"    # Ljava/io/IOException;
    .param p7, "errorCount"    # I

    .line 262
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 263
    const/4 v2, 0x1

    move-wide/from16 v3, p4

    move-object/from16 v5, p6

    move/from16 v6, p7

    invoke-interface/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;->getRetryDelayMsFor(IJLjava/io/IOException;I)J

    move-result-wide v1

    .line 265
    .local v1, "retryDelay":J
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v5, v1, v3

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v5, :cond_1

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 268
    invoke-interface {v5, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;->getMinimumLoadableRetryCount(I)I

    move-result v5

    move/from16 v8, p7

    if-lt v8, v5, :cond_0

    goto :goto_0

    :cond_0
    move v5, v6

    goto :goto_1

    .line 265
    :cond_1
    move/from16 v8, p7

    .line 268
    :goto_0
    move v5, v7

    :goto_1
    move/from16 v24, v5

    .line 271
    .local v24, "errorCanBePropagated":Z
    iget-boolean v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->treatLoadErrorsAsEndOfStream:Z

    if-eqz v5, :cond_2

    if-eqz v24, :cond_2

    .line 272
    iput-boolean v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loadingFinished:Z

    .line 273
    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->DONT_RETRY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    move-object/from16 v25, v3

    .local v3, "action":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    goto :goto_3

    .line 276
    .end local v3    # "action":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    :cond_2
    cmp-long v3, v1, v3

    if-eqz v3, :cond_3

    .line 277
    invoke-static {v6, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->createRetryAction(ZJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    move-result-object v3

    goto :goto_2

    .line 278
    :cond_3
    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->DONT_RETRY_FATAL:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    :goto_2
    move-object/from16 v25, v3

    .line 280
    .local v25, "action":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    :goto_3
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    move-object/from16 v4, p1

    iget-object v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 282
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    move-result-object v6

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getLastOpenedUri()Landroid/net/Uri;

    move-result-object v6

    .line 283
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    move-result-object v9

    invoke-virtual {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getLastResponseHeaders()Ljava/util/Map;

    move-result-object v9

    move-object v4, v5

    move-object v5, v6

    move-object v6, v9

    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-wide v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->durationUs:J

    .line 293
    invoke-static/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    move-result-object v10

    invoke-virtual {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getBytesRead()J

    move-result-wide v20

    .line 295
    invoke-virtual/range {v25 .. v25}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;->isRetry()Z

    move-result v10

    .line 280
    xor-int/lit8 v23, v10, 0x1

    const/4 v7, 0x1

    const/4 v8, -0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    move-wide/from16 v16, p2

    move-wide/from16 v18, p4

    move-object/from16 v22, p6

    invoke-virtual/range {v3 .. v23}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->loadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Landroid/net/Uri;Ljava/util/Map;IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJLjava/io/IOException;Z)V

    .line 296
    return-object v25
.end method

.method public bridge synthetic onLoadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;JJLjava/io/IOException;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    .locals 8

    .line 46
    move-object v1, p1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    move-object v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->onLoadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;JJLjava/io/IOException;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    move-result-object p1

    return-object p1
.end method

.method public prepare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;J)V
    .locals 0
    .param p1, "callback"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;
    .param p2, "positionUs"    # J

    .line 103
    invoke-interface {p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod$Callback;->onPrepared(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V

    .line 104
    return-void
.end method

.method public readDiscontinuity()J
    .locals 2

    .line 182
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->notifiedReadingStarted:Z

    if-nez v0, :cond_0

    .line 183
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->readingStarted()V

    .line 184
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->notifiedReadingStarted:Z

    .line 186
    :cond_0
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0
.end method

.method public reevaluateBuffer(J)V
    .locals 0
    .param p1, "positionUs"    # J

    .line 146
    return-void
.end method

.method public release()V
    .locals 1

    .line 97
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->loader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->release()V

    .line 98
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;->mediaPeriodReleased()V

    .line 99
    return-void
.end method

.method public seekToUs(J)J
    .locals 2
    .param p1, "positionUs"    # J

    .line 201
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->sampleStreams:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 202
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->sampleStreams:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;->reset()V

    .line 201
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 204
    .end local v0    # "i":I
    :cond_0
    return-wide p1
.end method

.method public selectTracks([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;[Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;[ZJ)J
    .locals 4
    .param p1, "selections"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .param p2, "mayRetainStreamFlags"    # [Z
    .param p3, "streams"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SampleStream;
    .param p4, "streamResetFlags"    # [Z
    .param p5, "positionUs"    # J

    .line 123
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_3

    .line 124
    aget-object v1, p3, v0

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    aget-object v1, p1, v0

    if-eqz v1, :cond_0

    aget-boolean v1, p2, v0

    if-nez v1, :cond_1

    .line 125
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->sampleStreams:Ljava/util/ArrayList;

    aget-object v3, p3, v0

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 126
    aput-object v2, p3, v0

    .line 128
    :cond_1
    aget-object v1, p3, v0

    if-nez v1, :cond_2

    aget-object v1, p1, v0

    if-eqz v1, :cond_2

    .line 129
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;

    invoke-direct {v1, p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$1;)V

    .line 130
    .local v1, "stream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;->sampleStreams:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 131
    aput-object v1, p3, v0

    .line 132
    const/4 v2, 0x1

    aput-boolean v2, p4, v0

    .line 123
    .end local v1    # "stream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SampleStreamImpl;
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 135
    .end local v0    # "i":I
    :cond_3
    return-wide p5
.end method
