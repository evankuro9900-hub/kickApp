.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;
.super Ljava/lang/Object;
.source "SingleSampleMediaPeriod.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SourceLoadable"
.end annotation


# instance fields
.field private final dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

.field public final dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

.field private sampleData:[B


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V
    .locals 1
    .param p1, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .param p2, "dataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 388
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 389
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 390
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    invoke-direct {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    .line 391
    return-void
.end method

.method static synthetic access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;

    .line 378
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    return-object v0
.end method

.method static synthetic access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;)[B
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;

    .line 378
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->sampleData:[B

    return-object v0
.end method


# virtual methods
.method public cancelLoad()V
    .locals 0

    .line 396
    return-void
.end method

.method public load()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 401
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->resetBytesRead()V

    .line 404
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->open(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 406
    const/4 v0, 0x0

    .line 407
    .local v0, "result":I
    :goto_0
    nop

    .line 417
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    .line 407
    const/4 v2, -0x1

    if-eq v0, v2, :cond_2

    .line 408
    :try_start_1
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getBytesRead()J

    move-result-wide v1

    long-to-int v1, v1

    .line 409
    .local v1, "sampleSize":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->sampleData:[B

    if-nez v2, :cond_0

    .line 410
    const/16 v2, 0x400

    new-array v2, v2, [B

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->sampleData:[B

    goto :goto_1

    .line 411
    :cond_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->sampleData:[B

    array-length v2, v2

    if-ne v1, v2, :cond_1

    .line 412
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->sampleData:[B

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->sampleData:[B

    array-length v3, v3

    mul-int/lit8 v3, v3, 0x2

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->sampleData:[B

    .line 414
    :cond_1
    :goto_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->sampleData:[B

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->sampleData:[B

    array-length v4, v4

    sub-int/2addr v4, v1

    invoke-virtual {v2, v3, v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->read([BII)I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v0, v2

    .line 415
    .end local v1    # "sampleSize":I
    goto :goto_0

    .line 417
    .end local v0    # "result":I
    :cond_2
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 418
    nop

    .line 419
    return-void

    .line 417
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaPeriod$SourceLoadable;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 418
    throw v0
.end method
