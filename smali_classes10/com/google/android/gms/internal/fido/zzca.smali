.class final Lcom/google/android/gms/internal/fido/zzca;
.super Lcom/google/android/gms/internal/fido/zzcb;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# instance fields
.field final transient zza:I

.field final transient zzb:I

.field final synthetic zzc:Lcom/google/android/gms/internal/fido/zzcb;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/fido/zzcb;II)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/google/android/gms/internal/fido/zzca;->zzc:Lcom/google/android/gms/internal/fido/zzcb;

    invoke-direct {p0}, Lcom/google/android/gms/internal/fido/zzcb;-><init>()V

    iput p2, p0, Lcom/google/android/gms/internal/fido/zzca;->zza:I

    iput p3, p0, Lcom/google/android/gms/internal/fido/zzca;->zzb:I

    return-void
.end method


# virtual methods
.method public final get(I)Ljava/lang/Object;
    .locals 2

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/fido/zzca;->zzb:I

    const-string v1, "index"

    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/fido/zzbi;->zza(IILjava/lang/String;)I

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzca;->zzc:Lcom/google/android/gms/internal/fido/zzcb;

    iget v1, p0, Lcom/google/android/gms/internal/fido/zzca;->zza:I

    add-int/2addr p1, v1

    .line 2
    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/fido/zzcb;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final size()I
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/fido/zzca;->zzb:I

    return v0
.end method

.method public final bridge synthetic subList(II)Ljava/util/List;
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/fido/zzcb;->zzg(II)Lcom/google/android/gms/internal/fido/zzcb;

    move-result-object p1

    return-object p1
.end method

.method final zzb()I
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzca;->zzc:Lcom/google/android/gms/internal/fido/zzcb;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzbx;->zzc()I

    move-result v0

    iget v1, p0, Lcom/google/android/gms/internal/fido/zzca;->zza:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/google/android/gms/internal/fido/zzca;->zzb:I

    add-int/2addr v0, v1

    return v0
.end method

.method final zzc()I
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzca;->zzc:Lcom/google/android/gms/internal/fido/zzcb;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzbx;->zzc()I

    move-result v0

    iget v1, p0, Lcom/google/android/gms/internal/fido/zzca;->zza:I

    add-int/2addr v0, v1

    return v0
.end method

.method final zze()[Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzca;->zzc:Lcom/google/android/gms/internal/fido/zzcb;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzbx;->zze()[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final zzg(II)Lcom/google/android/gms/internal/fido/zzcb;
    .locals 2

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/fido/zzca;->zzb:I

    invoke-static {p1, p2, v0}, Lcom/google/android/gms/internal/fido/zzbi;->zze(III)V

    iget v0, p0, Lcom/google/android/gms/internal/fido/zzca;->zza:I

    iget-object v1, p0, Lcom/google/android/gms/internal/fido/zzca;->zzc:Lcom/google/android/gms/internal/fido/zzcb;

    add-int/2addr p1, v0

    add-int/2addr p2, v0

    .line 2
    invoke-virtual {v1, p1, p2}, Lcom/google/android/gms/internal/fido/zzcb;->zzg(II)Lcom/google/android/gms/internal/fido/zzcb;

    move-result-object p1

    return-object p1
.end method
