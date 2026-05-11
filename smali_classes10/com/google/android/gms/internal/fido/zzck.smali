.class public final Lcom/google/android/gms/internal/fido/zzck;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# direct methods
.method public static zza(Ljava/lang/Iterable;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p0, Lcom/google/android/gms/internal/fido/zzcu;

    .line 1
    iget-object p0, p0, Lcom/google/android/gms/internal/fido/zzcu;->zzd:Lcom/google/android/gms/internal/fido/zzcb;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/fido/zzcb;->zzk(I)Lcom/google/android/gms/internal/fido/zzdc;

    move-result-object p0

    .line 2
    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/google/android/gms/internal/fido/zzcm;->zza(Ljava/util/Iterator;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
