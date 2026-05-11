.class final Lcom/google/android/gms/internal/fido/zzcg;
.super Lcom/google/android/gms/internal/fido/zzcb;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# instance fields
.field final synthetic zza:Lcom/google/android/gms/internal/fido/zzch;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/fido/zzch;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/google/android/gms/internal/fido/zzcg;->zza:Lcom/google/android/gms/internal/fido/zzch;

    invoke-direct {p0}, Lcom/google/android/gms/internal/fido/zzcb;-><init>()V

    return-void
.end method


# virtual methods
.method public final bridge synthetic get(I)Ljava/lang/Object;
    .locals 3

    .line 1
    new-instance v0, Ljava/util/AbstractMap$SimpleImmutableEntry;

    iget-object v1, p0, Lcom/google/android/gms/internal/fido/zzcg;->zza:Lcom/google/android/gms/internal/fido/zzch;

    iget-object v1, v1, Lcom/google/android/gms/internal/fido/zzch;->zza:Lcom/google/android/gms/internal/fido/zzci;

    invoke-static {v1}, Lcom/google/android/gms/internal/fido/zzci;->zzk(Lcom/google/android/gms/internal/fido/zzci;)Lcom/google/android/gms/internal/fido/zzcu;

    move-result-object v1

    iget-object v1, v1, Lcom/google/android/gms/internal/fido/zzcu;->zzd:Lcom/google/android/gms/internal/fido/zzcb;

    invoke-virtual {v1, p1}, Lcom/google/android/gms/internal/fido/zzcb;->get(I)Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/gms/internal/fido/zzcg;->zza:Lcom/google/android/gms/internal/fido/zzch;

    iget-object v2, v2, Lcom/google/android/gms/internal/fido/zzch;->zza:Lcom/google/android/gms/internal/fido/zzci;

    invoke-static {v2}, Lcom/google/android/gms/internal/fido/zzci;->zze(Lcom/google/android/gms/internal/fido/zzci;)Lcom/google/android/gms/internal/fido/zzcb;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/google/android/gms/internal/fido/zzcb;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public final size()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzcg;->zza:Lcom/google/android/gms/internal/fido/zzch;

    iget-object v0, v0, Lcom/google/android/gms/internal/fido/zzch;->zza:Lcom/google/android/gms/internal/fido/zzci;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzci;->size()I

    move-result v0

    return v0
.end method
