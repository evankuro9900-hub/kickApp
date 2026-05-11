.class public final Lcom/google/android/gms/internal/fido/zzam;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# instance fields
.field private final zza:Ljava/util/concurrent/ConcurrentMap;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/fido/zzam;->zza:Ljava/util/concurrent/ConcurrentMap;

    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/gms/internal/fido/zzan;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/fido/zzam;->zza:Ljava/util/concurrent/ConcurrentMap;

    return-void
.end method


# virtual methods
.method public final zza(Lcom/google/android/gms/internal/fido/zzae;Ljava/lang/String;Ljava/lang/String;ZZZZLjava/util/Set;)Lcom/google/android/gms/internal/fido/zzao;
    .locals 9

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/fido/zzak;

    const/4 v5, 0x0

    const/4 v7, 0x0

    const-string v2, "com.google.android.gms.fido"

    const-string v3, ""

    const/4 v4, 0x0

    move-object v1, p1

    move v6, p6

    move-object/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Lcom/google/android/gms/internal/fido/zzak;-><init>(Lcom/google/android/gms/internal/fido/zzae;Ljava/lang/String;Ljava/lang/String;ZZZZLjava/util/Set;)V

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzbq;->zza(Lcom/google/android/gms/internal/fido/zzbl;)Lcom/google/android/gms/internal/fido/zzbl;

    move-result-object p1

    new-instance p2, Lcom/google/android/gms/internal/fido/zzal;

    invoke-direct {p2}, Lcom/google/android/gms/internal/fido/zzal;-><init>()V

    iget-object p3, p0, Lcom/google/android/gms/internal/fido/zzam;->zza:Ljava/util/concurrent/ConcurrentMap;

    .line 2
    invoke-interface {p3, v2, p2}, Ljava/util/concurrent/ConcurrentMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/concurrent/atomic/AtomicReference;

    .line 3
    :goto_0
    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [Lcom/google/android/gms/internal/fido/zzao;

    const/4 p4, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p3, :cond_2

    array-length v2, p3

    if-nez v2, :cond_0

    goto :goto_1

    .line 11
    :cond_0
    nop

    .line 5
    aget-object v3, p3, v1

    .line 6
    invoke-static {v3}, Lcom/google/android/gms/internal/fido/zzao;->zzb(Lcom/google/android/gms/internal/fido/zzao;)Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    add-int/lit8 v3, v2, 0x1

    .line 7
    invoke-interface {p1}, Lcom/google/android/gms/internal/fido/zzbl;->zza()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/fido/zzao;

    .line 8
    new-array v3, v3, [Lcom/google/android/gms/internal/fido/zzao;

    .line 9
    aput-object v4, v3, v1

    .line 10
    invoke-static {p3, v1, v3, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_2

    :cond_1
    move-object v4, v3

    move-object v3, p4

    goto :goto_2

    .line 4
    :cond_2
    :goto_1
    invoke-interface {p1}, Lcom/google/android/gms/internal/fido/zzbl;->zza()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/google/android/gms/internal/fido/zzao;

    new-array v0, v0, [Lcom/google/android/gms/internal/fido/zzao;

    aput-object v3, v0, v1

    move-object v4, v3

    move-object v3, v0

    :goto_2
    if-eqz v3, :cond_5

    .line 11
    :cond_3
    invoke-static {p2, p3, v3}, Landroidx/compose/animation/core/MutatorMutex$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p3, :cond_3

    goto :goto_0

    :cond_5
    :goto_3
    if-nez v3, :cond_6

    .line 13
    invoke-static {v4}, Lcom/google/android/gms/internal/fido/zzao;->zzc(Lcom/google/android/gms/internal/fido/zzao;)Z

    return-object v4

    .line 12
    :cond_6
    throw p4
.end method
