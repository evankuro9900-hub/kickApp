.class public final Lcom/google/android/gms/internal/fido/zzea;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# static fields
.field private static final zza:Lcom/google/android/gms/internal/fido/zzdv;

.field private static final zzb:Lcom/google/android/gms/internal/fido/zzdu;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/android/gms/internal/fido/zzdy;

    invoke-direct {v0}, Lcom/google/android/gms/internal/fido/zzdy;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/fido/zzea;->zza:Lcom/google/android/gms/internal/fido/zzdv;

    new-instance v0, Lcom/google/android/gms/internal/fido/zzdz;

    invoke-direct {v0}, Lcom/google/android/gms/internal/fido/zzdz;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/fido/zzea;->zzb:Lcom/google/android/gms/internal/fido/zzdu;

    return-void
.end method

.method public static zza(Ljava/util/Set;)Lcom/google/android/gms/internal/fido/zzds;
    .locals 3

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/fido/zzea;->zza:Lcom/google/android/gms/internal/fido/zzdv;

    new-instance v1, Lcom/google/android/gms/internal/fido/zzds;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lcom/google/android/gms/internal/fido/zzds;-><init>(Lcom/google/android/gms/internal/fido/zzdv;Lcom/google/android/gms/internal/fido/zzdw;)V

    sget-object v0, Lcom/google/android/gms/internal/fido/zzea;->zzb:Lcom/google/android/gms/internal/fido/zzdu;

    .line 2
    check-cast v0, Lcom/google/android/gms/internal/fido/zzdu;

    .line 3
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fido/zzdj;

    .line 4
    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/fido/zzds;->zzd(Lcom/google/android/gms/internal/fido/zzdj;)V

    goto :goto_0

    :cond_0
    return-object v1
.end method
