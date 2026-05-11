.class public final Lcom/google/android/gms/internal/fido/zzbf;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# direct methods
.method public static zza(Ljava/lang/Object;)Lcom/google/android/gms/internal/fido/zzbd;
    .locals 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    new-instance v0, Lcom/google/android/gms/internal/fido/zzbd;

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/google/android/gms/internal/fido/zzbd;-><init>(Ljava/lang/String;Lcom/google/android/gms/internal/fido/zzbe;)V

    return-object v0
.end method
