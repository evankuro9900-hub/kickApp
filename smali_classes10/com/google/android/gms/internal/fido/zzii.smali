.class final Lcom/google/android/gms/internal/fido/zzii;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# direct methods
.method static final zza(Ljava/io/InputStream;Lcom/google/android/gms/internal/fido/zzik;)Lcom/google/android/gms/internal/fido/zzih;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/fido/zzib;
        }
    .end annotation

    .line 1
    :try_start_0
    invoke-static {p0, p1}, Lcom/google/android/gms/internal/fido/zzii;->zzb(Ljava/io/InputStream;Lcom/google/android/gms/internal/fido/zzik;)Lcom/google/android/gms/internal/fido/zzih;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2
    :try_start_1
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzik;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 3
    :catch_0
    move-exception p1

    .line 2
    :goto_0
    return-object p0

    :catchall_0
    move-exception p0

    :try_start_2
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzik;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    .line 3
    :catch_1
    move-exception p1

    :goto_1
    throw p0
.end method

.method private static final zzb(Ljava/io/InputStream;Lcom/google/android/gms/internal/fido/zzik;)Lcom/google/android/gms/internal/fido/zzih;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/fido/zzib;
        }
    .end annotation

    .line 1
    const-string v0, "Error in decoding CborValue from bytes"

    :try_start_0
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzik;->zzd()Lcom/google/android/gms/internal/fido/zzij;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v1, :cond_9

    .line 3
    :try_start_1
    invoke-virtual {v1}, Lcom/google/android/gms/internal/fido/zzij;->zza()B

    move-result v2

    invoke-virtual {v1}, Lcom/google/android/gms/internal/fido/zzij;->zzb()B

    move-result v3

    const-wide/16 v4, 0x3e8

    const/4 v6, 0x0

    sparse-switch v3, :sswitch_data_0

    .line 34
    new-instance p0, Lcom/google/android/gms/internal/fido/zzib;

    goto/16 :goto_5

    .line 11
    :sswitch_0
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzik;->zze()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    int-to-long v3, v3

    .line 12
    invoke-static {v2, v3, v4, p0, p1}, Lcom/google/android/gms/internal/fido/zzii;->zzc(BJLjava/io/InputStream;Lcom/google/android/gms/internal/fido/zzik;)V

    new-instance p0, Lcom/google/android/gms/internal/fido/zzif;

    .line 13
    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/fido/zzif;-><init>(Ljava/lang/String;)V

    return-object p0

    .line 7
    :sswitch_1
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzik;->zzg()[B

    move-result-object v1

    array-length v3, v1

    int-to-long v4, v3

    .line 8
    invoke-static {v2, v4, v5, p0, p1}, Lcom/google/android/gms/internal/fido/zzii;->zzc(BJLjava/io/InputStream;Lcom/google/android/gms/internal/fido/zzik;)V

    new-instance p0, Lcom/google/android/gms/internal/fido/zzia;

    .line 9
    invoke-static {v1, v6, v3}, Lcom/google/android/gms/internal/fido/zzhq;->zzl([BII)Lcom/google/android/gms/internal/fido/zzhq;

    move-result-object p1

    .line 10
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/fido/zzia;-><init>(Lcom/google/android/gms/internal/fido/zzhq;)V

    return-object p0

    .line 5
    :sswitch_2
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzik;->zzb()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_0

    move-wide v5, v3

    goto :goto_0

    .line 6
    :cond_0
    not-long v5, v3

    :goto_0
    invoke-static {v2, v5, v6, p0, p1}, Lcom/google/android/gms/internal/fido/zzii;->zzc(BJLjava/io/InputStream;Lcom/google/android/gms/internal/fido/zzik;)V

    new-instance p0, Lcom/google/android/gms/internal/fido/zzic;

    invoke-direct {p0, v3, v4}, Lcom/google/android/gms/internal/fido/zzic;-><init>(J)V

    return-object p0

    .line 4
    :sswitch_3
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzik;->zzf()Z

    move-result p0

    new-instance p1, Lcom/google/android/gms/internal/fido/zzhz;

    invoke-direct {p1, p0}, Lcom/google/android/gms/internal/fido/zzhz;-><init>(Z)V

    return-object p1

    .line 2
    :sswitch_4
    new-instance p0, Lcom/google/android/gms/internal/fido/zzib;

    const-string p1, "Tags are currently unsupported"

    .line 34
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/fido/zzib;-><init>(Ljava/lang/String;)V

    throw p0

    .line 19
    :sswitch_5
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzik;->zzc()J

    move-result-wide v7

    cmp-long v1, v7, v4

    if-gtz v1, :cond_6

    .line 21
    invoke-static {v2, v7, v8, p0, p1}, Lcom/google/android/gms/internal/fido/zzii;->zzc(BJLjava/io/InputStream;Lcom/google/android/gms/internal/fido/zzik;)V

    long-to-int v1, v7

    new-array v2, v1, [Lcom/google/android/gms/internal/fido/zzid;

    const/4 v3, 0x0

    move v4, v6

    :goto_1
    int-to-long v9, v4

    cmp-long v5, v9, v7

    if-gez v5, :cond_3

    .line 22
    invoke-static {p0, p1}, Lcom/google/android/gms/internal/fido/zzii;->zzb(Ljava/io/InputStream;Lcom/google/android/gms/internal/fido/zzik;)Lcom/google/android/gms/internal/fido/zzih;

    move-result-object v5

    if-eqz v3, :cond_2

    .line 23
    invoke-virtual {v5, v3}, Lcom/google/android/gms/internal/fido/zzih;->compareTo(Ljava/lang/Object;)I

    move-result v9

    if-lez v9, :cond_1

    goto :goto_2

    .line 18
    :cond_1
    new-instance p0, Lcom/google/android/gms/internal/fido/zzhx;

    const-string p1, "Keys in CBOR Map not in strictly ascending natural order:\nPrevious key: %s\nCurrent key: %s"

    .line 31
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 32
    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/fido/zzhx;-><init>(Ljava/lang/String;)V

    throw p0

    .line 23
    :cond_2
    :goto_2
    new-instance v3, Lcom/google/android/gms/internal/fido/zzid;

    .line 24
    invoke-static {p0, p1}, Lcom/google/android/gms/internal/fido/zzii;->zzb(Ljava/io/InputStream;Lcom/google/android/gms/internal/fido/zzik;)Lcom/google/android/gms/internal/fido/zzih;

    move-result-object v9

    invoke-direct {v3, v5, v9}, Lcom/google/android/gms/internal/fido/zzid;-><init>(Lcom/google/android/gms/internal/fido/zzih;Lcom/google/android/gms/internal/fido/zzih;)V

    aput-object v3, v2, v4

    add-int/lit8 v4, v4, 0x1

    move-object v3, v5

    goto :goto_1

    :cond_3
    new-instance p0, Ljava/util/TreeMap;

    .line 25
    invoke-direct {p0}, Ljava/util/TreeMap;-><init>()V

    :goto_3
    if-ge v6, v1, :cond_5

    .line 26
    aget-object p1, v2, v6

    .line 27
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzid;->zza()Lcom/google/android/gms/internal/fido/zzih;

    move-result-object v3

    invoke-interface {p0, v3}, Ljava/util/NavigableMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 28
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzid;->zza()Lcom/google/android/gms/internal/fido/zzih;

    move-result-object v3

    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzid;->zzb()Lcom/google/android/gms/internal/fido/zzih;

    move-result-object p1

    invoke-interface {p0, v3, p1}, Ljava/util/NavigableMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 27
    :cond_4
    new-instance p0, Lcom/google/android/gms/internal/fido/zzhx;

    const-string p1, "Attempted to add duplicate key to canonical CBOR Map."

    .line 29
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/fido/zzhx;-><init>(Ljava/lang/String;)V

    throw p0

    .line 28
    :cond_5
    new-instance p1, Lcom/google/android/gms/internal/fido/zzie;

    .line 30
    invoke-static {p0}, Lcom/google/android/gms/internal/fido/zzci;->zzf(Ljava/util/Map;)Lcom/google/android/gms/internal/fido/zzci;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/google/android/gms/internal/fido/zzie;-><init>(Lcom/google/android/gms/internal/fido/zzci;)V

    return-object p1

    .line 19
    :cond_6
    new-instance p0, Lcom/google/android/gms/internal/fido/zzib;

    const-string p1, "Parser being asked to read a large CBOR map"

    .line 20
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/fido/zzib;-><init>(Ljava/lang/String;)V

    throw p0

    .line 14
    :sswitch_6
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzik;->zza()J

    move-result-wide v7

    cmp-long v1, v7, v4

    if-gtz v1, :cond_8

    .line 16
    invoke-static {v2, v7, v8, p0, p1}, Lcom/google/android/gms/internal/fido/zzii;->zzc(BJLjava/io/InputStream;Lcom/google/android/gms/internal/fido/zzik;)V

    long-to-int v1, v7

    new-array v1, v1, [Lcom/google/android/gms/internal/fido/zzih;

    :goto_4
    int-to-long v2, v6

    cmp-long v2, v2, v7

    if-gez v2, :cond_7

    .line 17
    invoke-static {p0, p1}, Lcom/google/android/gms/internal/fido/zzii;->zzb(Ljava/io/InputStream;Lcom/google/android/gms/internal/fido/zzik;)Lcom/google/android/gms/internal/fido/zzih;

    move-result-object v2

    aput-object v2, v1, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_7
    new-instance p0, Lcom/google/android/gms/internal/fido/zzhy;

    .line 18
    invoke-static {v1}, Lcom/google/android/gms/internal/fido/zzcb;->zzi([Ljava/lang/Object;)Lcom/google/android/gms/internal/fido/zzcb;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/fido/zzhy;-><init>(Lcom/google/android/gms/internal/fido/zzcb;)V

    .line 35
    return-object p0

    .line 14
    :cond_8
    new-instance p0, Lcom/google/android/gms/internal/fido/zzib;

    const-string p1, "Parser being asked to read a large CBOR array"

    .line 15
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/fido/zzib;-><init>(Ljava/lang/String;)V

    throw p0

    .line 34
    :goto_5
    invoke-virtual {v1}, Lcom/google/android/gms/internal/fido/zzij;->zzc()I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    .line 33
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unidentifiable major type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/fido/zzib;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception p0

    goto :goto_6

    :catch_1
    move-exception p0

    :goto_6
    new-instance p1, Lcom/google/android/gms/internal/fido/zzib;

    .line 35
    invoke-direct {p1, v0, p0}, Lcom/google/android/gms/internal/fido/zzib;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 1
    :cond_9
    new-instance p0, Lcom/google/android/gms/internal/fido/zzib;

    .line 3
    const-string p1, "Parser being asked to parse an empty input stream"

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/fido/zzib;-><init>(Ljava/lang/String;)V

    throw p0

    .line 32
    :catch_2
    move-exception p0

    new-instance p1, Lcom/google/android/gms/internal/fido/zzib;

    .line 2
    invoke-direct {p1, v0, p0}, Lcom/google/android/gms/internal/fido/zzib;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :sswitch_data_0
    .sparse-switch
        -0x80 -> :sswitch_6
        -0x60 -> :sswitch_5
        -0x40 -> :sswitch_4
        -0x20 -> :sswitch_3
        0x0 -> :sswitch_2
        0x20 -> :sswitch_2
        0x40 -> :sswitch_1
        0x60 -> :sswitch_0
    .end sparse-switch
.end method

.method private static final zzc(BJLjava/io/InputStream;Lcom/google/android/gms/internal/fido/zzik;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4
    const-string p3, "Integer value "

    packed-switch p0, :pswitch_data_0

    :goto_0
    goto/16 :goto_1

    :pswitch_0
    const-wide v0, 0x100000000L

    cmp-long p0, p1, v0

    if-ltz p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Lcom/google/android/gms/internal/fido/zzhx;

    new-instance p4, Ljava/lang/StringBuilder;

    .line 1
    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " after add info could have been represented in 0-4 additional bytes, but used 8"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/fido/zzhx;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_1
    const-wide/32 v0, 0x10000

    cmp-long p0, p1, v0

    if-ltz p0, :cond_1

    goto :goto_1

    :cond_1
    new-instance p0, Lcom/google/android/gms/internal/fido/zzhx;

    new-instance p4, Ljava/lang/StringBuilder;

    .line 2
    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " after add info could have been represented in 0-2 additional bytes, but used 4"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/fido/zzhx;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_2
    const-wide/16 v0, 0x100

    cmp-long p0, p1, v0

    if-ltz p0, :cond_2

    goto :goto_1

    :cond_2
    new-instance p0, Lcom/google/android/gms/internal/fido/zzhx;

    new-instance p4, Ljava/lang/StringBuilder;

    .line 3
    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " after add info could have been represented in 0-1 additional bytes, but used 2"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/fido/zzhx;-><init>(Ljava/lang/String;)V

    throw p0

    .line 4
    :pswitch_3
    const-wide/16 v0, 0x18

    cmp-long p0, p1, v0

    if-ltz p0, :cond_3

    goto :goto_0

    :cond_3
    new-instance p0, Lcom/google/android/gms/internal/fido/zzhx;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " after add info could have been represented in 0 additional bytes, but used 1"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/fido/zzhx;-><init>(Ljava/lang/String;)V

    throw p0

    .line 3
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x18
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
