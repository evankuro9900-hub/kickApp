.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;
.super Ljava/lang/Object;
.source "SingleSampleMediaSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Factory"
.end annotation


# instance fields
.field private final dataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

.field private isCreateCalled:Z

.field private loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

.field private tag:Ljava/lang/Object;

.field private treatLoadErrorsAsEndOfStream:Z


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;)V
    .locals 1
    .param p1, "dataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;->dataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

    .line 73
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultLoadErrorHandlingPolicy;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultLoadErrorHandlingPolicy;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 74
    return-void
.end method


# virtual methods
.method public createMediaSource(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource;
    .locals 11
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p3, "durationUs"    # J

    .line 149
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;->isCreateCalled:Z

    .line 150
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;->dataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    iget-boolean v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;->treatLoadErrorsAsEndOfStream:Z

    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;->tag:Ljava/lang/Object;

    const/4 v10, 0x0

    move-object v2, p1

    move-object v4, p2

    move-wide v5, p3

    .end local p1    # "uri":Landroid/net/Uri;
    .end local p2    # "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local p3    # "durationUs":J
    .local v2, "uri":Landroid/net/Uri;
    .local v4, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .local v5, "durationUs":J
    invoke-direct/range {v1 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource;-><init>(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;ZLjava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$1;)V

    return-object v1
.end method

.method public createMediaSource(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;JLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p3, "durationUs"    # J
    .param p5, "eventHandler"    # Landroid/os/Handler;
    .param p6, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 171
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;->createMediaSource(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource;

    move-result-object v0

    .line 172
    .local v0, "mediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource;
    if-eqz p5, :cond_0

    if-eqz p6, :cond_0

    .line 173
    invoke-virtual {v0, p5, p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource;->addEventListener(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;)V

    .line 175
    :cond_0
    return-object v0
.end method

.method public setLoadErrorHandlingPolicy(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;
    .locals 1
    .param p1, "loadErrorHandlingPolicy"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 119
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;->isCreateCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 120
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 121
    return-object p0
.end method

.method public setMinLoadableRetryCount(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;
    .locals 1
    .param p1, "minLoadableRetryCount"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 105
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultLoadErrorHandlingPolicy;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultLoadErrorHandlingPolicy;-><init>(I)V

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;->setLoadErrorHandlingPolicy(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;

    move-result-object v0

    return-object v0
.end method

.method public setTag(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;
    .locals 1
    .param p1, "tag"    # Ljava/lang/Object;

    .line 85
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;->isCreateCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 86
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;->tag:Ljava/lang/Object;

    .line 87
    return-object p0
.end method

.method public setTreatLoadErrorsAsEndOfStream(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;
    .locals 1
    .param p1, "treatLoadErrorsAsEndOfStream"    # Z

    .line 135
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;->isCreateCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 136
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SingleSampleMediaSource$Factory;->treatLoadErrorsAsEndOfStream:Z

    .line 137
    return-object p0
.end method
