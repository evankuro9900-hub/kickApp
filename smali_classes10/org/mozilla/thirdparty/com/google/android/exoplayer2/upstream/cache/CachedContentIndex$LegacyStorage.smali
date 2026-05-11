.class Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;
.super Ljava/lang/Object;
.source "CachedContentIndex.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$Storage;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LegacyStorage"
.end annotation


# static fields
.field private static final FLAG_ENCRYPTED_INDEX:I = 0x1

.field private static final VERSION:I = 0x2

.field private static final VERSION_METADATA_INTRODUCED:I = 0x2


# instance fields
.field private final atomicFile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;

.field private bufferedOutputStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ReusableBufferedOutputStream;

.field private changed:Z

.field private final cipher:Ljavax/crypto/Cipher;

.field private final encrypt:Z

.field private final random:Ljava/util/Random;

.field private final secretKeySpec:Ljavax/crypto/spec/SecretKeySpec;


# direct methods
.method public constructor <init>(Ljava/io/File;[BZ)V
    .locals 4
    .param p1, "file"    # Ljava/io/File;
    .param p2, "secretKey"    # [B
    .param p3, "encrypt"    # Z

    .line 501
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 502
    const/4 v0, 0x0

    .line 503
    .local v0, "cipher":Ljavax/crypto/Cipher;
    const/4 v1, 0x0

    .line 504
    .local v1, "secretKeySpec":Ljavax/crypto/spec/SecretKeySpec;
    if-eqz p2, :cond_1

    .line 505
    array-length v2, p2

    const/16 v3, 0x10

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 507
    :try_start_0
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->access$000()Ljavax/crypto/Cipher;

    move-result-object v2

    move-object v0, v2

    .line 508
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    const-string v3, "AES"

    invoke-direct {v2, p2, v3}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljavax/crypto/NoSuchPaddingException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v2

    .line 511
    goto :goto_2

    .line 509
    :catch_0
    move-exception v2

    goto :goto_1

    :catch_1
    move-exception v2

    .line 510
    .local v2, "e":Ljava/security/GeneralSecurityException;
    :goto_1
    new-instance v3, Ljava/lang/IllegalStateException;

    invoke-direct {v3, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v3

    .line 513
    .end local v2    # "e":Ljava/security/GeneralSecurityException;
    :cond_1
    xor-int/lit8 v2, p3, 0x1

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 515
    :goto_2
    iput-boolean p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->encrypt:Z

    .line 516
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->cipher:Ljavax/crypto/Cipher;

    .line 517
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->secretKeySpec:Ljavax/crypto/spec/SecretKeySpec;

    .line 518
    if-eqz p3, :cond_2

    new-instance v2, Ljava/util/Random;

    invoke-direct {v2}, Ljava/util/Random;-><init>()V

    goto :goto_3

    :cond_2
    const/4 v2, 0x0

    :goto_3
    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->random:Ljava/util/Random;

    .line 519
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;

    invoke-direct {v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;-><init>(Ljava/io/File;)V

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->atomicFile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;

    .line 520
    return-void
.end method

.method private hashCachedContent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;I)I
    .locals 6
    .param p1, "cachedContent"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    .param p2, "version"    # I

    .line 678
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->id:I

    .line 679
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->key:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    .line 680
    .end local v0    # "result":I
    .local v1, "result":I
    const/4 v0, 0x2

    if-ge p2, v0, :cond_0

    .line 681
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->getMetadata()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadata;->getContentLength(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadata;)J

    move-result-wide v2

    .line 682
    .local v2, "length":J
    mul-int/lit8 v0, v1, 0x1f

    const/16 v4, 0x20

    ushr-long v4, v2, v4

    xor-long/2addr v4, v2

    long-to-int v4, v4

    add-int/2addr v0, v4

    .line 683
    .end local v1    # "result":I
    .end local v2    # "length":J
    .restart local v0    # "result":I
    goto :goto_0

    .line 684
    .end local v0    # "result":I
    .restart local v1    # "result":I
    :cond_0
    mul-int/lit8 v0, v1, 0x1f

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->getMetadata()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    move-result-object v2

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    .line 686
    .end local v1    # "result":I
    .restart local v0    # "result":I
    :goto_0
    return v0
.end method

.method private readCachedContent(ILjava/io/DataInputStream;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    .locals 6
    .param p1, "version"    # I
    .param p2, "input"    # Ljava/io/DataInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 697
    invoke-virtual {p2}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    .line 698
    .local v0, "id":I
    invoke-virtual {p2}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v1

    .line 700
    .local v1, "key":Ljava/lang/String;
    const/4 v2, 0x2

    if-ge p1, v2, :cond_0

    .line 701
    invoke-virtual {p2}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v2

    .line 702
    .local v2, "length":J
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;

    invoke-direct {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;-><init>()V

    .line 703
    .local v4, "mutations":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;
    invoke-static {v4, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;->setContentLength(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;

    .line 704
    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    invoke-virtual {v5, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;->copyWithMutationsApplied(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    move-result-object v2

    .line 705
    .end local v4    # "mutations":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;
    .local v2, "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;
    goto :goto_0

    .line 706
    .end local v2    # "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;
    :cond_0
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->access$100(Ljava/io/DataInputStream;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    move-result-object v2

    .line 708
    .restart local v2    # "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;
    :goto_0
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;

    invoke-direct {v3, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;-><init>(ILjava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;)V

    return-object v3
.end method

.method private readFile(Ljava/util/HashMap;Landroid/util/SparseArray;)Z
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;",
            ">;",
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 574
    .local p1, "content":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;>;"
    .local p2, "idToKey":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->atomicFile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;->exists()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 575
    return v1

    .line 578
    :cond_0
    const/4 v0, 0x0

    .line 580
    .local v0, "input":Ljava/io/DataInputStream;
    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/io/BufferedInputStream;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->atomicFile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;->openRead()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 581
    .local v3, "inputStream":Ljava/io/InputStream;
    new-instance v4, Ljava/io/DataInputStream;

    invoke-direct {v4, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v0, v4

    .line 582
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    .line 583
    .local v4, "version":I
    if-ltz v4, :cond_9

    const/4 v5, 0x2

    if-le v4, v5, :cond_1

    goto/16 :goto_5

    .line 587
    :cond_1
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v6

    .line 588
    .local v6, "flags":I
    and-int/lit8 v7, v6, 0x1

    if-eqz v7, :cond_3

    .line 589
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->cipher:Ljavax/crypto/Cipher;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v7, :cond_2

    .line 590
    nop

    .line 621
    nop

    .line 622
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 590
    return v2

    .line 592
    :cond_2
    const/16 v7, 0x10

    :try_start_1
    new-array v7, v7, [B

    .line 593
    .local v7, "initializationVector":[B
    invoke-virtual {v0, v7}, Ljava/io/DataInputStream;->readFully([B)V

    .line 594
    new-instance v8, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {v8, v7}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 596
    .local v8, "ivParameterSpec":Ljavax/crypto/spec/IvParameterSpec;
    :try_start_2
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->cipher:Ljavax/crypto/Cipher;

    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->secretKeySpec:Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {v9, v5, v10, v8}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V
    :try_end_2
    .catch Ljava/security/InvalidKeyException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 599
    nop

    .line 600
    :try_start_3
    new-instance v5, Ljava/io/DataInputStream;

    new-instance v9, Ljavax/crypto/CipherInputStream;

    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->cipher:Ljavax/crypto/Cipher;

    invoke-direct {v9, v3, v10}, Ljavax/crypto/CipherInputStream;-><init>(Ljava/io/InputStream;Ljavax/crypto/Cipher;)V

    invoke-direct {v5, v9}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 601
    .end local v0    # "input":Ljava/io/DataInputStream;
    .end local v7    # "initializationVector":[B
    .end local v8    # "ivParameterSpec":Ljavax/crypto/spec/IvParameterSpec;
    .local v5, "input":Ljava/io/DataInputStream;
    move-object v0, v5

    goto :goto_1

    .line 597
    .end local v5    # "input":Ljava/io/DataInputStream;
    .restart local v0    # "input":Ljava/io/DataInputStream;
    .restart local v7    # "initializationVector":[B
    .restart local v8    # "ivParameterSpec":Ljavax/crypto/spec/IvParameterSpec;
    :catch_0
    move-exception v1

    goto :goto_0

    :catch_1
    move-exception v1

    .line 598
    .local v1, "e":Ljava/security/GeneralSecurityException;
    :goto_0
    new-instance v5, Ljava/lang/IllegalStateException;

    invoke-direct {v5, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    .end local v0    # "input":Ljava/io/DataInputStream;
    .end local p1    # "content":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;>;"
    .end local p2    # "idToKey":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    throw v5

    .line 601
    .end local v1    # "e":Ljava/security/GeneralSecurityException;
    .end local v7    # "initializationVector":[B
    .end local v8    # "ivParameterSpec":Ljavax/crypto/spec/IvParameterSpec;
    .restart local v0    # "input":Ljava/io/DataInputStream;
    .restart local p1    # "content":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;>;"
    .restart local p2    # "idToKey":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    :cond_3
    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->encrypt:Z

    if-eqz v5, :cond_4

    .line 602
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->changed:Z

    .line 605
    :cond_4
    :goto_1
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    .line 606
    .local v5, "count":I
    const/4 v7, 0x0

    .line 607
    .local v7, "hashCode":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_2
    if-ge v8, v5, :cond_5

    .line 608
    invoke-direct {p0, v4, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->readCachedContent(ILjava/io/DataInputStream;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;

    move-result-object v9

    .line 609
    .local v9, "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    iget-object v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->key:Ljava/lang/String;

    invoke-virtual {p1, v10, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 610
    iget v10, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->id:I

    iget-object v11, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->key:Ljava/lang/String;

    invoke-virtual {p2, v10, v11}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 611
    invoke-direct {p0, v9, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->hashCachedContent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;I)I

    move-result v10

    add-int/2addr v7, v10

    .line 607
    .end local v9    # "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 613
    .end local v8    # "i":I
    :cond_5
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v8

    .line 614
    .local v8, "fileHashCode":I
    invoke-virtual {v0}, Ljava/io/DataInputStream;->read()I

    move-result v9
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const/4 v10, -0x1

    if-ne v9, v10, :cond_6

    move v9, v1

    goto :goto_3

    :cond_6
    move v9, v2

    .line 615
    .local v9, "isEOF":Z
    :goto_3
    if-ne v8, v7, :cond_8

    if-nez v9, :cond_7

    goto :goto_4

    .line 621
    .end local v3    # "inputStream":Ljava/io/InputStream;
    .end local v4    # "version":I
    .end local v5    # "count":I
    .end local v6    # "flags":I
    .end local v7    # "hashCode":I
    .end local v8    # "fileHashCode":I
    .end local v9    # "isEOF":Z
    :cond_7
    nop

    .line 622
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 625
    return v1

    .line 616
    .restart local v3    # "inputStream":Ljava/io/InputStream;
    .restart local v4    # "version":I
    .restart local v5    # "count":I
    .restart local v6    # "flags":I
    .restart local v7    # "hashCode":I
    .restart local v8    # "fileHashCode":I
    .restart local v9    # "isEOF":Z
    :cond_8
    :goto_4
    nop

    .line 621
    nop

    .line 622
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 616
    return v2

    .line 584
    .end local v5    # "count":I
    .end local v6    # "flags":I
    .end local v7    # "hashCode":I
    .end local v8    # "fileHashCode":I
    .end local v9    # "isEOF":Z
    :cond_9
    :goto_5
    nop

    .line 621
    nop

    .line 622
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 584
    return v2

    .line 621
    .end local v3    # "inputStream":Ljava/io/InputStream;
    .end local v4    # "version":I
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_a

    .line 622
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 624
    :cond_a
    throw v1

    .line 618
    :catch_2
    move-exception v1

    .line 619
    .local v1, "e":Ljava/io/IOException;
    nop

    .line 621
    if-eqz v0, :cond_b

    .line 622
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 619
    :cond_b
    return v2
.end method

.method private writeCachedContent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;Ljava/io/DataOutputStream;)V
    .locals 1
    .param p1, "cachedContent"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    .param p2, "output"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 719
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->id:I

    invoke-virtual {p2, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 720
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->key:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 721
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->getMetadata()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    move-result-object v0

    invoke-static {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;Ljava/io/DataOutputStream;)V

    .line 722
    return-void
.end method

.method private writeFile(Ljava/util/HashMap;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 629
    .local p1, "content":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;>;"
    const/4 v0, 0x0

    .line 631
    .local v0, "output":Ljava/io/DataOutputStream;
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->atomicFile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;->startWrite()Ljava/io/OutputStream;

    move-result-object v1

    .line 632
    .local v1, "outputStream":Ljava/io/OutputStream;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->bufferedOutputStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ReusableBufferedOutputStream;

    if-nez v2, :cond_0

    .line 633
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ReusableBufferedOutputStream;

    invoke-direct {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ReusableBufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->bufferedOutputStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ReusableBufferedOutputStream;

    goto :goto_0

    .line 635
    :cond_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->bufferedOutputStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ReusableBufferedOutputStream;

    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ReusableBufferedOutputStream;->reset(Ljava/io/OutputStream;)V

    .line 637
    :goto_0
    new-instance v2, Ljava/io/DataOutputStream;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->bufferedOutputStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ReusableBufferedOutputStream;

    invoke-direct {v2, v3}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    move-object v0, v2

    .line 638
    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 640
    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->encrypt:Z

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    move v3, v4

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    .line 641
    .local v3, "flags":I
    :goto_1
    invoke-virtual {v0, v3}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 643
    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->encrypt:Z

    if-eqz v5, :cond_2

    .line 644
    const/16 v5, 0x10

    new-array v5, v5, [B

    .line 645
    .local v5, "initializationVector":[B
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->random:Ljava/util/Random;

    invoke-virtual {v6, v5}, Ljava/util/Random;->nextBytes([B)V

    .line 646
    invoke-virtual {v0, v5}, Ljava/io/DataOutputStream;->write([B)V

    .line 647
    new-instance v6, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {v6, v5}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 649
    .local v6, "ivParameterSpec":Ljavax/crypto/spec/IvParameterSpec;
    :try_start_1
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->cipher:Ljavax/crypto/Cipher;

    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->secretKeySpec:Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {v7, v4, v8, v6}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V
    :try_end_1
    .catch Ljava/security/InvalidKeyException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 652
    nop

    .line 653
    :try_start_2
    invoke-virtual {v0}, Ljava/io/DataOutputStream;->flush()V

    .line 654
    new-instance v4, Ljava/io/DataOutputStream;

    new-instance v7, Ljavax/crypto/CipherOutputStream;

    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->bufferedOutputStream:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ReusableBufferedOutputStream;

    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->cipher:Ljavax/crypto/Cipher;

    invoke-direct {v7, v8, v9}, Ljavax/crypto/CipherOutputStream;-><init>(Ljava/io/OutputStream;Ljavax/crypto/Cipher;)V

    invoke-direct {v4, v7}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    move-object v0, v4

    .end local v0    # "output":Ljava/io/DataOutputStream;
    .local v4, "output":Ljava/io/DataOutputStream;
    goto :goto_3

    .line 650
    .end local v4    # "output":Ljava/io/DataOutputStream;
    .restart local v0    # "output":Ljava/io/DataOutputStream;
    :catch_0
    move-exception v2

    goto :goto_2

    :catch_1
    move-exception v2

    .line 651
    .local v2, "e":Ljava/security/GeneralSecurityException;
    :goto_2
    new-instance v4, Ljava/lang/IllegalStateException;

    invoke-direct {v4, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    .end local v0    # "output":Ljava/io/DataOutputStream;
    .end local p1    # "content":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;>;"
    throw v4

    .line 657
    .end local v2    # "e":Ljava/security/GeneralSecurityException;
    .end local v5    # "initializationVector":[B
    .end local v6    # "ivParameterSpec":Ljavax/crypto/spec/IvParameterSpec;
    .restart local v0    # "output":Ljava/io/DataOutputStream;
    .restart local p1    # "content":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;>;"
    :cond_2
    :goto_3
    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 658
    const/4 v4, 0x0

    .line 659
    .local v4, "hashCode":I
    invoke-virtual {p1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;

    .line 660
    .local v6, "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    invoke-direct {p0, v6, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->writeCachedContent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;Ljava/io/DataOutputStream;)V

    .line 661
    invoke-direct {p0, v6, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->hashCachedContent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;I)I

    move-result v7

    add-int/2addr v4, v7

    .line 662
    .end local v6    # "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    goto :goto_4

    .line 663
    :cond_3
    invoke-virtual {v0, v4}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 664
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->atomicFile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;

    invoke-virtual {v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;->endWrite(Ljava/io/OutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 667
    const/4 v0, 0x0

    .line 669
    .end local v1    # "outputStream":Ljava/io/OutputStream;
    .end local v3    # "flags":I
    .end local v4    # "hashCode":I
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 670
    nop

    .line 671
    return-void

    .line 669
    :catchall_0
    move-exception v1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 670
    throw v1
.end method


# virtual methods
.method public delete()V
    .locals 1

    .line 534
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->atomicFile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;->delete()V

    .line 535
    return-void
.end method

.method public exists()Z
    .locals 1

    .line 529
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->atomicFile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;->exists()Z

    move-result v0

    return v0
.end method

.method public initialize(J)V
    .locals 0
    .param p1, "uid"    # J

    .line 525
    return-void
.end method

.method public load(Ljava/util/HashMap;Landroid/util/SparseArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;",
            ">;",
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 540
    .local p1, "content":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;>;"
    .local p2, "idToKey":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->changed:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 541
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->readFile(Ljava/util/HashMap;Landroid/util/SparseArray;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 542
    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 543
    invoke-virtual {p2}, Landroid/util/SparseArray;->clear()V

    .line 544
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->atomicFile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/AtomicFile;->delete()V

    .line 546
    :cond_0
    return-void
.end method

.method public onRemove(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;Z)V
    .locals 1
    .param p1, "cachedContent"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    .param p2, "neverStored"    # Z

    .line 569
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->changed:Z

    .line 570
    return-void
.end method

.method public onUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;)V
    .locals 1
    .param p1, "cachedContent"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;

    .line 564
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->changed:Z

    .line 565
    return-void
.end method

.method public storeFully(Ljava/util/HashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 550
    .local p1, "content":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;>;"
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->writeFile(Ljava/util/HashMap;)V

    .line 551
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->changed:Z

    .line 552
    return-void
.end method

.method public storeIncremental(Ljava/util/HashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 556
    .local p1, "content":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;>;"
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->changed:Z

    if-nez v0, :cond_0

    .line 557
    return-void

    .line 559
    :cond_0
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex$LegacyStorage;->storeFully(Ljava/util/HashMap;)V

    .line 560
    return-void
.end method
