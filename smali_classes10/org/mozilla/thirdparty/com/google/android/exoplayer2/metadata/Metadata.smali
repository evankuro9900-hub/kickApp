.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
.super Ljava/lang/Object;
.source "Metadata.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final entries:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 159
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$1;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$1;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>(Landroid/os/Parcel;)V
    .locals 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->entries:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    .line 72
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->entries:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 73
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->entries:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    const-class v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    aput-object v2, v1, v0

    .line 72
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 75
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;",
            ">;)V"
        }
    .end annotation

    .line 65
    .local p1, "entries":Ljava/util/List;, "Ljava/util/List<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->entries:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    .line 67
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->entries:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 68
    return-void
.end method

.method public varargs constructor <init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;)V
    .locals 0
    .param p1, "entries"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->entries:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    .line 60
    return-void
.end method


# virtual methods
.method public varargs copyWithAppendedEntries([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 2
    .param p1, "entriesToAppend"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    .line 116
    array-length v0, p1

    if-nez v0, :cond_0

    .line 117
    return-object p0

    .line 119
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->entries:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-static {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->nullSafeArrayConcatenation([Ljava/lang/Object;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;)V

    return-object v0
.end method

.method public copyWithAppendedEntriesFrom(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 1
    .param p1, "other"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 103
    if-nez p1, :cond_0

    .line 104
    return-object p0

    .line 106
    :cond_0
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->entries:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->copyWithAppendedEntries([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v0

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    .line 148
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3
    .param p1, "obj"    # Ljava/lang/Object;

    .line 124
    if-ne p0, p1, :cond_0

    .line 125
    const/4 v0, 0x1

    return v0

    .line 127
    :cond_0
    if-eqz p1, :cond_2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 130
    :cond_1
    move-object v0, p1

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 131
    .local v0, "other":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->entries:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->entries:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v1

    return v1

    .line 128
    .end local v0    # "other":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    :cond_2
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;
    .locals 1
    .param p1, "index"    # I

    .line 91
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->entries:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 136
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->entries:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public length()I
    .locals 1

    .line 81
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->entries:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v0, v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "entries="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->entries:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 153
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->entries:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v0, v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 154
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->entries:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    .line 155
    .local v4, "entry":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;
    invoke-virtual {p1, v4, v2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 154
    .end local v4    # "entry":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 157
    :cond_0
    return-void
.end method
