.class public final Lcom/google/android/gms/internal/fido/zzge;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# direct methods
.method public static varargs zza([[B)[B
    .locals 7

    .line 1
    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    move v3, v0

    :goto_0
    array-length v4, p0

    if-ge v3, v4, :cond_0

    aget-object v4, p0, v3

    .line 2
    array-length v4, v4

    int-to-long v4, v4

    add-long/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    long-to-int v3, v1

    int-to-long v5, v3

    cmp-long v5, v1, v5

    if-nez v5, :cond_2

    .line 3
    new-array v1, v3, [B

    move v2, v0

    move v3, v2

    :goto_1
    if-ge v2, v4, :cond_1

    .line 4
    aget-object v5, p0, v2

    .line 5
    array-length v6, v5

    invoke-static {v5, v0, v1, v3, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v3, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 6
    :cond_1
    return-object v1

    .line 5
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 6
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string/jumbo v1, "the total number of elements (%s) in the arrays must fit in an int"

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/fido/zzbk;->zza(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
