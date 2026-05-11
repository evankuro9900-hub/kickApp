.class final Lcom/google/android/gms/internal/fido/zzem;
.super Lcom/google/android/gms/internal/fido/zzer;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# static fields
.field private static final zza:Lcom/google/android/gms/internal/fido/zzem;


# instance fields
.field private final zzb:Ljava/util/concurrent/atomic/AtomicReference;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/fido/zzem;

    invoke-static {}, Lcom/google/android/gms/internal/fido/zzer;->zze()Lcom/google/android/gms/internal/fido/zzer;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/fido/zzem;-><init>(Lcom/google/android/gms/internal/fido/zzer;)V

    sput-object v0, Lcom/google/android/gms/internal/fido/zzem;->zza:Lcom/google/android/gms/internal/fido/zzem;

    return-void
.end method

.method constructor <init>(Lcom/google/android/gms/internal/fido/zzer;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/fido/zzer;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/fido/zzem;->zzb:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method public static final zzb()Lcom/google/android/gms/internal/fido/zzem;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/fido/zzem;->zza:Lcom/google/android/gms/internal/fido/zzem;

    return-object v0
.end method


# virtual methods
.method public final zza()Lcom/google/android/gms/internal/fido/zzdp;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzem;->zzb:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fido/zzer;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzer;->zza()Lcom/google/android/gms/internal/fido/zzdp;

    move-result-object v0

    return-object v0
.end method

.method public final zzc()Lcom/google/android/gms/internal/fido/zzfd;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzem;->zzb:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fido/zzer;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzer;->zzc()Lcom/google/android/gms/internal/fido/zzfd;

    move-result-object v0

    return-object v0
.end method

.method public final zzd(Ljava/lang/String;Ljava/util/logging/Level;Z)Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzem;->zzb:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/fido/zzer;

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/android/gms/internal/fido/zzer;->zzd(Ljava/lang/String;Ljava/util/logging/Level;Z)Z

    const/4 p1, 0x0

    return p1
.end method
