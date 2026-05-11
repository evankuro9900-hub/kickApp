.class public final enum Lcom/google/android/gms/internal/fido/zzdk;
.super Ljava/lang/Enum;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# static fields
.field public static final enum zza:Lcom/google/android/gms/internal/fido/zzdk;

.field public static final enum zzb:Lcom/google/android/gms/internal/fido/zzdk;

.field public static final enum zzc:Lcom/google/android/gms/internal/fido/zzdk;

.field public static final enum zzd:Lcom/google/android/gms/internal/fido/zzdk;

.field public static final enum zze:Lcom/google/android/gms/internal/fido/zzdk;

.field private static final synthetic zzf:[Lcom/google/android/gms/internal/fido/zzdk;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/fido/zzdk;

    const/16 v1, 0xa

    const-string v2, "SMALL"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/google/android/gms/internal/fido/zzdk;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/google/android/gms/internal/fido/zzdk;->zza:Lcom/google/android/gms/internal/fido/zzdk;

    new-instance v0, Lcom/google/android/gms/internal/fido/zzdk;

    .line 2
    const-string v1, "MEDIUM"

    const/4 v2, 0x1

    const/16 v4, 0x14

    invoke-direct {v0, v1, v2, v4}, Lcom/google/android/gms/internal/fido/zzdk;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/google/android/gms/internal/fido/zzdk;->zzb:Lcom/google/android/gms/internal/fido/zzdk;

    new-instance v0, Lcom/google/android/gms/internal/fido/zzdk;

    .line 3
    const-string v1, "LARGE"

    const/4 v2, 0x2

    const/16 v4, 0x32

    invoke-direct {v0, v1, v2, v4}, Lcom/google/android/gms/internal/fido/zzdk;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/google/android/gms/internal/fido/zzdk;->zzc:Lcom/google/android/gms/internal/fido/zzdk;

    new-instance v0, Lcom/google/android/gms/internal/fido/zzdk;

    .line 4
    const-string v1, "FULL"

    const/4 v2, 0x3

    const/4 v4, -0x1

    invoke-direct {v0, v1, v2, v4}, Lcom/google/android/gms/internal/fido/zzdk;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/google/android/gms/internal/fido/zzdk;->zzd:Lcom/google/android/gms/internal/fido/zzdk;

    new-instance v0, Lcom/google/android/gms/internal/fido/zzdk;

    .line 5
    const-string v1, "NONE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v3}, Lcom/google/android/gms/internal/fido/zzdk;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/google/android/gms/internal/fido/zzdk;->zze:Lcom/google/android/gms/internal/fido/zzdk;

    sget-object v0, Lcom/google/android/gms/internal/fido/zzdk;->zza:Lcom/google/android/gms/internal/fido/zzdk;

    sget-object v1, Lcom/google/android/gms/internal/fido/zzdk;->zzb:Lcom/google/android/gms/internal/fido/zzdk;

    sget-object v2, Lcom/google/android/gms/internal/fido/zzdk;->zzc:Lcom/google/android/gms/internal/fido/zzdk;

    sget-object v3, Lcom/google/android/gms/internal/fido/zzdk;->zzd:Lcom/google/android/gms/internal/fido/zzdk;

    sget-object v4, Lcom/google/android/gms/internal/fido/zzdk;->zze:Lcom/google/android/gms/internal/fido/zzdk;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/google/android/gms/internal/fido/zzdk;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/fido/zzdk;->zzf:[Lcom/google/android/gms/internal/fido/zzdk;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static values()[Lcom/google/android/gms/internal/fido/zzdk;
    .locals 1

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/fido/zzdk;->zzf:[Lcom/google/android/gms/internal/fido/zzdk;

    invoke-virtual {v0}, [Lcom/google/android/gms/internal/fido/zzdk;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/gms/internal/fido/zzdk;

    return-object v0
.end method
