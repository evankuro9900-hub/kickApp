.class public final Lcom/google/android/gms/internal/fido/zzds;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# static fields
.field private static final zza:Lcom/google/android/gms/internal/fido/zzdv;

.field private static final zzb:Lcom/google/android/gms/internal/fido/zzdu;


# instance fields
.field private final zzc:Ljava/util/Map;

.field private final zzd:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/android/gms/internal/fido/zzdq;

    invoke-direct {v0}, Lcom/google/android/gms/internal/fido/zzdq;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/fido/zzds;->zza:Lcom/google/android/gms/internal/fido/zzdv;

    new-instance v0, Lcom/google/android/gms/internal/fido/zzdr;

    invoke-direct {v0}, Lcom/google/android/gms/internal/fido/zzdr;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/fido/zzds;->zzb:Lcom/google/android/gms/internal/fido/zzdu;

    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/gms/internal/fido/zzdv;Lcom/google/android/gms/internal/fido/zzdw;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/fido/zzds;->zzc:Ljava/util/Map;

    new-instance p2, Ljava/util/HashMap;

    .line 2
    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/fido/zzds;->zzd:Ljava/util/Map;

    .line 3
    check-cast p1, Lcom/google/android/gms/internal/fido/zzdv;

    return-void
.end method

.method static bridge synthetic zzb(Lcom/google/android/gms/internal/fido/zzds;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/internal/fido/zzds;->zzd:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic zzc(Lcom/google/android/gms/internal/fido/zzds;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/internal/fido/zzds;->zzc:Ljava/util/Map;

    return-object p0
.end method


# virtual methods
.method public final zza()Lcom/google/android/gms/internal/fido/zzdx;
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/fido/zzdt;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/google/android/gms/internal/fido/zzdt;-><init>(Lcom/google/android/gms/internal/fido/zzds;Lcom/google/android/gms/internal/fido/zzdw;)V

    return-object v0
.end method

.method final zzd(Lcom/google/android/gms/internal/fido/zzdj;)V
    .locals 2

    .line 1
    const-string v0, "key"

    invoke-static {p1, v0}, Lcom/google/android/gms/internal/fido/zzff;->zza(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzdj;->zzb()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/google/android/gms/internal/fido/zzds;->zzb:Lcom/google/android/gms/internal/fido/zzdu;

    .line 3
    invoke-static {p1, v0}, Lcom/google/android/gms/internal/fido/zzff;->zza(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 4
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzdj;->zzb()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 7
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzds;->zzc:Ljava/util/Map;

    .line 5
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzds;->zzd:Ljava/util/Map;

    .line 6
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 4
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 7
    const-string v0, "key must be repeating"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 6
    :cond_1
    sget-object v1, Lcom/google/android/gms/internal/fido/zzds;->zza:Lcom/google/android/gms/internal/fido/zzdv;

    .line 8
    invoke-static {p1, v0}, Lcom/google/android/gms/internal/fido/zzff;->zza(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzds;->zzd:Ljava/util/Map;

    .line 9
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzds;->zzc:Ljava/util/Map;

    .line 10
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
