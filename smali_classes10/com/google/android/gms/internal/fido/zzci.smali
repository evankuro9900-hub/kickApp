.class public final Lcom/google/android/gms/internal/fido/zzci;
.super Lcom/google/android/gms/internal/fido/zzcc;
.source "com.google.android.gms:play-services-fido@@21.2.0"

# interfaces
.implements Ljava/util/NavigableMap;


# static fields
.field public static final synthetic zzb:I

.field private static final zzc:Ljava/util/Comparator;

.field private static final zzd:Lcom/google/android/gms/internal/fido/zzci;


# instance fields
.field private final transient zze:Lcom/google/android/gms/internal/fido/zzcu;

.field private final transient zzf:Lcom/google/android/gms/internal/fido/zzcb;

.field private final transient zzg:Lcom/google/android/gms/internal/fido/zzci;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/fido/zzcp;->zza:Lcom/google/android/gms/internal/fido/zzcp;

    sput-object v0, Lcom/google/android/gms/internal/fido/zzci;->zzc:Ljava/util/Comparator;

    new-instance v1, Lcom/google/android/gms/internal/fido/zzci;

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzcj;->zzs(Ljava/util/Comparator;)Lcom/google/android/gms/internal/fido/zzcu;

    move-result-object v0

    sget v2, Lcom/google/android/gms/internal/fido/zzcb;->zzd:I

    .line 2
    sget-object v2, Lcom/google/android/gms/internal/fido/zzcs;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    const/4 v3, 0x0

    invoke-direct {v1, v0, v2, v3}, Lcom/google/android/gms/internal/fido/zzci;-><init>(Lcom/google/android/gms/internal/fido/zzcu;Lcom/google/android/gms/internal/fido/zzcb;Lcom/google/android/gms/internal/fido/zzci;)V

    sput-object v1, Lcom/google/android/gms/internal/fido/zzci;->zzd:Lcom/google/android/gms/internal/fido/zzci;

    return-void
.end method

.method constructor <init>(Lcom/google/android/gms/internal/fido/zzcu;Lcom/google/android/gms/internal/fido/zzcb;Lcom/google/android/gms/internal/fido/zzci;)V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/gms/internal/fido/zzcc;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/fido/zzci;->zze:Lcom/google/android/gms/internal/fido/zzcu;

    iput-object p2, p0, Lcom/google/android/gms/internal/fido/zzci;->zzf:Lcom/google/android/gms/internal/fido/zzcb;

    iput-object p3, p0, Lcom/google/android/gms/internal/fido/zzci;->zzg:Lcom/google/android/gms/internal/fido/zzci;

    return-void
.end method

.method static bridge synthetic zze(Lcom/google/android/gms/internal/fido/zzci;)Lcom/google/android/gms/internal/fido/zzcb;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/internal/fido/zzci;->zzf:Lcom/google/android/gms/internal/fido/zzcb;

    return-object p0
.end method

