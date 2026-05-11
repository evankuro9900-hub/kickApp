.class public final Lcom/google/android/gms/internal/fido/zzim;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"

# interfaces
.implements Lcom/google/android/gms/internal/fido/zzbl;


# static fields
.field private static final zza:Lcom/google/android/gms/internal/fido/zzim;


# instance fields
.field private final zzb:Lcom/google/android/gms/internal/fido/zzbl;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/fido/zzim;

    invoke-direct {v0}, Lcom/google/android/gms/internal/fido/zzim;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/fido/zzim;->zza:Lcom/google/android/gms/internal/fido/zzim;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/google/android/gms/internal/fido/zzio;

    invoke-direct {v0}, Lcom/google/android/gms/internal/fido/zzio;-><init>()V

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzbq;->zzb(Ljava/lang/Object;)Lcom/google/android/gms/internal/fido/zzbl;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/fido/zzim;->zzb:Lcom/google/android/gms/internal/fido/zzbl;

    return-void
.end method

.method public static zzc()Z
    .locals 1
    .annotation runtime Lorg/checkerframework/dataflow/qual/SideEffectFree;
    .end annotation

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/fido/zzim;->zza:Lcom/google/android/gms/internal/fido/zzim;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzim;->zzb()Lcom/google/android/gms/internal/fido/zzin;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/android/gms/internal/fido/zzin;->zza()Z

    move-result v0

    return v0
.end method

.method public static zzd()Z
    .locals 1
    .annotation runtime Lorg/checkerframework/dataflow/qual/SideEffectFree;
    .end annotation

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/fido/zzim;->zza:Lcom/google/android/gms/internal/fido/zzim;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzim;->zzb()Lcom/google/android/gms/internal/fido/zzin;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/android/gms/internal/fido/zzin;->zzb()Z

    move-result v0

    return v0
.end method


# virtual methods
.method public final bridge synthetic zza()Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fido/zzim;->zzb()Lcom/google/android/gms/internal/fido/zzin;

    move-result-object v0

    return-object v0
.end method

.method public final zzb()Lcom/google/android/gms/internal/fido/zzin;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzim;->zzb:Lcom/google/android/gms/internal/fido/zzbl;

    invoke-interface {v0}, Lcom/google/android/gms/internal/fido/zzbl;->zza()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fido/zzin;

    return-object v0
.end method
