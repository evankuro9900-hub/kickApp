.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BaseDataSource;
.source "RawResourceDataSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;
    }
.end annotation


# static fields
.field public static final RAW_RESOURCE_SCHEME:Ljava/lang/String; = "rawresource"


# instance fields
.field private assetFileDescriptor:Landroid/content/res/AssetFileDescriptor;

.field private bytesRemaining:J

.field private inputStream:Ljava/io/InputStream;

.field private opened:Z

.field private final resources:Landroid/content/res/Resources;

.field private uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 80
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BaseDataSource;-><init>(Z)V

    .line 81
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->resources:Landroid/content/res/Resources;

    .line 82
    return-void
.end method

.method public static buildRawResourceUri(I)Landroid/net/Uri;
    .locals 2
    .param p0, "rawResourceId"    # I

    .line 62
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "rawresource:///"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public close()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;
        }
    .end annotation

    .line 174
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->uri:Landroid/net/Uri;

    .line 176
    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->inputStream:Ljava/io/InputStream;

    if-eqz v2, :cond_0

    .line 177
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 182
    :cond_0
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->inputStream:Ljava/io/InputStream;

    .line 184
    :try_start_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->assetFileDescriptor:Landroid/content/res/AssetFileDescriptor;

    if-eqz v2, :cond_1

    .line 185
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->assetFileDescriptor:Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 190
    :cond_1
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->assetFileDescriptor:Landroid/content/res/AssetFileDescriptor;

    .line 191
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->opened:Z

    if-eqz v0, :cond_2

    .line 192
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->opened:Z

    .line 193
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->transferEnded()V

    .line 196
    :cond_2
    nop

    .line 197
    return-void

    .line 190
    :catchall_0
    move-exception v2

    goto :goto_0

    .line 187
    :catch_0
    move-exception v2

    .line 188
    .local v2, "e":Ljava/io/IOException;
    :try_start_2
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;

    invoke-direct {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;-><init>(Ljava/io/IOException;)V

    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 190
    .end local v2    # "e":Ljava/io/IOException;
    :goto_0
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->assetFileDescriptor:Landroid/content/res/AssetFileDescriptor;

    .line 191
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->opened:Z

    if-eqz v0, :cond_3

    .line 192
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->opened:Z

    .line 193
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->transferEnded()V

    .line 195
    :cond_3
    throw v2

    .line 182
    :catchall_1
    move-exception v2

    goto :goto_1

    .line 179
    :catch_1
    move-exception v2

    .line 180
    .restart local v2    # "e":Ljava/io/IOException;
    :try_start_3
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;

    invoke-direct {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;-><init>(Ljava/io/IOException;)V

    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 182
    .end local v2    # "e":Ljava/io/IOException;
    :goto_1
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->inputStream:Ljava/io/InputStream;

    .line 184
    :try_start_4
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->assetFileDescriptor:Landroid/content/res/AssetFileDescriptor;

    if-eqz v3, :cond_4

    .line 185
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->assetFileDescriptor:Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {v3}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 190
    :cond_4
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->assetFileDescriptor:Landroid/content/res/AssetFileDescriptor;

    .line 191
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->opened:Z

    if-eqz v0, :cond_5

    .line 192
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->opened:Z

    .line 193
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->transferEnded()V

    .line 196
    :cond_5
    throw v2

    .line 190
    :catchall_2
    move-exception v2

    goto :goto_2

    .line 187
    :catch_2
    move-exception v2

    .line 188
    .restart local v2    # "e":Ljava/io/IOException;
    :try_start_5
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;

    invoke-direct {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;-><init>(Ljava/io/IOException;)V

    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 190
    .end local v2    # "e":Ljava/io/IOException;
    :goto_2
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->assetFileDescriptor:Landroid/content/res/AssetFileDescriptor;

    .line 191
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->opened:Z

    if-eqz v0, :cond_6

    .line 192
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->opened:Z

    .line 193
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->transferEnded()V

    .line 195
    :cond_6
    throw v2
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    .line 168
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->uri:Landroid/net/Uri;

    return-object v0
.end method

.method public open(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)J
    .locals 11
    .param p1, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;
        }
    .end annotation

    .line 87
    :try_start_0
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->uri:Landroid/net/Uri;

    .line 88
    .local v0, "uri":Landroid/net/Uri;
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->uri:Landroid/net/Uri;

    .line 89
    const-string v1, "rawresource"

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v1, :cond_4

    .line 95
    :try_start_1
    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 98
    .local v1, "resourceId":I
    nop

    .line 100
    :try_start_2
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->transferInitializing(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V

    .line 101
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->resources:Landroid/content/res/Resources;

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->openRawResourceFd(I)Landroid/content/res/AssetFileDescriptor;

    move-result-object v2

    .line 102
    .local v2, "assetFileDescriptor":Landroid/content/res/AssetFileDescriptor;
    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->assetFileDescriptor:Landroid/content/res/AssetFileDescriptor;

    .line 103
    if-eqz v2, :cond_3

    .line 106
    new-instance v3, Ljava/io/FileInputStream;

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 107
    .local v3, "inputStream":Ljava/io/FileInputStream;
    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->inputStream:Ljava/io/InputStream;

    .line 109
    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/io/FileInputStream;->skip(J)J

    .line 110
    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->position:J

    invoke-virtual {v3, v4, v5}, Ljava/io/FileInputStream;->skip(J)J

    move-result-wide v4

    .line 111
    .local v4, "skipped":J
    iget-wide v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->position:J

    cmp-long v6, v4, v6

    if-ltz v6, :cond_2

    .line 116
    iget-wide v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    const-wide/16 v8, -0x1

    cmp-long v6, v6, v8

    if-eqz v6, :cond_0

    .line 117
    iget-wide v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    iput-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->bytesRemaining:J

    goto :goto_1

    .line 119
    :cond_0
    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v6

    .line 121
    .local v6, "assetFileDescriptorLength":J
    cmp-long v10, v6, v8

    if-nez v10, :cond_1

    .line 122
    goto :goto_0

    :cond_1
    iget-wide v8, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->position:J

    sub-long v8, v6, v8

    :goto_0
    iput-wide v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->bytesRemaining:J
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 126
    .end local v0    # "uri":Landroid/net/Uri;
    .end local v1    # "resourceId":I
    .end local v2    # "assetFileDescriptor":Landroid/content/res/AssetFileDescriptor;
    .end local v3    # "inputStream":Ljava/io/FileInputStream;
    .end local v4    # "skipped":J
    .end local v6    # "assetFileDescriptorLength":J
    :goto_1
    nop

    .line 128
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->opened:Z

    .line 129
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->transferStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V

    .line 131
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->bytesRemaining:J

    return-wide v0

    .line 114
    .restart local v0    # "uri":Landroid/net/Uri;
    .restart local v1    # "resourceId":I
    .restart local v2    # "assetFileDescriptor":Landroid/content/res/AssetFileDescriptor;
    .restart local v3    # "inputStream":Ljava/io/FileInputStream;
    .restart local v4    # "skipped":J
    :cond_2
    :try_start_3
    new-instance v6, Ljava/io/EOFException;

    invoke-direct {v6}, Ljava/io/EOFException;-><init>()V

    .end local p1    # "dataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    throw v6

    .line 104
    .end local v3    # "inputStream":Ljava/io/FileInputStream;
    .end local v4    # "skipped":J
    .restart local p1    # "dataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    :cond_3
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Resource is compressed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;-><init>(Ljava/lang/String;)V

    .end local p1    # "dataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    throw v3

    .line 96
    .end local v1    # "resourceId":I
    .end local v2    # "assetFileDescriptor":Landroid/content/res/AssetFileDescriptor;
    .restart local p1    # "dataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    :catch_0
    move-exception v1

    .line 97
    .local v1, "e":Ljava/lang/NumberFormatException;
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;

    const-string v3, "Resource identifier must be an integer."

    invoke-direct {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;-><init>(Ljava/lang/String;)V

    .end local p1    # "dataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    throw v2

    .line 90
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    .restart local p1    # "dataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    :cond_4
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;

    const-string v2, "URI must use scheme rawresource"

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;-><init>(Ljava/lang/String;)V

    .end local p1    # "dataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    throw v1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    .line 124
    .end local v0    # "uri":Landroid/net/Uri;
    .restart local p1    # "dataSpec":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    :catch_1
    move-exception v0

    .line 125
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public read([BII)I
    .locals 8
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "readLength"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;
        }
    .end annotation

    .line 136
    if-nez p3, :cond_0

    .line 137
    const/4 v0, 0x0

    return v0

    .line 138
    :cond_0
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->bytesRemaining:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, -0x1

    if-nez v0, :cond_1

    .line 139
    return v1

    .line 144
    :cond_1
    :try_start_0
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->bytesRemaining:J

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-nez v0, :cond_2

    move v0, p3

    goto :goto_0

    .line 145
    :cond_2
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->bytesRemaining:J

    int-to-long v6, p3

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v0, v2

    :goto_0
    nop

    .line 146
    .local v0, "bytesToRead":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->inputStream:Ljava/io/InputStream;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/InputStream;

    invoke-virtual {v2, p1, p2, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 149
    .end local v0    # "bytesToRead":I
    .local v2, "bytesRead":I
    nop

    .line 151
    nop

    .line 158
    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->bytesRemaining:J

    .line 151
    if-ne v2, v1, :cond_4

    .line 152
    cmp-long v0, v6, v4

    if-nez v0, :cond_3

    .line 156
    return v1

    .line 154
    :cond_3
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;

    new-instance v1, Ljava/io/EOFException;

    invoke-direct {v1}, Ljava/io/EOFException;-><init>()V

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;-><init>(Ljava/io/IOException;)V

    throw v0

    .line 158
    :cond_4
    cmp-long v0, v6, v4

    if-eqz v0, :cond_5

    .line 159
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->bytesRemaining:J

    int-to-long v3, v2

    sub-long/2addr v0, v3

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->bytesRemaining:J

    .line 161
    :cond_5
    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;->bytesTransferred(I)V

    .line 162
    return v2

    .line 147
    .end local v2    # "bytesRead":I
    :catch_0
    move-exception v0

    .line 148
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource$RawResourceDataSourceException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method
