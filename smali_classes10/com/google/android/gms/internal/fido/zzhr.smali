.class final Lcom/google/android/gms/internal/fido/zzhr;
.super Lcom/google/android/gms/internal/fido/zzht;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# instance fields
.field private zzb:I

.field private zzc:I

.field private zzd:I


# direct methods
.method synthetic constructor <init>([BIIZLcom/google/android/gms/internal/fido/zzhs;)V
    .locals 0

    .line 1
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/fido/zzht;-><init>(Lcom/google/android/gms/internal/fido/zzhs;)V

    const p1, 0x7fffffff

    iput p1, p0, Lcom/google/android/gms/internal/fido/zzhr;->zzd:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/google/android/gms/internal/fido/zzhr;->zzb:I

    return-void
.end method


# virtual methods
.method public final zza(I)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/fido/zzhv;
        }
    .end annotation

    iget p1, p0, Lcom/google/android/gms/internal/fido/zzhr;->zzd:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/internal/fido/zzhr;->zzd:I

    iget v1, p0, Lcom/google/android/gms/internal/fido/zzhr;->zzb:I

    iget v2, p0, Lcom/google/android/gms/internal/fido/zzhr;->zzc:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/google/android/gms/internal/fido/zzhr;->zzb:I

    if-lez v1, :cond_0

    iput v1, p0, Lcom/google/android/gms/internal/fido/zzhr;->zzc:I

    sub-int/2addr v1, v1

    iput v1, p0, Lcom/google/android/gms/internal/fido/zzhr;->zzb:I

    goto :goto_0

    :cond_0
    iput v0, p0, Lcom/google/android/gms/internal/fido/zzhr;->zzc:I

    :goto_0
    return p1
.end method
