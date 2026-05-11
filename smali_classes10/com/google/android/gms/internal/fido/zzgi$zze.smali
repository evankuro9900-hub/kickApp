.class final Lcom/google/android/gms/internal/fido/zzgi$zze;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# static fields
.field static final zza:Lcom/google/android/gms/internal/fido/zzgi$zze;


# instance fields
.field next:Lcom/google/android/gms/internal/fido/zzgi$zze;

.field final zzb:Ljava/lang/Runnable;

.field final zzc:Ljava/util/concurrent/Executor;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/android/gms/internal/fido/zzgi$zze;

    invoke-direct {v0}, Lcom/google/android/gms/internal/fido/zzgi$zze;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/fido/zzgi$zze;->zza:Lcom/google/android/gms/internal/fido/zzgi$zze;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/fido/zzgi$zze;->zzb:Ljava/lang/Runnable;

    iput-object v0, p0, Lcom/google/android/gms/internal/fido/zzgi$zze;->zzc:Ljava/util/concurrent/Executor;

    return-void
.end method
