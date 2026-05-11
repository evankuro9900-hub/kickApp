.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BaseDataSource;
.source "DataSchemeDataSource.java"


# static fields
.field public static final SCHEME_DATA:Ljava/lang/String; = "data"


# instance fields
.field private data:[B

.field private dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

.field private endPosition:I

.field private readPosition:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BaseDataSource;-><init>(Z)V

    .line 43
    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 104
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->data:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 105
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->data:[B

    .line 106
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->transferEnded()V

    .line 108
    :cond_0
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 109
    return-void
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    .line 99
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->uri:Landroid/net/Uri;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public open(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)J
    .locals 9
    .param p1, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->transferInitializing(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V

    .line 48
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 49
    iget-wide v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->position:J

    long-to-int v0, v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->readPosition:I

    .line 50
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->uri:Landroid/net/Uri;

    .line 51
    .local v0, "uri":Landroid/net/Uri;
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    .line 52
    .local v1, "scheme":Ljava/lang/String;
    const-string v2, "data"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 55
    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v2

    const-string v3, ","

    invoke-static {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 56
    .local v2, "uriParts":[Ljava/lang/String;
    array-length v3, v2

    const/4 v4, 0x2

    if-ne v3, v4, :cond_3

    .line 59
    const/4 v3, 0x1

    aget-object v3, v2, v3

    .line 60
    .local v3, "dataString":Ljava/lang/String;
    const/4 v4, 0x0

    aget-object v5, v2, v4

    const-string v6, ";base64"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 62
    :try_start_0
    invoke-static {v3, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v5

    iput-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->data:[B
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    goto :goto_0

    .line 63
    :catch_0
    move-exception v4

    .line 64
    .local v4, "e":Ljava/lang/IllegalArgumentException;
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Error while parsing Base64 encoded string: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v5

    .line 68
    .end local v4    # "e":Ljava/lang/IllegalArgumentException;
    :cond_0
    const-string v5, "US-ASCII"

    invoke-static {v3, v5}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getUtf8Bytes(Ljava/lang/String;)[B

    move-result-object v5

    iput-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->data:[B

    .line 70
    :goto_0
    nop

    .line 71
    iget-wide v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    const-wide/16 v7, -0x1

    cmp-long v5, v5, v7

    if-eqz v5, :cond_1

    iget-wide v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    long-to-int v5, v5

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->readPosition:I

    add-int/2addr v5, v6

    goto :goto_1

    :cond_1
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->data:[B

    array-length v5, v5

    :goto_1
    iput v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->endPosition:I

    .line 72
    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->endPosition:I

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->data:[B

    array-length v6, v6

    if-gt v5, v6, :cond_2

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->readPosition:I

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->endPosition:I

    if-gt v5, v6, :cond_2

    .line 76
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->transferStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V

    .line 77
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->endPosition:I

    int-to-long v4, v4

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->readPosition:I

    int-to-long v6, v6

    sub-long/2addr v4, v6

    return-wide v4

    .line 73
    :cond_2
    const/4 v5, 0x0

    iput-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->data:[B

    .line 74
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSourceException;

    invoke-direct {v5, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSourceException;-><init>(I)V

    throw v5

    .line 57
    .end local v3    # "dataString":Ljava/lang/String;
    :cond_3
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unexpected URI format: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 53
    .end local v2    # "uriParts":[Ljava/lang/String;
    :cond_4
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unsupported scheme: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public read([BII)I
    .locals 3
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "readLength"    # I

    .line 82
    if-nez p3, :cond_0

    .line 83
    const/4 v0, 0x0

    return v0

    .line 85
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->endPosition:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->readPosition:I

    sub-int/2addr v0, v1

    .line 86
    .local v0, "remainingBytes":I
    if-nez v0, :cond_1

    .line 87
    const/4 v1, -0x1

    return v1

    .line 89
    :cond_1
    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 90
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->data:[B

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->readPosition:I

    invoke-static {v1, v2, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 91
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->readPosition:I

    add-int/2addr v1, p3

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->readPosition:I

    .line 92
    invoke-virtual {p0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;->bytesTransferred(I)V

    .line 93
    return p3
.end method
