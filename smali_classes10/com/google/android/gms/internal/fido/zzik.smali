.class public final Lcom/google/android/gms/internal/fido/zzik;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field private final zza:Ljava/io/InputStream;

.field private zzb:Lcom/google/android/gms/internal/fido/zzij;

.field private final zzc:[B

.field private final zzd:Lcom/google/android/gms/internal/fido/zzil;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x8

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zzc:[B

    invoke-static {}, Lcom/google/android/gms/internal/fido/zzil;->zza()Lcom/google/android/gms/internal/fido/zzil;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zzd:Lcom/google/android/gms/internal/fido/zzil;

    iput-object p1, p0, Lcom/google/android/gms/internal/fido/zzik;->zza:Ljava/io/InputStream;

    return-void
.end method

.method private final zzh()J
    .locals 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/fido/zzij;->zza()B

    move-result v1

    .line 2
    iget-object v2, v0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    .line 1
    const/4 v3, 0x0

    const/16 v4, 0x18

    if-ge v1, v4, :cond_0

    .line 2
    invoke-virtual {v2}, Lcom/google/android/gms/internal/fido/zzij;->zza()B

    move-result v1

    int-to-long v1, v1

    iput-object v3, v0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    return-wide v1

    :cond_0
    nop

    .line 3
    invoke-virtual {v2}, Lcom/google/android/gms/internal/fido/zzij;->zza()B

    move-result v1

    const-wide/16 v5, 0xff

    if-ne v1, v4, :cond_2

    iget-object v1, v0, Lcom/google/android/gms/internal/fido/zzik;->zza:Ljava/io/InputStream;

    .line 4
    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 5
    iput-object v3, v0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    int-to-long v1, v1

    and-long/2addr v1, v5

    return-wide v1

    :cond_1
    new-instance v1, Ljava/io/EOFException;

    invoke-direct {v1}, Ljava/io/EOFException;-><init>()V

    throw v1

    :cond_2
    iget-object v1, v0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    .line 6
    invoke-virtual {v1}, Lcom/google/android/gms/internal/fido/zzij;->zza()B

    move-result v1

    const/16 v2, 0x19

    const/4 v3, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/16 v9, 0x8

    if-ne v1, v2, :cond_3

    iget-object v1, v0, Lcom/google/android/gms/internal/fido/zzik;->zzc:[B

    .line 7
    invoke-direct {v0, v1, v8}, Lcom/google/android/gms/internal/fido/zzik;->zzk([BI)V

    iget-object v1, v0, Lcom/google/android/gms/internal/fido/zzik;->zzc:[B

    aget-byte v2, v1, v7

    int-to-long v7, v2

    aget-byte v1, v1, v3

    int-to-long v1, v1

    and-long v3, v7, v5

    shl-long/2addr v3, v9

    and-long/2addr v1, v5

    or-long/2addr v1, v3

    return-wide v1

    :cond_3
    iget-object v1, v0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    .line 8
    invoke-virtual {v1}, Lcom/google/android/gms/internal/fido/zzij;->zza()B

    move-result v1

    const/16 v2, 0x1a

    const/16 v10, 0x10

    const/4 v11, 0x3

    const/4 v12, 0x4

    if-ne v1, v2, :cond_4

    iget-object v1, v0, Lcom/google/android/gms/internal/fido/zzik;->zzc:[B

    .line 9
    invoke-direct {v0, v1, v12}, Lcom/google/android/gms/internal/fido/zzik;->zzk([BI)V

    iget-object v1, v0, Lcom/google/android/gms/internal/fido/zzik;->zzc:[B

    aget-byte v2, v1, v7

    int-to-long v12, v2

    aget-byte v2, v1, v3

    int-to-long v2, v2

    aget-byte v7, v1, v8

    int-to-long v7, v7

    aget-byte v1, v1, v11

    int-to-long v14, v1

    and-long v11, v12, v5

    shl-long/2addr v11, v4

    and-long v1, v2, v5

    and-long v3, v7, v5

    shl-long/2addr v1, v10

    or-long/2addr v1, v11

    shl-long/2addr v3, v9

    or-long/2addr v1, v3

    and-long v3, v14, v5

    or-long/2addr v1, v3

    return-wide v1

    :cond_4
    iget-object v1, v0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    .line 10
    invoke-virtual {v1}, Lcom/google/android/gms/internal/fido/zzij;->zza()B

    move-result v1

    const/16 v2, 0x1b

    if-ne v1, v2, :cond_5

    .line 13
    iget-object v1, v0, Lcom/google/android/gms/internal/fido/zzik;->zzc:[B

    .line 11
    invoke-direct {v0, v1, v9}, Lcom/google/android/gms/internal/fido/zzik;->zzk([BI)V

    iget-object v1, v0, Lcom/google/android/gms/internal/fido/zzik;->zzc:[B

    aget-byte v2, v1, v7

    int-to-long v13, v2

    aget-byte v2, v1, v3

    int-to-long v2, v2

    aget-byte v7, v1, v8

    int-to-long v7, v7

    aget-byte v11, v1, v11

    move v15, v4

    move-wide/from16 v16, v5

    int-to-long v4, v11

    aget-byte v6, v1, v12

    int-to-long v11, v6

    const/4 v6, 0x5

    aget-byte v6, v1, v6

    move/from16 v19, v9

    move/from16 v18, v10

    int-to-long v9, v6

    const/4 v6, 0x6

    aget-byte v6, v1, v6

    move-object/from16 v20, v1

    move-wide/from16 v21, v2

    int-to-long v1, v6

    const/4 v3, 0x7

    aget-byte v3, v20, v3

    move-wide/from16 v23, v1

    int-to-long v1, v3

    and-long v11, v11, v16

    shl-long/2addr v11, v15

    and-long v13, v13, v16

    and-long v20, v21, v16

    and-long v6, v7, v16

    and-long v3, v4, v16

    and-long v8, v9, v16

    and-long v22, v23, v16

    const/16 v5, 0x38

    shl-long/2addr v13, v5

    const/16 v5, 0x30

    shl-long v20, v20, v5

    or-long v13, v13, v20

    const/16 v5, 0x28

    shl-long v5, v6, v5

    or-long/2addr v5, v13

    const/16 v7, 0x20

    shl-long/2addr v3, v7

    or-long/2addr v3, v5

    or-long/2addr v3, v11

    shl-long v5, v8, v18

    or-long/2addr v3, v5

    shl-long v5, v22, v19

    or-long/2addr v3, v5

    and-long v1, v1, v16

    or-long/2addr v1, v3

    return-wide v1

    .line 10
    :cond_5
    new-instance v1, Ljava/io/IOException;

    iget-object v2, v0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    .line 12
    invoke-virtual {v2}, Lcom/google/android/gms/internal/fido/zzij;->zza()B

    move-result v2

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    iget-object v3, v0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/fido/zzij;->zzc()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 13
    const-string v3, "invalid additional information %s for major type %s"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private final zzi()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fido/zzik;->zzd()Lcom/google/android/gms/internal/fido/zzij;

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzij;->zza()B

    move-result v0

    const/16 v1, 0x1f

    if-eq v0, v1, :cond_0

    .line 4
    return-void

    .line 2
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v1, p0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    .line 3
    invoke-virtual {v1}, Lcom/google/android/gms/internal/fido/zzij;->zza()B

    move-result v1

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 4
    const-string v2, "expected definite length but found %s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final zzj(B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fido/zzik;->zzd()Lcom/google/android/gms/internal/fido/zzij;

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzij;->zzb()B

    move-result v0

    if-ne v0, p1, :cond_0

    .line 4
    return-void

    .line 2
    :cond_0
    shr-int/lit8 p1, p1, 0x5

    new-instance v0, Ljava/lang/IllegalStateException;

    and-int/lit8 p1, p1, 0x7

    .line 3
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v1, p0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/fido/zzij;->zzc()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p1, v1}, [Ljava/lang/Object;

    move-result-object p1

    .line 4
    const-string v1, "expected major type %s but found %s"

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final zzk([BI)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    const/4 v0, 0x0

    :goto_0
    if-eq v0, p2, :cond_1

    iget-object v1, p0, Lcom/google/android/gms/internal/fido/zzik;->zza:Ljava/io/InputStream;

    sub-int v2, p2, v0

    invoke-virtual {v1, p1, v0, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 2
    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_1
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    return-void
.end method

.method private final zzl()[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/fido/zzik;->zzi()V

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/fido/zzik;->zzh()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_1

    const-wide/32 v2, 0x7fffffff

    cmp-long v2, v0, v2

    if-gtz v2, :cond_1

    .line 4
    iget-object v2, p0, Lcom/google/android/gms/internal/fido/zzik;->zza:Ljava/io/InputStream;

    .line 5
    invoke-virtual {v2}, Ljava/io/InputStream;->available()I

    move-result v2

    int-to-long v2, v2

    cmp-long v2, v2, v0

    if-ltz v2, :cond_0

    .line 6
    long-to-int v0, v0

    new-array v1, v0, [B

    .line 7
    invoke-direct {p0, v1, v0}, Lcom/google/android/gms/internal/fido/zzik;->zzk([BI)V

    return-object v1

    .line 6
    :cond_0
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    .line 2
    :cond_1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 3
    const v1, 0x7fffffff

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 4
    const-string/jumbo v2, "the maximum supported byte/text string length is %s bytes"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zza:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zzd:Lcom/google/android/gms/internal/fido/zzil;

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzil;->zzb()V

    return-void
.end method

.method public final zza()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    const/16 v0, -0x80

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/fido/zzik;->zzj(B)V

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/fido/zzik;->zzi()V

    .line 3
    invoke-direct {p0}, Lcom/google/android/gms/internal/fido/zzik;->zzh()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_1

    .line 4
    if-lez v2, :cond_0

    iget-object v2, p0, Lcom/google/android/gms/internal/fido/zzik;->zzd:Lcom/google/android/gms/internal/fido/zzil;

    .line 5
    invoke-virtual {v2, v0, v1}, Lcom/google/android/gms/internal/fido/zzil;->zzg(J)V

    :cond_0
    return-wide v0

    .line 3
    :cond_1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 4
    const-wide v1, 0x7fffffffffffffffL

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string/jumbo v2, "the maximum supported array length is %s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final zzb()J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fido/zzik;->zzd()Lcom/google/android/gms/internal/fido/zzij;

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzij;->zzb()B

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    .line 3
    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzij;->zzb()B

    move-result v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_3

    .line 6
    const/4 v0, 0x0

    .line 4
    :goto_0
    invoke-direct {p0}, Lcom/google/android/gms/internal/fido/zzik;->zzh()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-ltz v3, :cond_2

    .line 5
    if-eqz v0, :cond_1

    return-wide v1

    :cond_1
    not-long v0, v1

    return-wide v0

    .line 4
    :cond_2
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 5
    const-wide v1, 0x7fffffffffffffffL

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string/jumbo v2, "the maximum supported unsigned/negative integer is %s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v1, p0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    .line 6
    invoke-virtual {v1}, Lcom/google/android/gms/internal/fido/zzij;->zzc()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "expected major type 0 or 1 but found %s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final zzc()J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    const/16 v0, -0x60

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/fido/zzik;->zzj(B)V

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/fido/zzik;->zzi()V

    .line 3
    invoke-direct {p0}, Lcom/google/android/gms/internal/fido/zzik;->zzh()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_1

    const-wide v3, 0x3fffffffffffffffL    # 1.9999999999999998

    cmp-long v3, v0, v3

    if-gtz v3, :cond_1

    .line 4
    if-lez v2, :cond_0

    iget-object v2, p0, Lcom/google/android/gms/internal/fido/zzik;->zzd:Lcom/google/android/gms/internal/fido/zzil;

    add-long v3, v0, v0

    .line 5
    invoke-virtual {v2, v3, v4}, Lcom/google/android/gms/internal/fido/zzil;->zzg(J)V

    :cond_0
    return-wide v0

    .line 3
    :cond_1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 4
    const-string/jumbo v1, "the maximum supported map length is 4611686018427387903L"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final zzd()Lcom/google/android/gms/internal/fido/zzij;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zza:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zzd:Lcom/google/android/gms/internal/fido/zzil;

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzil;->zzb()V

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v1, Lcom/google/android/gms/internal/fido/zzij;

    invoke-direct {v1, v0}, Lcom/google/android/gms/internal/fido/zzij;-><init>(I)V

    iput-object v1, p0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    .line 3
    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzij;->zzb()B

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 7
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v1, p0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    .line 10
    invoke-virtual {v1}, Lcom/google/android/gms/internal/fido/zzij;->zzc()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "invalid major type: %s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3
    :sswitch_0
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zzd:Lcom/google/android/gms/internal/fido/zzil;

    .line 4
    const-wide/16 v1, -0x2

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/fido/zzil;->zze(J)V

    goto :goto_0

    .line 9
    :sswitch_1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zzd:Lcom/google/android/gms/internal/fido/zzil;

    .line 5
    const-wide/16 v1, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/fido/zzil;->zze(J)V

    goto :goto_0

    :sswitch_2
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    .line 6
    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzij;->zza()B

    move-result v0

    const/16 v1, 0x1f

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zzd:Lcom/google/android/gms/internal/fido/zzil;

    .line 7
    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzil;->zzc()V

    goto :goto_1

    .line 10
    :cond_1
    :sswitch_3
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zzd:Lcom/google/android/gms/internal/fido/zzil;

    .line 8
    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzil;->zzd()V

    .line 4
    :goto_0
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zzd:Lcom/google/android/gms/internal/fido/zzil;

    .line 9
    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzil;->zzf()V

    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x80 -> :sswitch_3
        -0x60 -> :sswitch_3
        -0x40 -> :sswitch_3
        -0x20 -> :sswitch_2
        0x0 -> :sswitch_3
        0x20 -> :sswitch_3
        0x40 -> :sswitch_1
        0x60 -> :sswitch_0
    .end sparse-switch
.end method

.method public final zze()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    const/16 v0, 0x60

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/fido/zzik;->zzj(B)V

    new-instance v0, Ljava/lang/String;

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/fido/zzik;->zzl()[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method public final zzf()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    const/16 v0, -0x20

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/fido/zzik;->zzj(B)V

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzik;->zzb:Lcom/google/android/gms/internal/fido/zzij;

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzij;->zza()B

    move-result v0

    const/16 v1, 0x18

    if-gt v0, v1, :cond_2

    .line 4
    invoke-direct {p0}, Lcom/google/android/gms/internal/fido/zzik;->zzh()J

    move-result-wide v0

    long-to-int v0, v0

    const/16 v1, 0x14

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    return v2

    :cond_0
    const/16 v1, 0x15

    if-ne v0, v1, :cond_1

    .line 5
    const/4 v0, 0x1

    return v0

    .line 4
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    new-array v1, v2, [Ljava/lang/Object;

    .line 5
    const-string v2, "expected FALSE or TRUE"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 3
    const-string v1, "expected simple value"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final zzg()[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    const/16 v0, 0x40

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/fido/zzik;->zzj(B)V

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/fido/zzik;->zzl()[B

    move-result-object v0

    return-object v0
.end method
