.class public final Lcom/google/android/gms/internal/fido/zzh;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# static fields
.field public static final zza:Lcom/google/android/gms/internal/fido/zzif;

.field public static final zzb:Lcom/google/android/gms/internal/fido/zzif;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const-string v0, "id"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/fido/zzh;->zza:Lcom/google/android/gms/internal/fido/zzif;

    .line 2
    const-string/jumbo v0, "type"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/fido/zzh;->zzb:Lcom/google/android/gms/internal/fido/zzif;

    .line 3
    const-string/jumbo v0, "transports"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 4
    const-string v0, "name"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 5
    const-string v0, "icon"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 6
    const-string v0, "displayName"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 7
    const-string v0, "alg"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 8
    const-string v0, "plat"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 9
    const-string v0, "rk"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 10
    const-string v0, "clientPin"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 11
    const-string/jumbo v0, "up"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 12
    const-string/jumbo v0, "uv"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 13
    const-string v0, "alwaysUv"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 14
    const-string v0, "credMgmt"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 15
    const-string v0, "authnrCfg"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 16
    const-string v0, "bioEnroll"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 17
    const-string v0, "largeBlobs"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 18
    const-string v0, "pinUvAuthToken"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 19
    const-string v0, "noMcGaPermissionsWithClientPin"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 20
    const-string v0, "ep"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 21
    const-string/jumbo v0, "uvBioEnroll"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 22
    const-string/jumbo v0, "uvAcfg"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 23
    const-string v0, "setMinPINLength"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 24
    const-string v0, "makeCredUvNotRqd"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 25
    const-string v0, "credentialMgmtPreview"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 26
    const-string/jumbo v0, "userVerificationMgmtPreview"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 27
    const-string/jumbo v0, "uvm"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 28
    const-string v0, "hmac-secret"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 29
    const-string v0, "prf"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 30
    const-string v0, "multiAssertion"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 31
    const-string v0, "sessionId"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    .line 32
    const-string v0, "google_userVerificationOrigin"

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzih;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzif;

    return-void
.end method
