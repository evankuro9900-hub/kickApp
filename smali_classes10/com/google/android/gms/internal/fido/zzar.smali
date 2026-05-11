.class public final Lcom/google/android/gms/internal/fido/zzar;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"

# interfaces
.implements Lcom/google/android/gms/internal/fido/zzbl;


# static fields
.field public static final synthetic zza:I

.field private static volatile zzb:Lcom/google/android/gms/internal/fido/zzai;


# instance fields
.field private final zzc:Ljava/lang/String;

.field private volatile zzd:I

.field private zze:Landroidx/collection/SimpleArrayMap;

.field private zzf:Landroidx/collection/SimpleArrayMap;

.field private zzg:Landroidx/collection/SimpleArrayMap;

.field private volatile zzh:Z

.field private final zzi:Lcom/google/android/gms/internal/fido/zzaj;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/fido/zzai;

    new-instance v1, Lcom/google/android/gms/internal/fido/zzaq;

    invoke-direct {v1}, Lcom/google/android/gms/internal/fido/zzaq;-><init>()V

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/fido/zzai;-><init>(Lcom/google/android/gms/internal/fido/zzaq;)V

    sput-object v0, Lcom/google/android/gms/internal/fido/zzar;->zzb:Lcom/google/android/gms/internal/fido/zzai;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lcom/google/android/gms/internal/fido/zzaj;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    iput p1, p0, Lcom/google/android/gms/internal/fido/zzar;->zzd:I

    const-string p1, "com.google.android.gms.fido"

    iput-object p1, p0, Lcom/google/android/gms/internal/fido/zzar;->zzc:Ljava/lang/String;

    iput-object p4, p0, Lcom/google/android/gms/internal/fido/zzar;->zzi:Lcom/google/android/gms/internal/fido/zzaj;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/google/android/gms/internal/fido/zzar;->zzh:Z

    return-void
.end method


