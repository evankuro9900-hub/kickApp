.class public final Lcom/google/android/gms/internal/fido/zzhe;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# direct methods
.method public static zza(Ljava/util/concurrent/ScheduledExecutorService;)Lcom/google/android/gms/internal/fido/zzgz;
    .locals 1

    .line 1
    instance-of v0, p0, Lcom/google/android/gms/internal/fido/zzgz;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/google/android/gms/internal/fido/zzgz;

    goto :goto_0

    .line 2
    :cond_0
    new-instance v0, Lcom/google/android/gms/internal/fido/zzhd;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/fido/zzhd;-><init>(Ljava/util/concurrent/ScheduledExecutorService;)V

    move-object p0, v0

    .line 1
    :goto_0
    return-object p0
.end method
