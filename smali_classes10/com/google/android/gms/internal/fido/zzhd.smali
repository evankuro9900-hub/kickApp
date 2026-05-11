.class final Lcom/google/android/gms/internal/fido/zzhd;
.super Lcom/google/android/gms/internal/fido/zzha;
.source "com.google.android.gms:play-services-fido@@21.2.0"

# interfaces
.implements Lcom/google/android/gms/internal/fido/zzgz;


# instance fields
.field final zza:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method constructor <init>(Ljava/util/concurrent/ScheduledExecutorService;)V
    .locals 1

    .line 1
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/fido/zzha;-><init>(Ljava/util/concurrent/ExecutorService;)V

    if-eqz p1, :cond_0

    .line 2
    move-object v0, p1

    check-cast v0, Ljava/util/concurrent/ScheduledExecutorService;

    iput-object p1, p0, Lcom/google/android/gms/internal/fido/zzhd;->zza:Ljava/util/concurrent/ScheduledExecutorService;

    return-void

    .line 3
    :cond_0
    const/4 p1, 0x0

    throw p1
.end method


# virtual methods
.method public final bridge synthetic schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzhd;->zza:Ljava/util/concurrent/ScheduledExecutorService;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/google/android/gms/internal/fido/zzhg;->zzn(Ljava/lang/Runnable;Ljava/lang/Object;)Lcom/google/android/gms/internal/fido/zzhg;

    move-result-object p1

    .line 2
    invoke-interface {v0, p1, p2, p3, p4}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p2

    .line 3
    new-instance p3, Lcom/google/android/gms/internal/fido/zzhb;

    invoke-direct {p3, p1, p2}, Lcom/google/android/gms/internal/fido/zzhb;-><init>(Lcom/google/android/gms/internal/fido/zzgy;Ljava/util/concurrent/ScheduledFuture;)V

    return-object p3
.end method

.method public final bridge synthetic schedule(Ljava/util/concurrent/Callable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    .locals 1

    .line 4
    new-instance v0, Lcom/google/android/gms/internal/fido/zzhg;

    .line 5
    invoke-direct {v0, p1}, Lcom/google/android/gms/internal/fido/zzhg;-><init>(Ljava/util/concurrent/Callable;)V

    iget-object p1, p0, Lcom/google/android/gms/internal/fido/zzhd;->zza:Ljava/util/concurrent/ScheduledExecutorService;

    .line 6
    invoke-interface {p1, v0, p2, p3, p4}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p1

    .line 7
    new-instance p2, Lcom/google/android/gms/internal/fido/zzhb;

    invoke-direct {p2, v0, p1}, Lcom/google/android/gms/internal/fido/zzhb;-><init>(Lcom/google/android/gms/internal/fido/zzgy;Ljava/util/concurrent/ScheduledFuture;)V

    return-object p2
.end method

.method public final bridge synthetic scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    .locals 7

    .line 1
    new-instance v1, Lcom/google/android/gms/internal/fido/zzhc;

    invoke-direct {v1, p1}, Lcom/google/android/gms/internal/fido/zzhc;-><init>(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzhd;->zza:Ljava/util/concurrent/ScheduledExecutorService;

    .line 2
    move-wide v2, p2

    move-wide v4, p4

    move-object v6, p6

    invoke-interface/range {v0 .. v6}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p1

    .line 3
    new-instance p2, Lcom/google/android/gms/internal/fido/zzhb;

    invoke-direct {p2, v1, p1}, Lcom/google/android/gms/internal/fido/zzhb;-><init>(Lcom/google/android/gms/internal/fido/zzgy;Ljava/util/concurrent/ScheduledFuture;)V

    return-object p2
.end method

.method public final bridge synthetic scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    .locals 7

    .line 1
    new-instance v1, Lcom/google/android/gms/internal/fido/zzhc;

    invoke-direct {v1, p1}, Lcom/google/android/gms/internal/fido/zzhc;-><init>(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzhd;->zza:Ljava/util/concurrent/ScheduledExecutorService;

    .line 2
    move-wide v2, p2

    move-wide v4, p4

    move-object v6, p6

    invoke-interface/range {v0 .. v6}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p1

    .line 3
    new-instance p2, Lcom/google/android/gms/internal/fido/zzhb;

    invoke-direct {p2, v1, p1}, Lcom/google/android/gms/internal/fido/zzhb;-><init>(Lcom/google/android/gms/internal/fido/zzgy;Ljava/util/concurrent/ScheduledFuture;)V

    return-object p2
.end method
