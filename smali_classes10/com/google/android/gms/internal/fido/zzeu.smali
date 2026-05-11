.class final Lcom/google/android/gms/internal/fido/zzeu;
.super Lcom/google/android/gms/internal/fido/zzer;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# static fields
.field private static final zza:Lcom/google/android/gms/internal/fido/zzer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/fido/zzeu;

    invoke-direct {v0}, Lcom/google/android/gms/internal/fido/zzeu;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/fido/zzeu;->zza:Lcom/google/android/gms/internal/fido/zzer;

    return-void
.end method

.method constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/fido/zzer;-><init>()V

    new-instance v0, Lcom/google/android/gms/internal/fido/zzes;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/fido/zzes;-><init>(Lcom/google/android/gms/internal/fido/zzet;)V

    return-void
.end method

.method static final zzb()Lcom/google/android/gms/internal/fido/zzer;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/fido/zzeu;->zza:Lcom/google/android/gms/internal/fido/zzer;

    return-object v0
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 1

    const-string v0, "No-op Provider"

    return-object v0
.end method
