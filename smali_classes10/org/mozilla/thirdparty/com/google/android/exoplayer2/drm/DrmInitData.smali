.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
.super Ljava/lang/Object;
.source "DrmInitData.java"

# interfaces
.implements Ljava/util/Comparator;
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;",
        ">;",
        "Landroid/os/Parcelable;"
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private hashCode:I

.field public final schemeDataCount:I

.field private final schemeDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

.field public final schemeType:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 249
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$1;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$1;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>(Landroid/os/Parcel;)V
    .locals 1
    .param p1, "in"    # Landroid/os/Parcel;

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 142
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    .line 143
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    .line 144
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    array-length v0, v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDataCount:I

    .line 145
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/List;)V
    .locals 2
    .param p1, "schemeType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;",
            ">;)V"
        }
    .end annotation

    .line 109
    .local p2, "schemeDatas":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;>;"
    const/4 v0, 0x0

    new-array v1, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-interface {p2, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;-><init>(Ljava/lang/String;Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V

    .line 110
    return-void
.end method

.method private varargs constructor <init>(Ljava/lang/String;Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V
    .locals 1
    .param p1, "schemeType"    # Ljava/lang/String;
    .param p2, "cloneSchemeDatas"    # Z
    .param p3, "schemeDatas"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 129
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    .line 130
    if-eqz p2, :cond_0

    .line 131
    invoke-virtual {p3}, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;->clone()Ljava/lang/Object;

    move-result-object v0

    move-object p3, v0

    check-cast p3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    .line 133
    :cond_0
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    .line 134
    array-length v0, p3

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDataCount:I

    .line 137
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-static {v0, p0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 138
    return-void
.end method

.method public varargs constructor <init>(Ljava/lang/String;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V
    .locals 1
    .param p1, "schemeType"    # Ljava/lang/String;
    .param p2, "schemeDatas"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    .line 124
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;-><init>(Ljava/lang/String;Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V

    .line 125
    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;",
            ">;)V"
        }
    .end annotation

    .line 101
    .local p1, "schemeDatas":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;>;"
    const/4 v0, 0x0

    new-array v1, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-interface {p1, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    const/4 v2, 0x0

    invoke-direct {p0, v2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;-><init>(Ljava/lang/String;Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V

    .line 102
    return-void
.end method

.method public varargs constructor <init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V
    .locals 1
    .param p1, "schemeDatas"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    .line 116
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;-><init>(Ljava/lang/String;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V

    .line 117
    return-void
.end method

.method private static containsSchemeDataWithUuid(Ljava/util/ArrayList;ILjava/util/UUID;)Z
    .locals 2
    .param p1, "limit"    # I
    .param p2, "uuid"    # Ljava/util/UUID;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;",
            ">;I",
            "Ljava/util/UUID;",
            ")Z"
        }
    .end annotation

    .line 268
    .local p0, "datas":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p1, :cond_1

    .line 269
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 270
    const/4 v1, 0x1

    return v1

    .line 268
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 273
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public static createSessionCreationData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .locals 8
    .param p0, "manifestData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .param p1, "mediaData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 59
    .local v0, "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;>;"
    const/4 v1, 0x0

    .line 60
    .local v1, "schemeType":Ljava/lang/String;
    const/4 v2, 0x0

    if-eqz p0, :cond_1

    .line 61
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    .line 62
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    array-length v4, v3

    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_1

    aget-object v6, v3, v5

    .line 63
    .local v6, "data":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;->hasData()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 64
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 62
    .end local v6    # "data":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 69
    :cond_1
    if-eqz p1, :cond_4

    .line 70
    if-nez v1, :cond_2

    .line 71
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    .line 73
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 74
    .local v3, "manifestDatasCount":I
    iget-object v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    array-length v5, v4

    :goto_1
    if-ge v2, v5, :cond_4

    aget-object v6, v4, v2

    .line 75
    .restart local v6    # "data":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;
    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;->hasData()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)Ljava/util/UUID;

    move-result-object v7

    invoke-static {v0, v3, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->containsSchemeDataWithUuid(Ljava/util/ArrayList;ILjava/util/UUID;)Z

    move-result v7

    if-nez v7, :cond_3

    .line 76
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 74
    .end local v6    # "data":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 81
    .end local v3    # "manifestDatasCount":I
    :cond_4
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    const/4 v2, 0x0

    goto :goto_2

    :cond_5
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    invoke-direct {v2, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;-><init>(Ljava/lang/String;Ljava/util/List;)V

    :goto_2
    return-object v2
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 35
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    check-cast p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->compare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)I
    .locals 2
    .param p1, "first"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;
    .param p2, "second"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    .line 232
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->UUID_NIL:Ljava/util/UUID;

    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->UUID_NIL:Ljava/util/UUID;

    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    .line 233
    :cond_1
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)Ljava/util/UUID;

    move-result-object v0

    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/UUID;->compareTo(Ljava/util/UUID;)I

    move-result v0

    .line 232
    :goto_0
    return v0
.end method

.method public copyWithSchemeType(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .locals 3
    .param p1, "schemeType"    # Ljava/lang/String;

    .line 182
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 183
    return-object p0

    .line 185
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    const/4 v1, 0x0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-direct {v0, p1, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;-><init>(Ljava/lang/String;Z[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    .line 240
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "obj"    # Ljava/lang/Object;

    .line 219
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 220
    return v0

    .line 222
    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 225
    :cond_1
    move-object v2, p1

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 226
    .local v2, "other":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    .line 227
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    .line 226
    :goto_0
    return v0

    .line 223
    .end local v2    # "other":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    :cond_3
    :goto_1
    return v1
.end method

.method public get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;
    .locals 1
    .param p1, "index"    # I

    .line 172
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public get(Ljava/util/UUID;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;
    .locals 5
    .param p1, "uuid"    # Ljava/util/UUID;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 157
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 158
    .local v3, "schemeData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;
    invoke-virtual {v3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;->matches(Ljava/util/UUID;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 159
    return-object v3

    .line 157
    .end local v3    # "schemeData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 162
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    .line 209
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->hashCode:I

    if-nez v0, :cond_1

    .line 210
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    .line 211
    .local v0, "result":I
    :goto_0
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v1, v2

    .line 212
    .end local v0    # "result":I
    .local v1, "result":I
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->hashCode:I

    .line 214
    .end local v1    # "result":I
    :cond_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->hashCode:I

    return v0
.end method

.method public merge(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .locals 3
    .param p1, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 197
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    .line 200
    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 197
    :goto_1
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 201
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    goto :goto_2

    :cond_2
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    .line 202
    .local v0, "mergedSchemeType":Ljava/lang/String;
    :goto_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    .line 203
    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->nullSafeArrayConcatenation([Ljava/lang/Object;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    .line 204
    .local v1, "mergedSchemeDatas":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    invoke-direct {v2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;-><init>(Ljava/lang/String;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V

    return-object v2
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 245
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 246
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDatas:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 247
    return-void
.end method
