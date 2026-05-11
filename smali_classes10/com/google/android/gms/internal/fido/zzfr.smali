.class final Lcom/google/android/gms/internal/fido/zzfr;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# static fields
.field static final zza:Lcom/google/android/gms/internal/fido/zzfp;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/fido/zzfv;

    const-string v1, "SHA-256"

    const-string v2, "Hashing.sha256()"

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/fido/zzfv;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/google/android/gms/internal/fido/zzfr;->zza:Lcom/google/android/gms/internal/fido/zzfp;

    return-void
.end method