.method public static zzf(Ljava/util/Map;)Lcom/google/android/gms/internal/fido/zzci;
    .locals 11

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/fido/zzci;->zzc:Ljava/util/Comparator;

    check-cast v0, Lcom/google/android/gms/internal/fido/zzcr;

    .line 2
    move-object v1, p0

    check-cast v1, Ljava/util/SortedMap;

    .line 3
    invoke-interface {v1}, Ljava/util/SortedMap;->comparator()Ljava/util/Comparator;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    sget-object v1, Lcom/google/android/gms/internal/fido/zzci;->zzc:Ljava/util/Comparator;

    if-ne v0, v1, :cond_0

    move v1, v2

    goto :goto_0

    .line 11
    :cond_0
    move v1, v3

    goto :goto_0

    .line 4
    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 5
    :goto_0
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    sget-object v4, Lcom/google/android/gms/internal/fido/zzci;->zza:[Ljava/util/Map$Entry;

    .line 6
    instance-of v5, p0, Ljava/util/Collection;

    const/4 v6, 0x0

    if-eqz v5, :cond_2

    .line 7
    check-cast p0, Ljava/util/Collection;

    goto :goto_2

    .line 8
    :cond_2
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v5, Ljava/util/ArrayList;

    .line 9
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_7

    .line 10
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 11
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    move-object p0, v5

    .line 12
    :goto_2
    invoke-interface {p0, v4}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    .line 13
    check-cast p0, [Ljava/util/Map$Entry;

    .line 14
    array-length v4, p0

    packed-switch v4, :pswitch_data_0

    new-array v5, v4, [Ljava/lang/Object;

    new-array v7, v4, [Ljava/lang/Object;

    if-eqz v1, :cond_4

    goto :goto_3

    .line 40
    :pswitch_0
    nop

    .line 15
    aget-object p0, p0, v3

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map$Entry;

    .line 16
    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    new-instance v2, Lcom/google/android/gms/internal/fido/zzci;

    .line 17
    new-instance v3, Lcom/google/android/gms/internal/fido/zzcu;

    .line 18
    invoke-static {v1}, Lcom/google/android/gms/internal/fido/zzcb;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/fido/zzcb;

    move-result-object v1

    check-cast v0, Ljava/util/Comparator;

    invoke-direct {v3, v1, v0}, Lcom/google/android/gms/internal/fido/zzcu;-><init>(Lcom/google/android/gms/internal/fido/zzcb;Ljava/util/Comparator;)V

    .line 19
    invoke-static {p0}, Lcom/google/android/gms/internal/fido/zzcb;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/fido/zzcb;

    move-result-object p0

    invoke-direct {v2, v3, p0, v6}, Lcom/google/android/gms/internal/fido/zzci;-><init>(Lcom/google/android/gms/internal/fido/zzcu;Lcom/google/android/gms/internal/fido/zzcb;Lcom/google/android/gms/internal/fido/zzci;)V

    goto/16 :goto_5

    .line 20
    :pswitch_1
    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzci;->zzg(Ljava/util/Comparator;)Lcom/google/android/gms/internal/fido/zzci;

    move-result-object v2

    goto/16 :goto_5

    .line 14
    :goto_3
    if-ge v3, v4, :cond_6

    .line 21
    aget-object v1, p0, v3

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 22
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    .line 23
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 24
    invoke-static {v2, v1}, Lcom/google/android/gms/internal/fido/zzbt;->zza(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 25
    aput-object v2, v5, v3

    .line 26
    aput-object v1, v7, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 44
    :cond_4
    new-instance v1, Lcom/google/android/gms/internal/fido/zzcf;

    invoke-direct {v1, v0}, Lcom/google/android/gms/internal/fido/zzcf;-><init>(Ljava/util/Comparator;)V

    .line 27
    invoke-static {p0, v3, v4, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;IILjava/util/Comparator;)V

    .line 28
    aget-object v1, p0, v3

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 29
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    .line 30
    aput-object v8, v5, v3

    .line 31
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    aput-object v1, v7, v3

    .line 32
    aget-object v3, v5, v3

    invoke-static {v3, v1}, Lcom/google/android/gms/internal/fido/zzbt;->zza(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_4
    if-ge v2, v4, :cond_6

    add-int/lit8 v1, v2, -0x1

    .line 33
    aget-object v1, p0, v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 34
    aget-object v3, p0, v2

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 35
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    .line 36
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    .line 37
    invoke-static {v9, v10}, Lcom/google/android/gms/internal/fido/zzbt;->zza(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 38
    aput-object v9, v5, v2

    .line 39
    aput-object v10, v7, v2

    .line 40
    invoke-interface {v0, v8, v9}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v8

    if-eqz v8, :cond_5

    add-int/lit8 v2, v2, 0x1

    move-object v8, v9

    goto :goto_4

    .line 47
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 45
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Multiple entries with same key: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " and "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 46
    throw p0

    .line 26
    :cond_6
    new-instance v2, Lcom/google/android/gms/internal/fido/zzci;

    .line 41
    new-instance p0, Lcom/google/android/gms/internal/fido/zzcu;

    .line 42
    invoke-static {v5, v4}, Lcom/google/android/gms/internal/fido/zzcb;->zzh([Ljava/lang/Object;I)Lcom/google/android/gms/internal/fido/zzcb;

    move-result-object v1

    .line 43
    invoke-direct {p0, v1, v0}, Lcom/google/android/gms/internal/fido/zzcu;-><init>(Lcom/google/android/gms/internal/fido/zzcb;Ljava/util/Comparator;)V

    .line 44
    invoke-static {v7, v4}, Lcom/google/android/gms/internal/fido/zzcb;->zzh([Ljava/lang/Object;I)Lcom/google/android/gms/internal/fido/zzcb;

    move-result-object v0

    invoke-direct {v2, p0, v0, v6}, Lcom/google/android/gms/internal/fido/zzci;-><init>(Lcom/google/android/gms/internal/fido/zzcu;Lcom/google/android/gms/internal/fido/zzcb;Lcom/google/android/gms/internal/fido/zzci;)V

    :goto_5
    return-object v2

    .line 11
    :cond_7
    nop

    .line 47
    throw v6

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static zzg(Ljava/util/Comparator;)Lcom/google/android/gms/internal/fido/zzci;
    .locals 3

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/fido/zzcp;->zza:Lcom/google/android/gms/internal/fido/zzcp;

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/google/android/gms/internal/fido/zzci;->zzd:Lcom/google/android/gms/internal/fido/zzci;

    return-object p0

    :cond_0
    new-instance v0, Lcom/google/android/gms/internal/fido/zzci;

    .line 2
    invoke-static {p0}, Lcom/google/android/gms/internal/fido/zzcj;->zzs(Ljava/util/Comparator;)Lcom/google/android/gms/internal/fido/zzcu;

    move-result-object p0

    sget v1, Lcom/google/android/gms/internal/fido/zzcb;->zzd:I

    .line 3
    sget-object v1, Lcom/google/android/gms/internal/fido/zzcs;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lcom/google/android/gms/internal/fido/zzci;-><init>(Lcom/google/android/gms/internal/fido/zzcu;Lcom/google/android/gms/internal/fido/zzcb;Lcom/google/android/gms/internal/fido/zzci;)V

    return-object v0
.end method

.method static bridge synthetic zzk(Lcom/google/android/gms/internal/fido/zzci;)Lcom/google/android/gms/internal/fido/zzcu;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/internal/fido/zzci;->zze:Lcom/google/android/gms/internal/fido/zzcu;

    return-object p0
.end method

.method private final zzl(II)Lcom/google/android/gms/internal/fido/zzci;
    .locals 3

    .line 1
    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/google/android/gms/internal/fido/zzci;->zzf:Lcom/google/android/gms/internal/fido/zzcb;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzcb;->size()I

    move-result p1

    if-eq p2, p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 3
    :cond_0
    return-object p0

    .line 2
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzci;->zze:Lcom/google/android/gms/internal/fido/zzcu;

    .line 1
    if-ne p1, p2, :cond_2

    iget-object p1, v0, Lcom/google/android/gms/internal/fido/zzcj;->zza:Ljava/util/Comparator;

    .line 2
    invoke-static {p1}, Lcom/google/android/gms/internal/fido/zzci;->zzg(Ljava/util/Comparator;)Lcom/google/android/gms/internal/fido/zzci;

    move-result-object p1

    return-object p1

    :cond_2
    iget-object v1, p0, Lcom/google/android/gms/internal/fido/zzci;->zzf:Lcom/google/android/gms/internal/fido/zzcb;

    new-instance v2, Lcom/google/android/gms/internal/fido/zzci;

    .line 3
    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/fido/zzcu;->zzw(II)Lcom/google/android/gms/internal/fido/zzcu;

    move-result-object v0

    invoke-virtual {v1, p1, p2}, Lcom/google/android/gms/internal/fido/zzcb;->zzg(II)Lcom/google/android/gms/internal/fido/zzcb;

    move-result-object p1

    const/4 p2, 0x0

    invoke-direct {v2, v0, p1, p2}, Lcom/google/android/gms/internal/fido/zzci;-><init>(Lcom/google/android/gms/internal/fido/zzcu;Lcom/google/android/gms/internal/fido/zzcb;Lcom/google/android/gms/internal/fido/zzci;)V

    return-object v2
.end method


# virtual methods
.method public final ceilingEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;
    .locals 1

    .line 1
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/fido/zzci;->zzj(Ljava/lang/Object;Z)Lcom/google/android/gms/internal/fido/zzci;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzci;->firstEntry()Ljava/util/Map$Entry;

    move-result-object p1

    return-object p1
.end method

.method public final ceilingKey(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/fido/zzci;->ceilingEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/internal/fido/zzcn;->zza(Ljava/util/Map$Entry;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final comparator()Ljava/util/Comparator;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzci;->zze:Lcom/google/android/gms/internal/fido/zzcu;

    iget-object v0, v0, Lcom/google/android/gms/internal/fido/zzcj;->zza:Ljava/util/Comparator;

    return-object v0
.end method

.method public final synthetic descendingKeySet()Ljava/util/NavigableSet;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzci;->zze:Lcom/google/android/gms/internal/fido/zzcu;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzcj;->zzn()Lcom/google/android/gms/internal/fido/zzcj;

    move-result-object v0

    return-object v0
.end method

.method public final bridge synthetic descendingMap()Ljava/util/NavigableMap;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzci;->zzg:Lcom/google/android/gms/internal/fido/zzci;

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/google/android/gms/internal/fido/zzcc;->isEmpty()Z

    move-result v0

    .line 3
    iget-object v1, p0, Lcom/google/android/gms/internal/fido/zzci;->zze:Lcom/google/android/gms/internal/fido/zzcu;

    .line 1
    if-eqz v0, :cond_1

    iget-object v0, v1, Lcom/google/android/gms/internal/fido/zzcj;->zza:Ljava/util/Comparator;

    instance-of v1, v0, Lcom/google/android/gms/internal/fido/zzcr;

    if-eqz v1, :cond_0

    .line 2
    check-cast v0, Lcom/google/android/gms/internal/fido/zzcr;

    goto :goto_0

    .line 4
    :cond_0
    new-instance v1, Lcom/google/android/gms/internal/fido/zzbu;

    .line 3
    invoke-direct {v1, v0}, Lcom/google/android/gms/internal/fido/zzbu;-><init>(Ljava/util/Comparator;)V

    move-object v0, v1

    .line 4
    :goto_0
    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzcr;->zza()Lcom/google/android/gms/internal/fido/zzcr;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/fido/zzci;->zzg(Ljava/util/Comparator;)Lcom/google/android/gms/internal/fido/zzci;

    move-result-object v0

    goto :goto_1

    .line 3
    :cond_1
    new-instance v0, Lcom/google/android/gms/internal/fido/zzci;

    .line 5
    invoke-virtual {v1}, Lcom/google/android/gms/internal/fido/zzcj;->zzn()Lcom/google/android/gms/internal/fido/zzcj;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/fido/zzcu;

    iget-object v2, p0, Lcom/google/android/gms/internal/fido/zzci;->zzf:Lcom/google/android/gms/internal/fido/zzcb;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/fido/zzcb;->zzf()Lcom/google/android/gms/internal/fido/zzcb;

    move-result-object v2

    invoke-direct {v0, v1, v2, p0}, Lcom/google/android/gms/internal/fido/zzci;-><init>(Lcom/google/android/gms/internal/fido/zzcu;Lcom/google/android/gms/internal/fido/zzcb;Lcom/google/android/gms/internal/fido/zzci;)V

    goto :goto_1

    :cond_2
    nop

    .line 4
    :goto_1
    return-object v0
.end method

.method public final bridge synthetic entrySet()Ljava/util/Set;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fido/zzcc;->zzc()Lcom/google/android/gms/internal/fido/zzce;

    move-result-object v0

    return-object v0
.end method

.method public final firstEntry()Ljava/util/Map$Entry;
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fido/zzcc;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fido/zzcc;->zzc()Lcom/google/android/gms/internal/fido/zzce;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzce;->zzi()Lcom/google/android/gms/internal/fido/zzcb;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/fido/zzcb;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    return-object v0
.end method

.method public final firstKey()Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzci;->zze:Lcom/google/android/gms/internal/fido/zzcu;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzcj;->first()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final floorEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;
    .locals 1

    .line 1
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/fido/zzci;->zzh(Ljava/lang/Object;Z)Lcom/google/android/gms/internal/fido/zzci;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzci;->lastEntry()Ljava/util/Map$Entry;

    move-result-object p1

    return-object p1
.end method

.method public final floorKey(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/fido/zzci;->floorEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/internal/fido/zzcn;->zza(Ljava/util/Map$Entry;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 2
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzci;->zze:Lcom/google/android/gms/internal/fido/zzcu;

    const/4 v1, -0x1

    if-nez p1, :cond_0

    move p1, v1

    goto :goto_1

    :cond_0
    :try_start_0
    iget-object v2, v0, Lcom/google/android/gms/internal/fido/zzcu;->zzd:Lcom/google/android/gms/internal/fido/zzcb;

    iget-object v0, v0, Lcom/google/android/gms/internal/fido/zzcu;->zza:Ljava/util/Comparator;

    .line 1
    invoke-static {v2, p1, v0}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;Ljava/util/Comparator;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    if-gez p1, :cond_1

    goto :goto_0

    :catch_0
    move-exception p1

    :goto_0
    move p1, v1

    .line 2
    :cond_1
    :goto_1
    if-ne p1, v1, :cond_2

    const/4 p1, 0x0

    return-object p1

    :cond_2
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzci;->zzf:Lcom/google/android/gms/internal/fido/zzcb;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/fido/zzcb;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final bridge synthetic headMap(Ljava/lang/Object;Z)Ljava/util/NavigableMap;
    .locals 0

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/fido/zzci;->zzh(Ljava/lang/Object;Z)Lcom/google/android/gms/internal/fido/zzci;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic headMap(Ljava/lang/Object;)Ljava/util/SortedMap;
    .locals 1

    .line 1
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/fido/zzci;->zzh(Ljava/lang/Object;Z)Lcom/google/android/gms/internal/fido/zzci;

    move-result-object p1

    return-object p1
.end method

.method public final higherEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;
    .locals 1

    .line 1
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/fido/zzci;->zzj(Ljava/lang/Object;Z)Lcom/google/android/gms/internal/fido/zzci;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzci;->firstEntry()Ljava/util/Map$Entry;

    move-result-object p1

    return-object p1
.end method

.method public final higherKey(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/fido/zzci;->higherEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/internal/fido/zzcn;->zza(Ljava/util/Map$Entry;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic keySet()Ljava/util/Set;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzci;->zze:Lcom/google/android/gms/internal/fido/zzcu;

    return-object v0
.end method

.method public final lastEntry()Ljava/util/Map$Entry;
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fido/zzcc;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fido/zzcc;->zzc()Lcom/google/android/gms/internal/fido/zzce;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzce;->zzi()Lcom/google/android/gms/internal/fido/zzcb;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/internal/fido/zzci;->zzf:Lcom/google/android/gms/internal/fido/zzcb;

    .line 2
    invoke-virtual {v1}, Lcom/google/android/gms/internal/fido/zzcb;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .line 1
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/fido/zzcb;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    return-object v0
.end method

.method public final lastKey()Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzci;->zze:Lcom/google/android/gms/internal/fido/zzcu;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzcj;->last()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final lowerEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;
    .locals 1

    .line 1
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/fido/zzci;->zzh(Ljava/lang/Object;Z)Lcom/google/android/gms/internal/fido/zzci;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzci;->lastEntry()Ljava/util/Map$Entry;

    move-result-object p1

    return-object p1
.end method

.method public final lowerKey(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/fido/zzci;->lowerEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/internal/fido/zzcn;->zza(Ljava/util/Map$Entry;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic navigableKeySet()Ljava/util/NavigableSet;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzci;->zze:Lcom/google/android/gms/internal/fido/zzcu;

    return-object v0
.end method

.method public final pollFirstEntry()Ljava/util/Map$Entry;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public final pollLastEntry()Ljava/util/Map$Entry;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public final size()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzci;->zzf:Lcom/google/android/gms/internal/fido/zzcb;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/fido/zzcb;->size()I

    move-result v0

    return v0
.end method

.method public final bridge synthetic subMap(Ljava/lang/Object;ZLjava/lang/Object;Z)Ljava/util/NavigableMap;
    .locals 0

    .line 2
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/google/android/gms/internal/fido/zzci;->zzi(Ljava/lang/Object;ZLjava/lang/Object;Z)Lcom/google/android/gms/internal/fido/zzci;

    move-result-object p1

    return-object p1
.end method

.method public final bridge synthetic subMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedMap;
    .locals 2

    .line 1
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, p2, v1}, Lcom/google/android/gms/internal/fido/zzci;->zzi(Ljava/lang/Object;ZLjava/lang/Object;Z)Lcom/google/android/gms/internal/fido/zzci;

    move-result-object p1

    return-object p1
.end method

.method public final bridge synthetic tailMap(Ljava/lang/Object;Z)Ljava/util/NavigableMap;
    .locals 0

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/fido/zzci;->zzj(Ljava/lang/Object;Z)Lcom/google/android/gms/internal/fido/zzci;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic tailMap(Ljava/lang/Object;)Ljava/util/SortedMap;
    .locals 1

    .line 1
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/fido/zzci;->zzj(Ljava/lang/Object;Z)Lcom/google/android/gms/internal/fido/zzci;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic values()Ljava/util/Collection;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzci;->zzf:Lcom/google/android/gms/internal/fido/zzcb;

    return-object v0
.end method

.method public final zza()Lcom/google/android/gms/internal/fido/zzbx;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzci;->zzf:Lcom/google/android/gms/internal/fido/zzcb;

    return-object v0
.end method

.method final zzb()Lcom/google/android/gms/internal/fido/zzce;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/fido/zzcc;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    sget-object v0, Lcom/google/android/gms/internal/fido/zzct;->zza:Lcom/google/android/gms/internal/fido/zzct;

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/google/android/gms/internal/fido/zzch;

    .line 1
    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/fido/zzch;-><init>(Lcom/google/android/gms/internal/fido/zzci;)V

    .line 2
    :goto_0
    return-object v0
.end method

.method public final synthetic zzd()Lcom/google/android/gms/internal/fido/zzce;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzci;->zze:Lcom/google/android/gms/internal/fido/zzcu;

    return-object v0
.end method

.method public final zzh(Ljava/lang/Object;Z)Lcom/google/android/gms/internal/fido/zzci;
    .locals 1

    .line 2
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzci;->zze:Lcom/google/android/gms/internal/fido/zzcu;

    .line 1
    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/fido/zzcu;->zzu(Ljava/lang/Object;Z)I

    move-result p1

    const/4 p2, 0x0

    invoke-direct {p0, p2, p1}, Lcom/google/android/gms/internal/fido/zzci;->zzl(II)Lcom/google/android/gms/internal/fido/zzci;

    move-result-object p1

    return-object p1

    .line 2
    :cond_0
    const/4 p1, 0x0

    throw p1
.end method

.method public final zzi(Ljava/lang/Object;ZLjava/lang/Object;Z)Lcom/google/android/gms/internal/fido/zzci;
    .locals 1

    .line 1
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    if-eqz p3, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzci;->zze:Lcom/google/android/gms/internal/fido/zzcu;

    iget-object v0, v0, Lcom/google/android/gms/internal/fido/zzcj;->zza:Ljava/util/Comparator;

    invoke-interface {v0, p1, p3}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    if-gtz v0, :cond_0

    .line 2
    invoke-virtual {p0, p3, p4}, Lcom/google/android/gms/internal/fido/zzci;->zzh(Ljava/lang/Object;Z)Lcom/google/android/gms/internal/fido/zzci;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Lcom/google/android/gms/internal/fido/zzci;->zzj(Ljava/lang/Object;Z)Lcom/google/android/gms/internal/fido/zzci;

    move-result-object p1

    return-object p1

    .line 1
    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    filled-new-array {p1, p3}, [Ljava/lang/Object;

    move-result-object p1

    .line 3
    const-string p3, "expected fromKey <= toKey but %s > %s"

    invoke-static {p3, p1}, Lcom/google/android/gms/internal/fido/zzbk;->zza(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 4
    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_1
    nop

    .line 5
    throw v0

    :cond_2
    nop

    .line 6
    throw v0
.end method

.method public final zzj(Ljava/lang/Object;Z)Lcom/google/android/gms/internal/fido/zzci;
    .locals 1

    .line 3
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzci;->zze:Lcom/google/android/gms/internal/fido/zzcu;

    .line 1
    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/fido/zzcu;->zzv(Ljava/lang/Object;Z)I

    move-result p1

    iget-object p2, p0, Lcom/google/android/gms/internal/fido/zzci;->zzf:Lcom/google/android/gms/internal/fido/zzcb;

    .line 2
    invoke-virtual {p2}, Lcom/google/android/gms/internal/fido/zzcb;->size()I

    move-result p2

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/google/android/gms/internal/fido/zzci;->zzl(II)Lcom/google/android/gms/internal/fido/zzci;

    move-result-object p1

    return-object p1

    .line 3
    :cond_0
    const/4 p1, 0x0

    throw p1
.end method
