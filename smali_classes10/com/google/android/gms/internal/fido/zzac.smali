.class public final synthetic Lcom/google/android/gms/internal/fido/zzac;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"

# interfaces
.implements Lcom/google/android/gms/internal/fido/zzbl;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final zza()Ljava/lang/Object;
    .locals 1

    sget v0, Lcom/google/android/gms/internal/fido/zzae;->zza:I

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/fido/zzad;

    invoke-direct {v0}, Lcom/google/android/gms/internal/fido/zzad;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    .line 2
    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzhe;->zza(Ljava/util/concurrent/ScheduledExecutorService;)Lcom/google/android/gms/internal/fido/zzgz;

    move-result-object v0

    return-object v0
.end method