# virtual methods
.method public final zza()Ljava/lang/Object;
    .locals 8

    .line 1
    const-string v0, ""

    invoke-static {}, Lcom/google/android/gms/internal/fido/zzae;->zza()Lcom/google/android/gms/internal/fido/zzae;

    move-result-object v1

    .line 2
    invoke-static {v0, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-eqz v2, :cond_2

    iget v2, p0, Lcom/google/android/gms/internal/fido/zzar;->zzd:I

    if-ne v2, v4, :cond_1

    monitor-enter p0

    :try_start_0
    iget v2, p0, Lcom/google/android/gms/internal/fido/zzar;->zzd:I

    if-ne v2, v4, :cond_0

    iget-object v2, p0, Lcom/google/android/gms/internal/fido/zzar;->zzi:Lcom/google/android/gms/internal/fido/zzaj;

    iget-object v4, p0, Lcom/google/android/gms/internal/fido/zzar;->zzc:Ljava/lang/String;

    .line 3
    invoke-virtual {v2, v1, v4, v0}, Lcom/google/android/gms/internal/fido/zzaj;->zza(Lcom/google/android/gms/internal/fido/zzae;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzap;

    :cond_0
    nop

    .line 4
    throw v3

    .line 6
    :catchall_0
    move-exception v0

    .line 5
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 21
    :cond_1
    nop

    .line 6
    throw v3

    .line 4
    :cond_2
    monitor-enter p0

    :try_start_1
    iget-object v2, p0, Lcom/google/android/gms/internal/fido/zzar;->zzf:Landroidx/collection/SimpleArrayMap;

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v2, :cond_5

    iget-object v2, p0, Lcom/google/android/gms/internal/fido/zzar;->zze:Landroidx/collection/SimpleArrayMap;

    if-nez v2, :cond_3

    move v2, v6

    goto :goto_0

    .line 21
    :cond_3
    move v2, v5

    .line 7
    :goto_0
    invoke-static {v2}, Lcom/google/android/gms/internal/fido/zzbi;->zzf(Z)V

    iget-object v2, p0, Lcom/google/android/gms/internal/fido/zzar;->zzg:Landroidx/collection/SimpleArrayMap;

    if-nez v2, :cond_4

    move v2, v6

    goto :goto_1

    .line 21
    :cond_4
    move v2, v5

    .line 8
    :goto_1
    invoke-static {v2}, Lcom/google/android/gms/internal/fido/zzbi;->zzf(Z)V

    .line 9
    new-instance v2, Landroidx/collection/SimpleArrayMap;

    invoke-direct {v2}, Landroidx/collection/SimpleArrayMap;-><init>()V

    iput-object v2, p0, Lcom/google/android/gms/internal/fido/zzar;->zzf:Landroidx/collection/SimpleArrayMap;

    new-instance v2, Landroidx/collection/SimpleArrayMap;

    .line 10
    invoke-direct {v2}, Landroidx/collection/SimpleArrayMap;-><init>()V

    iput-object v2, p0, Lcom/google/android/gms/internal/fido/zzar;->zze:Landroidx/collection/SimpleArrayMap;

    new-instance v2, Landroidx/collection/SimpleArrayMap;

    .line 11
    invoke-direct {v2}, Landroidx/collection/SimpleArrayMap;-><init>()V

    iput-object v2, p0, Lcom/google/android/gms/internal/fido/zzar;->zzg:Landroidx/collection/SimpleArrayMap;

    :cond_5
    iget-object v2, p0, Lcom/google/android/gms/internal/fido/zzar;->zzf:Landroidx/collection/SimpleArrayMap;

    .line 12
    invoke-virtual {v2, v0}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/fido/zzap;

    if-eqz v2, :cond_8

    .line 13
    invoke-virtual {v2}, Lcom/google/android/gms/internal/fido/zzap;->zza()I

    move-result v2

    iget-object v7, p0, Lcom/google/android/gms/internal/fido/zzar;->zzg:Landroidx/collection/SimpleArrayMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v7, v0, v4}, Landroidx/collection/SimpleArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-le v2, v4, :cond_6

    goto :goto_2

    .line 19
    :cond_6
    iget-object v1, p0, Lcom/google/android/gms/internal/fido/zzar;->zze:Landroidx/collection/SimpleArrayMap;

    .line 20
    invoke-virtual {v1, v0}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Cached flag value should not be null if its version is up to date."

    if-eqz v0, :cond_7

    .line 21
    monitor-exit p0

    return-object v0

    .line 23
    :cond_7
    new-instance v0, Ljava/lang/NullPointerException;

    .line 22
    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 13
    :cond_8
    :goto_2
    iget-object v2, p0, Lcom/google/android/gms/internal/fido/zzar;->zzi:Lcom/google/android/gms/internal/fido/zzaj;

    iget-object v4, p0, Lcom/google/android/gms/internal/fido/zzar;->zzc:Ljava/lang/String;

    .line 14
    invoke-virtual {v2, v1, v4, v0}, Lcom/google/android/gms/internal/fido/zzaj;->zza(Lcom/google/android/gms/internal/fido/zzae;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzap;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/gms/internal/fido/zzar;->zzf:Landroidx/collection/SimpleArrayMap;

    .line 15
    invoke-virtual {v2, v0, v1}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/fido/zzap;

    if-eqz v2, :cond_a

    if-ne v2, v1, :cond_9

    move v5, v6

    goto :goto_3

    .line 22
    :cond_9
    goto :goto_3

    .line 23
    :cond_a
    move v5, v6

    .line 15
    :goto_3
    const-string v2, "PackageVersionCache object should not change in the life of the process."

    .line 16
    invoke-static {v5, v2}, Lcom/google/android/gms/internal/fido/zzbi;->zzg(ZLjava/lang/Object;)V

    iget-object v2, p0, Lcom/google/android/gms/internal/fido/zzar;->zzg:Landroidx/collection/SimpleArrayMap;

    .line 17
    invoke-virtual {v1}, Lcom/google/android/gms/internal/fido/zzap;->zza()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    invoke-static {}, Lcom/google/android/gms/internal/fido/zzae;->zzb()Z

    .line 19
    throw v3

    .line 5
    :catchall_1
    move-exception v0

    .line 23
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw v0
.end method
