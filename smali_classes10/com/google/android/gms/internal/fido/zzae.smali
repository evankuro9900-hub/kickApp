.class public final Lcom/google/android/gms/internal/fido/zzae;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# static fields
.field public static final synthetic zza:I

.field private static volatile zzb:Lcom/google/android/gms/internal/fido/zzae;

.field private static volatile zzc:Lcom/google/android/gms/internal/fido/zzae;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    sput-object v0, Lcom/google/android/gms/internal/fido/zzae;->zzb:Lcom/google/android/gms/internal/fido/zzae;

    sput-object v0, Lcom/google/android/gms/internal/fido/zzae;->zzc:Lcom/google/android/gms/internal/fido/zzae;

    new-instance v0, Lcom/google/android/gms/internal/fido/zzac;

    invoke-direct {v0}, Lcom/google/android/gms/internal/fido/zzac;-><init>()V

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzbq;->zza(Lcom/google/android/gms/internal/fido/zzbl;)Lcom/google/android/gms/internal/fido/zzbl;

    return-void
.end method

.method public static zza()Lcom/google/android/gms/internal/fido/zzae;
    .locals 2

    .line 1
    invoke-static {}, Lcom/google/android/gms/internal/fido/zzah;->zza()V

    .line 2
    invoke-static {}, Lcom/google/android/gms/internal/fido/zzah;->zzb()V

    .line 3
    invoke-static {}, Lcom/google/android/gms/internal/fido/zzah;->zzd()Z

    new-instance v0, Ljava/lang/IllegalStateException;

    .line 4
    const-string v1, "Must call PhenotypeContext.setContext() first"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static zzb()Z
    .locals 1

    .line 1
    invoke-static {}, Lcom/google/android/gms/internal/fido/zzah;->zzd()Z

    .line 2
    invoke-static {}, Lcom/google/android/gms/internal/fido/zzah;->zzc()V

    const/4 v0, 0x0

    return v0
.end method
