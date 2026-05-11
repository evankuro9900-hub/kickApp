.class public final Lcom/google/android/gms/internal/fido/zzhy;
.super Lcom/google/android/gms/internal/fido/zzih;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# instance fields
.field private final zza:Lcom/google/android/gms/internal/fido/zzcb;

.field private final zzb:I


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/fido/zzcb;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/fido/zzhx;
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/fido/zzih;-><init>()V

    if-eqz p1, :cond_3

    move-object v0, p1

    check-cast v0, Lcom/google/android/gms/internal/fido/zzcb;

    iput-object p1, p0, Lcom/google/android/gms/internal/fido/zzhy;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    const/4 p1, 0x0

    move v0, p1

    :goto_0
    iget-object v1, p0, Lcom/google/android/gms/internal/fido/zzhy;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    .line 2
    invoke-virtual {v1}, Lcom/google/android/gms/internal/fido/zzcb;->size()I

    move-result v1

    if-ge p1, v1, :cond_1

    iget-object v1, p0, Lcom/google/android/gms/internal/fido/zzhy;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    .line 3
    invoke-virtual {v1, p1}, Lcom/google/android/gms/internal/fido/zzcb;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/fido/zzih;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/fido/zzih;->zzb()I

    move-result v1

    if-ge v0, v1, :cond_0

    move v0, v1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/google/android/gms/internal/fido/zzhy;->zzb:I

    const/16 p1, 0x8

    if-gt v0, p1, :cond_2

    .line 5
    return-void

    .line 3
    :cond_2
    new-instance p1, Lcom/google/android/gms/internal/fido/zzhx;

    .line 4
    const-string v0, "Exceeded cutoff limit for max depth of cbor value"

    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/fido/zzhx;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    nop

    .line 5
    const/4 p1, 0x0

    throw p1
.end method


# virtual methods
.method public final bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 4

    .line 1
    check-cast p1, Lcom/google/android/gms/internal/fido/zzih;

    .line 2
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzih;->zza()I

    move-result v0

    const/16 v1, -0x80

    invoke-static {v1}, Lcom/google/android/gms/internal/fido/zzhy;->zzd(B)I

    move-result v2

    if-eq v2, v0, :cond_0

    .line 3
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzih;->zza()I

    move-result p1

    invoke-static {v1}, Lcom/google/android/gms/internal/fido/zzhy;->zzd(B)I

    move-result v0

    sub-int/2addr v0, p1

    goto :goto_1

    .line 4
    :cond_0
    check-cast p1, Lcom/google/android/gms/internal/fido/zzhy;

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzhy;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    .line 5
    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzcb;->size()I

    move-result v0

    iget-object v1, p1, Lcom/google/android/gms/internal/fido/zzhy;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/fido/zzcb;->size()I

    move-result v1

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzhy;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    .line 10
    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzcb;->size()I

    move-result v0

    iget-object p1, p1, Lcom/google/android/gms/internal/fido/zzhy;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzcb;->size()I

    move-result p1

    sub-int/2addr v0, p1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/google/android/gms/internal/fido/zzhy;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    .line 6
    invoke-virtual {v2}, Lcom/google/android/gms/internal/fido/zzcb;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    iget-object v2, p0, Lcom/google/android/gms/internal/fido/zzhy;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    .line 7
    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/fido/zzcb;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/fido/zzih;

    .line 8
    iget-object v3, p1, Lcom/google/android/gms/internal/fido/zzhy;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    invoke-virtual {v3, v1}, Lcom/google/android/gms/internal/fido/zzcb;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/fido/zzih;

    .line 9
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/fido/zzih;->compareTo(Ljava/lang/Object;)I

    move-result v2

    if-eqz v2, :cond_2

    move v0, v2

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    nop

    .line 3
    :goto_1
    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    .line 1
    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    return v0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_2

    return v0

    :cond_2
    check-cast p1, Lcom/google/android/gms/internal/fido/zzhy;

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzhy;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    iget-object p1, p1, Lcom/google/android/gms/internal/fido/zzhy;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    .line 2
    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/fido/zzcb;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .locals 2

    .line 1
    const/16 v0, -0x80

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzhy;->zzd(B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/internal/fido/zzhy;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 2
    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzhy;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzcb;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "[]"

    return-object v0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/google/android/gms/internal/fido/zzhy;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 3
    check-cast v4, Lcom/google/android/gms/internal/fido/zzih;

    .line 4
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "\n"

    const-string v6, "\n  "

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 5
    const-string v1, ",\n  "

    invoke-static {v1}, Lcom/google/android/gms/internal/fido/zzba;->zza(Ljava/lang/String;)Lcom/google/android/gms/internal/fido/zzba;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[\n  "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/google/android/gms/internal/fido/zzba;->zzc(Ljava/lang/StringBuilder;Ljava/util/Iterator;)Ljava/lang/StringBuilder;

    .line 7
    const-string v0, "\n]"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected final zza()I
    .locals 1

    const/16 v0, -0x80

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzhy;->zzd(B)I

    move-result v0

    return v0
.end method

.method protected final zzb()I
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/fido/zzhy;->zzb:I

    return v0
.end method
