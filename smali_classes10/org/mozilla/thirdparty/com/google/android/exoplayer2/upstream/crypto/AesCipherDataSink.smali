.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesCipherDataSink;
.super Ljava/lang/Object;
.source "AesCipherDataSink.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;


# instance fields
.field private cipher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesFlushingCipher;

.field private final scratch:[B

.field private final secretKey:[B

.field private final wrappedDataSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;


# direct methods
.method public constructor <init>([BLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;)V
    .locals 1
    .param p1, "secretKey"    # [B
    .param p2, "wrappedDataSink"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;

    .line 46
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesCipherDataSink;-><init>([BLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;[B)V

    .line 47
    return-void
.end method

.method public constructor <init>([BLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;[B)V
    .locals 0
    .param p1, "secretKey"    # [B
    .param p2, "wrappedDataSink"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;
    .param p3, "scratch"    # [B

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesCipherDataSink;->wrappedDataSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;

    .line 63
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesCipherDataSink;->secretKey:[B

    .line 64
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesCipherDataSink;->scratch:[B

    .line 65
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesCipherDataSink;->cipher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesFlushingCipher;

    .line 97
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesCipherDataSink;->wrappedDataSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;->close()V

    .line 98
    return-void
.end method

.method public open(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V
    .locals 8
    .param p1, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesCipherDataSink;->wrappedDataSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;->open(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V

    .line 70
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->key:Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/CryptoUtil;->getFNV64Hash(Ljava/lang/String;)J

    move-result-wide v4

    .line 71
    .local v4, "nonce":J
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesFlushingCipher;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesCipherDataSink;->secretKey:[B

    iget-wide v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    const/4 v2, 0x1

    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesFlushingCipher;-><init>(I[BJJ)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesCipherDataSink;->cipher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesFlushingCipher;

    .line 73
    return-void
.end method

.method public write([BII)V
    .locals 9
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesCipherDataSink;->scratch:[B

    if-nez v0, :cond_0

    .line 79
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesCipherDataSink;->cipher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesFlushingCipher;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesFlushingCipher;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesFlushingCipher;->updateInPlace([BII)V

    .line 80
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesCipherDataSink;->wrappedDataSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;->write([BII)V

    move-object v4, p1

    goto :goto_1

    .line 83
    :cond_0
    const/4 v0, 0x0

    .line 84
    .local v0, "bytesProcessed":I
    :goto_0
    if-ge v0, p3, :cond_1

    .line 85
    sub-int v1, p3, v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesCipherDataSink;->scratch:[B

    array-length v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 86
    .local v6, "bytesToProcess":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesCipherDataSink;->cipher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesFlushingCipher;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesFlushingCipher;

    add-int v5, p2, v0

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesCipherDataSink;->scratch:[B

    .line 87
    const/4 v8, 0x0

    move-object v4, p1

    .end local p1    # "data":[B
    .local v4, "data":[B
    invoke-virtual/range {v3 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesFlushingCipher;->update([BII[BI)V

    .line 88
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesCipherDataSink;->wrappedDataSink:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/crypto/AesCipherDataSink;->scratch:[B

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSink;->write([BII)V

    .line 89
    add-int/2addr v0, v6

    .line 90
    .end local v6    # "bytesToProcess":I
    move-object p1, v4

    goto :goto_0

    .line 84
    .end local v4    # "data":[B
    .restart local p1    # "data":[B
    :cond_1
    move-object v4, p1

    .line 92
    .end local v0    # "bytesProcessed":I
    .end local p1    # "data":[B
    .restart local v4    # "data":[B
    :goto_1
    return-void
.end method
