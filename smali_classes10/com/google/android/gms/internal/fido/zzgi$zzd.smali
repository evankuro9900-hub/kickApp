.class final Lcom/google/android/gms/internal/fido/zzgi$zzd;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# static fields
.field static final zza:Lcom/google/android/gms/internal/fido/zzgi$zzd;


# instance fields
.field final zzb:Ljava/lang/Throwable;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/fido/zzgi$zzd;

    new-instance v1, Lcom/google/android/gms/internal/fido/zzgi$zzd$1;

    const-string v2, "Failure occurred while trying to finish a future."

    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/fido/zzgi$zzd$1;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/fido/zzgi$zzd;-><init>(Ljava/lang/Throwable;)V

    sput-object v0, Lcom/google/android/gms/internal/fido/zzgi$zzd;->zza:Lcom/google/android/gms/internal/fido/zzgi$zzd;

    return-void
.end method

.method constructor <init>(Ljava/lang/Throwable;)V
    .locals 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 1
    move-object v0, p1

    check-cast v0, Ljava/lang/Throwable;

    iput-object p1, p0, Lcom/google/android/gms/internal/fido/zzgi$zzd;->zzb:Ljava/lang/Throwable;

    return-void

    .line 2
    :cond_0
    const/4 p1, 0x0

    throw p1
.end method
