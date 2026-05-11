.class final Lcom/google/android/gms/internal/fido/zzch;
.super Lcom/google/android/gms/internal/fido/zzcd;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# instance fields
.field final synthetic zza:Lcom/google/android/gms/internal/fido/zzci;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/fido/zzci;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/google/android/gms/internal/fido/zzch;->zza:Lcom/google/android/gms/internal/fido/zzci;

    invoke-direct {p0}, Lcom/google/android/gms/internal/fido/zzcd;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic iterator()Ljava/util/Iterator;
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fido/zzce;->zzi()Lcom/google/android/gms/internal/fido/zzcb;

    move-result-object v0

    .line 2
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/fido/zzcb;->zzk(I)Lcom/google/android/gms/internal/fido/zzdc;

    move-result-object v0

    return-object v0
.end method

.method public final zzd()Lcom/google/android/gms/internal/fido/zzdb;
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fido/zzce;->zzi()Lcom/google/android/gms/internal/fido/zzcb;

    move-result-object v0

    .line 2
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/fido/zzcb;->zzk(I)Lcom/google/android/gms/internal/fido/zzdc;

    move-result-object v0

    return-object v0
.end method

.method final zzf()Lcom/google/android/gms/internal/fido/zzcc;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzch;->zza:Lcom/google/android/gms/internal/fido/zzci;

    return-object v0
.end method

.method final zzj()Lcom/google/android/gms/internal/fido/zzcb;
    .locals 1

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/fido/zzcg;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/fido/zzcg;-><init>(Lcom/google/android/gms/internal/fido/zzch;)V

    return-object v0
.end method
