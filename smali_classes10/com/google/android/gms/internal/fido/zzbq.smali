.class public final Lcom/google/android/gms/internal/fido/zzbq;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# direct methods
.method public static zza(Lcom/google/android/gms/internal/fido/zzbl;)Lcom/google/android/gms/internal/fido/zzbl;
    .locals 1

    .line 1
    instance-of v0, p0, Lcom/google/android/gms/internal/fido/zzbo;

    if-nez v0, :cond_2

    instance-of v0, p0, Lcom/google/android/gms/internal/fido/zzbm;

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    instance-of v0, p0, Ljava/io/Serializable;

    if-eqz v0, :cond_1

    new-instance v0, Lcom/google/android/gms/internal/fido/zzbm;

    .line 2
    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/fido/zzbm;-><init>(Lcom/google/android/gms/internal/fido/zzbl;)V

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/google/android/gms/internal/fido/zzbo;

    .line 3
    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/fido/zzbo;-><init>(Lcom/google/android/gms/internal/fido/zzbl;)V

    .line 2
    :goto_0
    return-object v0

    .line 1
    :cond_2
    :goto_1
    return-object p0
.end method

.method public static zzb(Ljava/lang/Object;)Lcom/google/android/gms/internal/fido/zzbl;
    .locals 1

    new-instance v0, Lcom/google/android/gms/internal/fido/zzbp;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/fido/zzbp;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method
