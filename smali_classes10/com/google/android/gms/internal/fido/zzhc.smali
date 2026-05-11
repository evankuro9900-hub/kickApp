.class final Lcom/google/android/gms/internal/fido/zzhc;
.super Lcom/google/android/gms/internal/fido/zzgi$zzi;
.source "com.google.android.gms:play-services-fido@@21.2.0"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final zzd:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Ljava/lang/Runnable;)V
    .locals 1

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/fido/zzgi$zzi;-><init>()V

    if-eqz p1, :cond_0

    .line 1
    move-object v0, p1

    check-cast v0, Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/google/android/gms/internal/fido/zzhc;->zzd:Ljava/lang/Runnable;

    return-void

    .line 2
    :cond_0
    const/4 p1, 0x0

    throw p1
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 2
    nop

    .line 3
    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzhc;->zzd:Ljava/lang/Runnable;

    .line 1
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 2
    :catchall_0
    move-exception v0

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/fido/zzgi;->zzl(Ljava/lang/Throwable;)Z

    .line 3
    throw v0
.end method

.method protected final zze()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzhc;->zzd:Ljava/lang/Runnable;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "task=["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
