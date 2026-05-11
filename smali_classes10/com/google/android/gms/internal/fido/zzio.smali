.class public final Lcom/google/android/gms/internal/fido/zzio;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"

# interfaces
.implements Lcom/google/android/gms/internal/fido/zzin;


# static fields
.field public static final zza:Lcom/google/android/gms/internal/fido/zzar;

.field public static final zzb:Lcom/google/android/gms/internal/fido/zzar;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/fido/zzav;

    const-string v1, "com.google.android.gms.fido"

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/fido/zzav;-><init>(Ljava/lang/String;)V

    .line 2
    const-string v1, "FIDO"

    invoke-static {v1}, Lcom/google/android/gms/internal/fido/zzce;->zzl(Ljava/lang/Object;)Lcom/google/android/gms/internal/fido/zzce;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/fido/zzav;->zzc(Ljava/util/Set;)Lcom/google/android/gms/internal/fido/zzav;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzav;->zzb()Lcom/google/android/gms/internal/fido/zzav;

    move-result-object v0

    const-string v1, "Passkeys__json_for_parcelables"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/fido/zzav;->zza(Ljava/lang/String;Z)Lcom/google/android/gms/internal/fido/zzar;

    move-result-object v1

    sput-object v1, Lcom/google/android/gms/internal/fido/zzio;->zza:Lcom/google/android/gms/internal/fido/zzar;

    const-string v1, "Passkeys__use_result_receiver"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/fido/zzav;->zza(Ljava/lang/String;Z)Lcom/google/android/gms/internal/fido/zzar;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/fido/zzio;->zzb:Lcom/google/android/gms/internal/fido/zzar;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final zza()Z
    .locals 1

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/fido/zzio;->zza:Lcom/google/android/gms/internal/fido/zzar;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzar;->zza()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final zzb()Z
    .locals 1

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/fido/zzio;->zzb:Lcom/google/android/gms/internal/fido/zzar;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzar;->zza()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method
