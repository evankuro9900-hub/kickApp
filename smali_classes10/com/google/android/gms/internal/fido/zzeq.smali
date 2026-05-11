.class public final Lcom/google/android/gms/internal/fido/zzeq;
.super Lcom/google/android/gms/internal/fido/zzee;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# static fields
.field public static final synthetic zza:I

.field private static final zzb:Ljava/util/Set;

.field private static final zzc:Lcom/google/android/gms/internal/fido/zzdx;

.field private static final zzd:Lcom/google/android/gms/internal/fido/zzen;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x3

    new-array v1, v1, [Lcom/google/android/gms/internal/fido/zzdj;

    const/4 v2, 0x0

    sget-object v3, Lcom/google/android/gms/internal/fido/zzdg;->zza:Lcom/google/android/gms/internal/fido/zzdj;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    sget-object v3, Lcom/google/android/gms/internal/fido/zzdl;->zza:Lcom/google/android/gms/internal/fido/zzdj;

    aput-object v3, v1, v2

    const/4 v2, 0x2

    sget-object v3, Lcom/google/android/gms/internal/fido/zzdm;->zza:Lcom/google/android/gms/internal/fido/zzdj;

    aput-object v3, v1, v2

    .line 2
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 3
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/fido/zzeq;->zzb:Ljava/util/Set;

    sget-object v0, Lcom/google/android/gms/internal/fido/zzeq;->zzb:Ljava/util/Set;

    .line 4
    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzea;->zza(Ljava/util/Set;)Lcom/google/android/gms/internal/fido/zzds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzds;->zza()Lcom/google/android/gms/internal/fido/zzdx;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/fido/zzeq;->zzc:Lcom/google/android/gms/internal/fido/zzdx;

    new-instance v0, Lcom/google/android/gms/internal/fido/zzen;

    .line 5
    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/fido/zzen;-><init>(Lcom/google/android/gms/internal/fido/zzep;)V

    sput-object v0, Lcom/google/android/gms/internal/fido/zzeq;->zzd:Lcom/google/android/gms/internal/fido/zzen;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;ZILjava/util/logging/Level;Ljava/util/Set;Lcom/google/android/gms/internal/fido/zzdx;Lcom/google/android/gms/internal/fido/zzep;)V
    .locals 0

    .line 1
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/fido/zzee;-><init>(Ljava/lang/String;)V

    .line 2
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    const/16 p3, 0x17

    if-le p1, p3, :cond_3

    .line 3
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    const/4 p4, -0x1

    add-int/2addr p1, p4

    :goto_0
    if-ltz p1, :cond_2

    .line 4
    invoke-virtual {p2, p1}, Ljava/lang/String;->charAt(I)C

    move-result p5

    const/16 p6, 0x2e

    if-eq p5, p6, :cond_1

    const/16 p6, 0x24

    if-ne p5, p6, :cond_0

    goto :goto_1

    .line 6
    :cond_0
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    .line 4
    :cond_1
    :goto_1
    move p4, p1

    goto :goto_2

    .line 6
    :cond_2
    nop

    .line 4
    :goto_2
    add-int/lit8 p4, p4, 0x1

    .line 5
    invoke-virtual {p2, p4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    :cond_3
    const-string p1, ""

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    .line 6
    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 p3, 0x0

    invoke-virtual {p1, p3, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic zzb()Lcom/google/android/gms/internal/fido/zzdx;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/fido/zzeq;->zzc:Lcom/google/android/gms/internal/fido/zzdx;

    return-object v0
.end method

.method public static zzc()Lcom/google/android/gms/internal/fido/zzen;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/fido/zzeq;->zzd:Lcom/google/android/gms/internal/fido/zzen;

    return-object v0
.end method

.method static bridge synthetic zzd()Ljava/util/Set;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/fido/zzeq;->zzb:Ljava/util/Set;

    return-object v0
.end method
