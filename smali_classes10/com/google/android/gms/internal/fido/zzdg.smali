.class public final Lcom/google/android/gms/internal/fido/zzdg;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# static fields
.field public static final zza:Lcom/google/android/gms/internal/fido/zzdj;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    const-string v0, "cause"

    const-class v1, Ljava/lang/Throwable;

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/fido/zzdj;->zza(Ljava/lang/String;Ljava/lang/Class;)Lcom/google/android/gms/internal/fido/zzdj;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/fido/zzdg;->zza:Lcom/google/android/gms/internal/fido/zzdj;

    const-class v0, Ljava/lang/Integer;

    .line 2
    const-string v1, "ratelimit_count"

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/fido/zzdj;->zza(Ljava/lang/String;Ljava/lang/Class;)Lcom/google/android/gms/internal/fido/zzdj;

    const-class v0, Ljava/lang/Integer;

    .line 3
    const-string v1, "sampling_count"

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/fido/zzdj;->zza(Ljava/lang/String;Ljava/lang/Class;)Lcom/google/android/gms/internal/fido/zzdj;

    const-class v0, Lcom/google/android/gms/internal/fido/zzdd;

    .line 4
    const-string v1, "ratelimit_period"

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/fido/zzdj;->zza(Ljava/lang/String;Ljava/lang/Class;)Lcom/google/android/gms/internal/fido/zzdj;

    const-class v0, Ljava/lang/Integer;

    .line 5
    const-string/jumbo v1, "skipped"

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/fido/zzdj;->zza(Ljava/lang/String;Ljava/lang/Class;)Lcom/google/android/gms/internal/fido/zzdj;

    new-instance v0, Lcom/google/android/gms/internal/fido/zzde;

    const-class v1, Ljava/lang/Object;

    .line 6
    const-string v2, "group_by"

    const/4 v3, 0x1

    invoke-direct {v0, v2, v1, v3}, Lcom/google/android/gms/internal/fido/zzde;-><init>(Ljava/lang/String;Ljava/lang/Class;Z)V

    const-class v0, Ljava/lang/Boolean;

    .line 7
    const-string v1, "forced"

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/fido/zzdj;->zza(Ljava/lang/String;Ljava/lang/Class;)Lcom/google/android/gms/internal/fido/zzdj;

    new-instance v0, Lcom/google/android/gms/internal/fido/zzdf;

    const-class v1, Lcom/google/android/gms/internal/fido/zzfd;

    .line 8
    const-string/jumbo v2, "tags"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v1, v3}, Lcom/google/android/gms/internal/fido/zzdf;-><init>(Ljava/lang/String;Ljava/lang/Class;Z)V

    const-class v0, Lcom/google/android/gms/internal/fido/zzdk;

    .line 9
    const-string/jumbo v1, "stack_size"

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/fido/zzdj;->zza(Ljava/lang/String;Ljava/lang/Class;)Lcom/google/android/gms/internal/fido/zzdj;

    return-void
.end method
