.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ActionFile;
.super Ljava/lang/Object;
.source "ActionFile.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final VERSION:I


# instance fields
.field private final atomicFile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 1
    .param p1, "actionFile"    # Ljava/io/File;

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ActionFile;->atomicFile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;

    .line 48
    return-void
.end method

.method private static generateDownloadId(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "uri"    # Landroid/net/Uri;
    .param p1, "customCacheKey"    # Ljava/lang/String;

    .line 162
    if-eqz p1, :cond_0

    move-object v0, p1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private static readDownloadRequest(Ljava/io/DataInputStream;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .locals 13
    .param p0, "input"    # Ljava/io/DataInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 95
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v2

    .line 96
    .local v2, "type":Ljava/lang/String;
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v7

    .line 98
    .local v7, "version":I
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 99
    .local v3, "uri":Landroid/net/Uri;
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readBoolean()Z

    move-result v8

    .line 101
    .local v8, "isRemoveAction":Z
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v9

    .line 103
    .local v9, "dataLength":I
    if-eqz v9, :cond_0

    .line 104
    new-array v0, v9, [B

    .line 105
    .local v0, "data":[B
    invoke-virtual {p0, v0}, Ljava/io/DataInputStream;->readFully([B)V

    move-object v6, v0

    goto :goto_0

    .line 107
    .end local v0    # "data":[B
    :cond_0
    const/4 v0, 0x0

    move-object v6, v0

    .line 111
    .local v6, "data":[B
    :goto_0
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez v7, :cond_1

    const-string v4, "progressive"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    move v4, v1

    goto :goto_1

    :cond_1
    move v4, v0

    :goto_1
    move v10, v4

    .line 112
    .local v10, "isLegacyProgressive":Z
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 113
    .local v4, "keys":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;>;"
    if-nez v10, :cond_2

    .line 114
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    .line 115
    .local v5, "keyCount":I
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_2
    if-ge v11, v5, :cond_2

    .line 116
    invoke-static {v2, v7, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ActionFile;->readKey(Ljava/lang/String;ILjava/io/DataInputStream;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;

    move-result-object v12

    invoke-interface {v4, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 121
    .end local v5    # "keyCount":I
    .end local v11    # "i":I
    :cond_2
    const/4 v5, 0x2

    if-ge v7, v5, :cond_4

    .line 123
    const-string v5, "dash"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 124
    const-string v5, "hls"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 125
    const-string/jumbo v5, "ss"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    :cond_3
    move v0, v1

    goto :goto_3

    :cond_4
    nop

    :goto_3
    move v11, v0

    .line 126
    .local v11, "isLegacySegmented":Z
    const/4 v0, 0x0

    .line 127
    .local v0, "customCacheKey":Ljava/lang/String;
    if-nez v11, :cond_6

    .line 128
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readBoolean()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p0}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_5
    const/4 v1, 0x0

    :goto_4
    move-object v0, v1

    move-object v5, v0

    goto :goto_5

    .line 127
    :cond_6
    move-object v5, v0

    .line 132
    .end local v0    # "customCacheKey":Ljava/lang/String;
    .local v5, "customCacheKey":Ljava/lang/String;
    :goto_5
    const/4 v0, 0x3

    if-ge v7, v0, :cond_7

    invoke-static {v3, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ActionFile;->generateDownloadId(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_7
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    :goto_6
    move-object v1, v0

    .line 134
    .local v1, "id":Ljava/lang/String;
    if-nez v8, :cond_8

    .line 138
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/util/List;Ljava/lang/String;[B)V

    return-object v0

    .line 136
    :cond_8
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest$UnsupportedRequestException;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest$UnsupportedRequestException;-><init>()V

    throw v0
.end method

.method private static readKey(Ljava/lang/String;ILjava/io/DataInputStream;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;
    .locals 4
    .param p0, "type"    # Ljava/lang/String;
    .param p1, "version"    # I
    .param p2, "input"    # Ljava/io/DataInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 148
    const-string v0, "hls"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string/jumbo v0, "ss"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    if-nez p1, :cond_1

    .line 150
    const/4 v0, 0x0

    .line 151
    .local v0, "periodIndex":I
    invoke-virtual {p2}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    .line 152
    .local v1, "groupIndex":I
    invoke-virtual {p2}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    .local v2, "trackIndex":I
    goto :goto_0

    .line 154
    .end local v0    # "periodIndex":I
    .end local v1    # "groupIndex":I
    .end local v2    # "trackIndex":I
    :cond_1
    invoke-virtual {p2}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    .line 155
    .restart local v0    # "periodIndex":I
    invoke-virtual {p2}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    .line 156
    .restart local v1    # "groupIndex":I
    invoke-virtual {p2}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    .line 158
    .restart local v2    # "trackIndex":I
    :goto_0
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;

    invoke-direct {v3, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/StreamKey;-><init>(III)V

    return-object v3
.end method


# virtual methods
.method public delete()V
    .locals 1

    .line 57
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ActionFile;->atomicFile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;->delete()V

    .line 58
    return-void
.end method

.method public exists()Z
    .locals 1

    .line 52
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ActionFile;->atomicFile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;->exists()Z

    move-result v0

    return v0
.end method

.method public load()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ActionFile;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 69
    new-array v0, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    return-object v0

    .line 71
    :cond_0
    const/4 v0, 0x0

    .line 73
    .local v0, "inputStream":Ljava/io/InputStream;
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ActionFile;->atomicFile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;->openRead()Ljava/io/InputStream;

    move-result-object v2

    move-object v0, v2

    .line 74
    new-instance v2, Ljava/io/DataInputStream;

    invoke-direct {v2, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 75
    .local v2, "dataInputStream":Ljava/io/DataInputStream;
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 76
    .local v3, "version":I
    if-gtz v3, :cond_2

    .line 79
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    .line 80
    .local v4, "actionCount":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    .local v5, "actions":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;>;"
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    if-ge v6, v4, :cond_1

    .line 83
    :try_start_1
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ActionFile;->readDownloadRequest(Ljava/io/DataInputStream;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest$UnsupportedRequestException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 86
    goto :goto_1

    .line 84
    :catch_0
    move-exception v7

    .line 81
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 88
    .end local v6    # "i":I
    :cond_1
    :try_start_2
    new-array v1, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 90
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 88
    return-object v1

    .line 77
    .end local v4    # "actionCount":I
    .end local v5    # "actions":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;>;"
    :cond_2
    :try_start_3
    new-instance v1, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unsupported action file version: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "inputStream":Ljava/io/InputStream;
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 90
    .end local v2    # "dataInputStream":Ljava/io/DataInputStream;
    .end local v3    # "version":I
    .restart local v0    # "inputStream":Ljava/io/InputStream;
    :catchall_0
    move-exception v1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 91
    throw v1
.end method
