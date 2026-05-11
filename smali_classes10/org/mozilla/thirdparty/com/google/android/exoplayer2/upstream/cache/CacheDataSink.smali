.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;
.super Ljava/lang/Object;
.source "CacheDataSink.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink$CacheDataSinkException;
    }
.end annotation


# static fields
.field public static final DEFAULT_BUFFER_SIZE:I = 0x5000

.field public static final DEFAULT_FRAGMENT_SIZE:J = 0x500000L

.field private static final MIN_RECOMMENDED_FRAGMENT_SIZE:J = 0x200000L

.field private static final TAG:Ljava/lang/String; = "CacheDataSink"


# instance fields
.field private final bufferSize:I

.field private bufferedOutputStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ReusableBufferedOutputStream;

.field private final cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

.field private dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

.field private dataSpecBytesWritten:J

.field private dataSpecFragmentSize:J

.field private file:Ljava/io/File;

.field private final fragmentSize:J

.field private outputStream:Ljava/io/OutputStream;

.field private outputStreamBytesWritten:J


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;J)V
    .locals 1
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "fragmentSize"    # J

    .line 82
    const/16 v0, 0x5000

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;JI)V

    .line 83
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;JI)V
    .locals 5
    .param p1, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p2, "fragmentSize"    # J
    .param p4, "bufferSize"    # I

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    const-wide/16 v1, -0x1

    if-gtz v0, :cond_1

    cmp-long v0, p2, v1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    const-string v3, "fragmentSize must be positive or C.LENGTH_UNSET."

    invoke-static {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(ZLjava/lang/Object;)V

    .line 99
    cmp-long v0, p2, v1

    if-eqz v0, :cond_2

    const-wide/32 v3, 0x200000

    cmp-long v0, p2, v3

    if-gez v0, :cond_2

    .line 100
    const-string v0, "CacheDataSink"

    const-string v3, "fragmentSize is below the minimum recommended value of 2097152. This may cause poor cache performance."

    invoke-static {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    :cond_2
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    .line 107
    cmp-long v0, p2, v1

    if-nez v0, :cond_3

    const-wide v0, 0x7fffffffffffffffL

    goto :goto_2

    :cond_3
    move-wide v0, p2

    :goto_2
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->fragmentSize:J

    .line 108
    iput p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->bufferSize:I

    .line 109
    return-void
.end method

.method private closeCurrentOutputStream()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 189
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->outputStream:Ljava/io/OutputStream;

    if-nez v0, :cond_0

    .line 190
    return-void

    .line 193
    :cond_0
    const/4 v0, 0x0

    .line 195
    .local v0, "success":Z
    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->outputStream:Ljava/io/OutputStream;

    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 196
    const/4 v0, 0x1

    .line 198
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->outputStream:Ljava/io/OutputStream;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 199
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->outputStream:Ljava/io/OutputStream;

    .line 200
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->file:Ljava/io/File;

    .line 201
    .local v2, "fileToCommit":Ljava/io/File;
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->file:Ljava/io/File;

    .line 202
    if-eqz v0, :cond_1

    .line 203
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->outputStreamBytesWritten:J

    invoke-interface {v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->commitFile(Ljava/io/File;J)V

    goto :goto_0

    .line 205
    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 207
    .end local v2    # "fileToCommit":Ljava/io/File;
    :goto_0
    nop

    .line 208
    return-void

    .line 198
    :catchall_0
    move-exception v2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->outputStream:Ljava/io/OutputStream;

    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 199
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->outputStream:Ljava/io/OutputStream;

    .line 200
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->file:Ljava/io/File;

    .line 201
    .local v3, "fileToCommit":Ljava/io/File;
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->file:Ljava/io/File;

    .line 202
    if-eqz v0, :cond_2

    .line 203
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->outputStreamBytesWritten:J

    invoke-interface {v1, v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->commitFile(Ljava/io/File;J)V

    goto :goto_1

    .line 205
    :cond_2
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 207
    .end local v3    # "fileToCommit":Ljava/io/File;
    :goto_1
    throw v2
.end method

.method private openNextOutputStream()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 167
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 168
    goto :goto_0

    .line 169
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->dataSpecBytesWritten:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->dataSpecFragmentSize:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    :goto_0
    move-wide v8, v2

    .line 170
    .local v8, "length":J
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->cache:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->key:Ljava/lang/String;

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-wide v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->dataSpecBytesWritten:J

    add-long v6, v0, v2

    .line 171
    invoke-interface/range {v4 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;->startFile(Ljava/lang/String;JJ)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->file:Ljava/io/File;

    .line 173
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->file:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 174
    .local v0, "underlyingFileOutputStream":Ljava/io/FileOutputStream;
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->bufferSize:I

    if-lez v1, :cond_2

    .line 175
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->bufferedOutputStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ReusableBufferedOutputStream;

    if-nez v1, :cond_1

    .line 176
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ReusableBufferedOutputStream;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->bufferSize:I

    invoke-direct {v1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ReusableBufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->bufferedOutputStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ReusableBufferedOutputStream;

    goto :goto_1

    .line 179
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->bufferedOutputStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ReusableBufferedOutputStream;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ReusableBufferedOutputStream;->reset(Ljava/io/OutputStream;)V

    .line 181
    :goto_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->bufferedOutputStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ReusableBufferedOutputStream;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->outputStream:Ljava/io/OutputStream;

    goto :goto_2

    .line 183
    :cond_2
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->outputStream:Ljava/io/OutputStream;

    .line 185
    :goto_2
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->outputStreamBytesWritten:J

    .line 186
    return-void
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink$CacheDataSinkException;
        }
    .end annotation

    .line 155
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    if-nez v0, :cond_0

    .line 156
    return-void

    .line 159
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->closeCurrentOutputStream()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 162
    nop

    .line 163
    return-void

    .line 160
    :catch_0
    move-exception v0

    .line 161
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink$CacheDataSinkException;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink$CacheDataSinkException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public open(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V
    .locals 4
    .param p1, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink$CacheDataSinkException;
        }
    .end annotation

    .line 113
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 114
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->isFlagSet(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 115
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 116
    return-void

    .line 118
    :cond_0
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 119
    nop

    .line 120
    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->isFlagSet(I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->fragmentSize:J

    goto :goto_0

    :cond_1
    const-wide v0, 0x7fffffffffffffffL

    :goto_0
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->dataSpecFragmentSize:J

    .line 121
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->dataSpecBytesWritten:J

    .line 123
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->openNextOutputStream()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 126
    nop

    .line 127
    return-void

    .line 124
    :catch_0
    move-exception v0

    .line 125
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink$CacheDataSinkException;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink$CacheDataSinkException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public write([BII)V
    .locals 7
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink$CacheDataSinkException;
        }
    .end annotation

    .line 131
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    if-nez v0, :cond_0

    .line 132
    return-void

    .line 135
    :cond_0
    const/4 v0, 0x0

    .line 136
    .local v0, "bytesWritten":I
    :goto_0
    if-ge v0, p3, :cond_2

    .line 137
    :try_start_0
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->outputStreamBytesWritten:J

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->dataSpecFragmentSize:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_1

    .line 138
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->closeCurrentOutputStream()V

    .line 139
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->openNextOutputStream()V

    .line 141
    :cond_1
    sub-int v1, p3, v0

    int-to-long v1, v1

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->dataSpecFragmentSize:J

    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->outputStreamBytesWritten:J

    sub-long/2addr v3, v5

    .line 142
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    .line 143
    .local v1, "bytesToWrite":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->outputStream:Ljava/io/OutputStream;

    add-int v3, p2, v0

    invoke-virtual {v2, p1, v3, v1}, Ljava/io/OutputStream;->write([BII)V

    .line 144
    add-int/2addr v0, v1

    .line 145
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->outputStreamBytesWritten:J

    int-to-long v4, v1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->outputStreamBytesWritten:J

    .line 146
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->dataSpecBytesWritten:J

    int-to-long v4, v1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink;->dataSpecBytesWritten:J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 147
    .end local v1    # "bytesToWrite":I
    goto :goto_0

    .line 148
    .end local v0    # "bytesWritten":I
    :catch_0
    move-exception v0

    .line 149
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink$CacheDataSinkException;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheDataSink$CacheDataSinkException;-><init>(Ljava/io/IOException;)V

    throw v1

    .line 150
    .end local v0    # "e":Ljava/io/IOException;
    :cond_2
    nop

    .line 151
    return-void
.end method
