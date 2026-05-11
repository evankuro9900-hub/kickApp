.class public final Lcom/google/android/gms/internal/fido/zzao;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"

# interfaces
.implements Ljava/lang/Comparable;


# static fields
.field private static final zza:Lcom/google/android/gms/internal/fido/zzam;


# instance fields
.field private final zzb:Ljava/lang/String;

.field private final zzc:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/fido/zzam;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/fido/zzam;-><init>(Lcom/google/android/gms/internal/fido/zzan;)V

    sput-object v0, Lcom/google/android/gms/internal/fido/zzao;->zza:Lcom/google/android/gms/internal/fido/zzam;

    return-void
.end method

.method public static zza()Lcom/google/android/gms/internal/fido/zzam;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/fido/zzao;->zza:Lcom/google/android/gms/internal/fido/zzam;

    return-object v0
.end method

.method static bridge synthetic zzb(Lcom/google/android/gms/internal/fido/zzao;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/internal/fido/zzao;->zzb:Ljava/lang/String;

    const/4 p0, 0x0

    throw p0
.end method

.method static bridge synthetic zzc(Lcom/google/android/gms/internal/fido/zzao;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/google/android/gms/internal/fido/zzao;->zzc:Z

    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    const/4 p1, 0x0

    throw p1
.end method
