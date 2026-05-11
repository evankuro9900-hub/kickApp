.class final Lcom/google/android/gms/internal/fido/zzgi$zzj;
.super Lcom/google/android/gms/internal/fido/zzgi$zza;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# static fields
.field static final zza:Lsun/misc/Unsafe;

.field static final zzb:J

.field static final zzc:J

.field static final zzd:J

.field static final zze:J

.field static final zzf:J


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    :try_start_0
    invoke-static {}, Lsun/misc/Unsafe;->getUnsafe()Lsun/misc/Unsafe;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 9
    :catch_0
    move-exception v0

    .line 2
    :try_start_1
    new-instance v0, Lcom/google/android/gms/internal/fido/zzgi$zzj$1;

    invoke-direct {v0}, Lcom/google/android/gms/internal/fido/zzgi$zzj$1;-><init>()V

    .line 3
    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedExceptionAction;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lsun/misc/Unsafe;
    :try_end_1
    .catch Ljava/security/PrivilegedActionException; {:try_start_1 .. :try_end_1} :catch_2

    .line 1
    :goto_0
    :try_start_2
    const-class v1, Lcom/google/android/gms/internal/fido/zzgi;

    const-string/jumbo v2, "waiters"

    .line 5
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v0, v2}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    sput-wide v2, Lcom/google/android/gms/internal/fido/zzgi$zzj;->zzc:J

    const-string v2, "listeners"

    .line 6
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v0, v2}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    sput-wide v2, Lcom/google/android/gms/internal/fido/zzgi$zzj;->zzb:J

    const-string/jumbo v2, "value"

    .line 7
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v0, v1}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v1

    sput-wide v1, Lcom/google/android/gms/internal/fido/zzgi$zzj;->zzd:J

    const-class v1, Lcom/google/android/gms/internal/fido/zzgi$zzk;

    const-string/jumbo v2, "thread"

    .line 8
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v0, v1}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v1

    sput-wide v1, Lcom/google/android/gms/internal/fido/zzgi$zzj;->zze:J

    const-class v1, Lcom/google/android/gms/internal/fido/zzgi$zzk;

    const-string v2, "next"

    .line 9
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v0, v1}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v1

    sput-wide v1, Lcom/google/android/gms/internal/fido/zzgi$zzj;->zzf:J

    sput-object v0, Lcom/google/android/gms/internal/fido/zzgi$zzj;->zza:Lsun/misc/Unsafe;
    :try_end_2
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_1

    return-void

    .line 4
    :catch_1
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    .line 10
    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 3
    :catch_2
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    .line 4
    invoke-virtual {v0}, Ljava/security/PrivilegedActionException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    const-string v2, "Could not initialize intrinsics"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    throw v0
.end method

.method synthetic constructor <init>(Lcom/google/android/gms/internal/fido/zzgl;)V
    .locals 0

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/fido/zzgi$zza;-><init>(Lcom/google/android/gms/internal/fido/zzgl;)V

    return-void
.end method


# virtual methods
.method final zza(Lcom/google/android/gms/internal/fido/zzgi;Lcom/google/android/gms/internal/fido/zzgi$zze;)Lcom/google/android/gms/internal/fido/zzgi$zze;
    .locals 6

    .line 1
    nop

    :goto_0
    invoke-static {p1}, Lcom/google/android/gms/internal/fido/zzgi;->zzb(Lcom/google/android/gms/internal/fido/zzgi;)Lcom/google/android/gms/internal/fido/zzgi$zze;

    move-result-object v4

    if-ne p2, v4, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lcom/google/android/gms/internal/fido/zzgi$zzj;->zza:Lsun/misc/Unsafe;

    sget-wide v2, Lcom/google/android/gms/internal/fido/zzgi$zzj;->zzb:J

    .line 2
    move-object v1, p1

    move-object v5, p2

    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/fido/zzgk;->zza(Lsun/misc/Unsafe;Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1
    :goto_1
    return-object v4

    .line 2
    :cond_1
    move-object p1, v1

    move-object p2, v5

    goto :goto_0
.end method

.method final zzb(Lcom/google/android/gms/internal/fido/zzgi;Lcom/google/android/gms/internal/fido/zzgi$zzk;)Lcom/google/android/gms/internal/fido/zzgi$zzk;
    .locals 2

    .line 1
    nop

    :cond_0
    invoke-static {p1}, Lcom/google/android/gms/internal/fido/zzgi;->zzc(Lcom/google/android/gms/internal/fido/zzgi;)Lcom/google/android/gms/internal/fido/zzgi$zzk;

    move-result-object v0

    if-ne p2, v0, :cond_1

    goto :goto_0

    .line 2
    :cond_1
    invoke-virtual {p0, p1, v0, p2}, Lcom/google/android/gms/internal/fido/zzgi$zzj;->zzf(Lcom/google/android/gms/internal/fido/zzgi;Lcom/google/android/gms/internal/fido/zzgi$zzk;Lcom/google/android/gms/internal/fido/zzgi$zzk;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1
    :goto_0
    return-object v0
.end method

.method final zzc(Lcom/google/android/gms/internal/fido/zzgi$zzk;Lcom/google/android/gms/internal/fido/zzgi$zzk;)V
    .locals 3

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/fido/zzgi$zzj;->zza:Lsun/misc/Unsafe;

    sget-wide v1, Lcom/google/android/gms/internal/fido/zzgi$zzj;->zzf:J

    invoke-virtual {v0, p1, v1, v2, p2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void
.end method

.method final zzd(Lcom/google/android/gms/internal/fido/zzgi$zzk;Ljava/lang/Thread;)V
    .locals 3

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/fido/zzgi$zzj;->zza:Lsun/misc/Unsafe;

    sget-wide v1, Lcom/google/android/gms/internal/fido/zzgi$zzj;->zze:J

    invoke-virtual {v0, p1, v1, v2, p2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void
.end method

.method final zze(Lcom/google/android/gms/internal/fido/zzgi;Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 6

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/fido/zzgi$zzj;->zza:Lsun/misc/Unsafe;

    sget-wide v2, Lcom/google/android/gms/internal/fido/zzgi$zzj;->zzd:J

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/fido/zzgk;->zza(Lsun/misc/Unsafe;Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method final zzf(Lcom/google/android/gms/internal/fido/zzgi;Lcom/google/android/gms/internal/fido/zzgi$zzk;Lcom/google/android/gms/internal/fido/zzgi$zzk;)Z
    .locals 6

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/fido/zzgi$zzj;->zza:Lsun/misc/Unsafe;

    sget-wide v2, Lcom/google/android/gms/internal/fido/zzgi$zzj;->zzc:J

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/fido/zzgk;->zza(Lsun/misc/Unsafe;Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
