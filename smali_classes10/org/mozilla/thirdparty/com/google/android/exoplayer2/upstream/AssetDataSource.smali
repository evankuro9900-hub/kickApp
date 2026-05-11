.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BaseDataSource;
.source "AssetDataSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource$AssetDataSourceException;
    }
.end annotation


# instance fields
.field private final assetManager:Landroid/content/res/AssetManager;

.field private bytesRemaining:J

.field private inputStream:Ljava/io/InputStream;

.field private opened:Z

.field private uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 53
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BaseDataSource;-><init>(Z)V

    .line 54
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->assetManager:Landroid/content/res/AssetManager;

    .line 55
    return-void
.end method


# virtual methods
.method public close()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource$AssetDataSourceException;
        }
    .end annotation

    .line 134
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->uri:Landroid/net/Uri;

    .line 136
    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->inputStream:Ljava/io/InputStream;

    if-eqz v2, :cond_0

    .line 137
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 142
    :cond_0
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->inputStream:Ljava/io/InputStream;

    .line 143
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->opened:Z

    if-eqz v0, :cond_1

    .line 144
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->opened:Z

    .line 145
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->transferEnded()V

    .line 148
    :cond_1
    return-void

    .line 142
    :catchall_0
    move-exception v2

    goto :goto_0

    .line 139
    :catch_0
    move-exception v2

    .line 140
    .local v2, "e":Ljava/io/IOException;
    :try_start_1
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource$AssetDataSourceException;

    invoke-direct {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource$AssetDataSourceException;-><init>(Ljava/io/IOException;)V

    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 142
    .end local v2    # "e":Ljava/io/IOException;
    :goto_0
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->inputStream:Ljava/io/InputStream;

    .line 143
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->opened:Z

    if-eqz v0, :cond_2

    .line 144
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->opened:Z

    .line 145
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->transferEnded()V

    .line 147
    :cond_2
    throw v2
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    .line 129
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->uri:Landroid/net/Uri;

    return-object v0
.end method

.method public open(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)J
    .locals 11
    .param p1, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource$AssetDataSourceException;
        }
    .end annotation

    .line 60
    :try_start_0
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->uri:Landroid/net/Uri;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->uri:Landroid/net/Uri;

    .line 61
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->uri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 62
    .local v0, "path":Ljava/lang/String;
    const-string v1, "/android_asset/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 63
    const/16 v1, 0xf

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    goto :goto_0

    .line 64
    :cond_0
    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 65
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    .line 67
    :cond_1
    :goto_0
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->transferInitializing(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V

    .line 68
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->assetManager:Landroid/content/res/AssetManager;

    invoke-virtual {v1, v0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;I)Ljava/io/InputStream;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->inputStream:Ljava/io/InputStream;

    .line 69
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->inputStream:Ljava/io/InputStream;

    iget-wide v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->position:J

    invoke-virtual {v1, v3, v4}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v3

    .line 70
    .local v3, "skipped":J
    iget-wide v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->position:J

    cmp-long v1, v3, v5

    if-ltz v1, :cond_4

    .line 75
    iget-wide v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    const-wide/16 v7, -0x1

    cmp-long v1, v5, v7

    if-eqz v1, :cond_2

    .line 76
    iget-wide v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    iput-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->bytesRemaining:J

    goto :goto_1

    .line 78
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    move-result v1

    int-to-long v5, v1

    iput-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->bytesRemaining:J

    .line 79
    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->bytesRemaining:J

    const-wide/32 v9, 0x7fffffff

    cmp-long v1, v5, v9

    if-nez v1, :cond_3

    .line 83
    iput-wide v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->bytesRemaining:J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 88
    .end local v0    # "path":Ljava/lang/String;
    .end local v3    # "skipped":J
    :cond_3
    :goto_1
    nop

    .line 90
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->opened:Z

    .line 91
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->transferStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V

    .line 92
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->bytesRemaining:J

    return-wide v0

    .line 73
    .restart local v0    # "path":Ljava/lang/String;
    .restart local v3    # "skipped":J
    :cond_4
    :try_start_1
    new-instance v1, Ljava/io/EOFException;

    invoke-direct {v1}, Ljava/io/EOFException;-><init>()V

    .end local p1    # "dataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    throw v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 86
    .end local v0    # "path":Ljava/lang/String;
    .end local v3    # "skipped":J
    .restart local p1    # "dataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    :catch_0
    move-exception v0

    .line 87
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource$AssetDataSourceException;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource$AssetDataSourceException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public read([BII)I
    .locals 8
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "readLength"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource$AssetDataSourceException;
        }
    .end annotation

    .line 97
    if-nez p3, :cond_0

    .line 98
    const/4 v0, 0x0

    return v0

    .line 99
    :cond_0
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->bytesRemaining:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, -0x1

    if-nez v0, :cond_1

    .line 100
    return v1

    .line 105
    :cond_1
    :try_start_0
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->bytesRemaining:J

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-nez v0, :cond_2

    move v0, p3

    goto :goto_0

    .line 106
    :cond_2
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->bytesRemaining:J

    int-to-long v6, p3

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v0, v2

    :goto_0
    nop

    .line 107
    .local v0, "bytesToRead":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->inputStream:Ljava/io/InputStream;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/InputStream;

    invoke-virtual {v2, p1, p2, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 110
    .end local v0    # "bytesToRead":I
    .local v2, "bytesRead":I
    nop

    .line 112
    nop

    .line 119
    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->bytesRemaining:J

    .line 112
    if-ne v2, v1, :cond_4

    .line 113
    cmp-long v0, v6, v4

    if-nez v0, :cond_3

    .line 117
    return v1

    .line 115
    :cond_3
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource$AssetDataSourceException;

    new-instance v1, Ljava/io/EOFException;

    invoke-direct {v1}, Ljava/io/EOFException;-><init>()V

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource$AssetDataSourceException;-><init>(Ljava/io/IOException;)V

    throw v0

    .line 119
    :cond_4
    cmp-long v0, v6, v4

    if-eqz v0, :cond_5

    .line 120
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->bytesRemaining:J

    int-to-long v3, v2

    sub-long/2addr v0, v3

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->bytesRemaining:J

    .line 122
    :cond_5
    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;->bytesTransferred(I)V

    .line 123
    return v2

    .line 108
    .end local v2    # "bytesRead":I
    :catch_0
    move-exception v0

    .line 109
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource$AssetDataSourceException;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource$AssetDataSourceException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method
