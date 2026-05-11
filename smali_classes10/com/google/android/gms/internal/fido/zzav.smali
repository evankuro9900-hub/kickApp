.class public final Lcom/google/android/gms/internal/fido/zzav;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# instance fields
.field private final zza:Ljava/lang/String;

.field private final zzb:Ljava/util/Set;

.field private final zzc:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 8

    .line 1
    invoke-static {}, Lcom/google/android/gms/internal/fido/zzce;->zzk()Lcom/google/android/gms/internal/fido/zzce;

    move-result-object v2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v1, "com.google.android.gms.fido"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/google/android/gms/internal/fido/zzav;-><init>(Ljava/lang/String;Ljava/util/Set;ZZZZZ)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/util/Set;ZZZZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, "com.google.android.gms.fido"

    iput-object p1, p0, Lcom/google/android/gms/internal/fido/zzav;->zza:Ljava/lang/String;

    iput-object p2, p0, Lcom/google/android/gms/internal/fido/zzav;->zzb:Ljava/util/Set;

    iput-boolean p6, p0, Lcom/google/android/gms/internal/fido/zzav;->zzc:Z

    return-void
.end method


# virtual methods
.method public final zza(Ljava/lang/String;Z)Lcom/google/android/gms/internal/fido/zzar;
    .locals 13

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/fido/zzar;

    .line 2
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    new-instance v4, Lcom/google/android/gms/internal/fido/zzaj;

    new-instance v11, Lcom/google/android/gms/internal/fido/zzas;

    invoke-direct {v11}, Lcom/google/android/gms/internal/fido/zzas;-><init>()V

    const-class p2, Ljava/lang/Boolean;

    .line 3
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v12, Lcom/google/android/gms/internal/fido/zzat;

    invoke-direct {v12, p2}, Lcom/google/android/gms/internal/fido/zzat;-><init>(Ljava/lang/Class;)V

    iget-boolean v8, p0, Lcom/google/android/gms/internal/fido/zzav;->zzc:Z

    const/4 v9, 0x0

    iget-object v10, p0, Lcom/google/android/gms/internal/fido/zzav;->zzb:Ljava/util/Set;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v12}, Lcom/google/android/gms/internal/fido/zzaj;-><init>(ZZZZZLjava/util/Set;Lcom/google/android/gms/internal/fido/zzau;Lcom/google/android/gms/internal/fido/zzau;)V

    iget-object v1, p0, Lcom/google/android/gms/internal/fido/zzav;->zza:Ljava/lang/String;

    const/4 v5, 0x1

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/fido/zzar;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lcom/google/android/gms/internal/fido/zzaj;Z)V

    return-object v0
.end method

.method public final zzb()Lcom/google/android/gms/internal/fido/zzav;
    .locals 8

    new-instance v0, Lcom/google/android/gms/internal/fido/zzav;

    iget-object v1, p0, Lcom/google/android/gms/internal/fido/zzav;->zza:Ljava/lang/String;

    iget-object v2, p0, Lcom/google/android/gms/internal/fido/zzav;->zzb:Ljava/util/Set;

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v7}, Lcom/google/android/gms/internal/fido/zzav;-><init>(Ljava/lang/String;Ljava/util/Set;ZZZZZ)V

    return-object v0
.end method

.method public final zzc(Ljava/util/Set;)Lcom/google/android/gms/internal/fido/zzav;
    .locals 8

    iget-boolean v6, p0, Lcom/google/android/gms/internal/fido/zzav;->zzc:Z

    new-instance v0, Lcom/google/android/gms/internal/fido/zzav;

    iget-object v1, p0, Lcom/google/android/gms/internal/fido/zzav;->zza:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-direct/range {v0 .. v7}, Lcom/google/android/gms/internal/fido/zzav;-><init>(Ljava/lang/String;Ljava/util/Set;ZZZZZ)V

    return-object v0
.end method
