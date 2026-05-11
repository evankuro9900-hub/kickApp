.class public final Lcom/google/android/gms/internal/fido/zzaj;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# instance fields
.field private final zza:Z

.field private final zzb:Ljava/util/Set;


# direct methods
.method constructor <init>(ZZZZZLjava/util/Set;Lcom/google/android/gms/internal/fido/zzau;Lcom/google/android/gms/internal/fido/zzau;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p4, p0, Lcom/google/android/gms/internal/fido/zzaj;->zza:Z

    iput-object p6, p0, Lcom/google/android/gms/internal/fido/zzaj;->zzb:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final zza(Lcom/google/android/gms/internal/fido/zzae;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzap;
    .locals 9

    .line 1
    invoke-static {}, Lcom/google/android/gms/internal/fido/zzae;->zzb()Z

    iget-boolean v6, p0, Lcom/google/android/gms/internal/fido/zzaj;->zza:Z

    .line 2
    invoke-static {}, Lcom/google/android/gms/internal/fido/zzao;->zza()Lcom/google/android/gms/internal/fido/zzam;

    move-result-object v0

    iget-object v8, p0, Lcom/google/android/gms/internal/fido/zzaj;->zzb:Ljava/util/Set;

    .line 3
    const-string v2, "com.google.android.gms.fido"

    const-string v3, ""

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v8}, Lcom/google/android/gms/internal/fido/zzam;->zza(Lcom/google/android/gms/internal/fido/zzae;Ljava/lang/String;Ljava/lang/String;ZZZZLjava/util/Set;)Lcom/google/android/gms/internal/fido/zzao;

    .line 4
    const/4 p1, 0x0

    throw p1
.end method
