.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;
.super Ljava/lang/Object;
.source "PictureFrame.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final colors:I

.field public final depth:I

.field public final description:Ljava/lang/String;

.field public final height:I

.field public final mimeType:Ljava/lang/String;

.field public final pictureData:[B

.field public final pictureType:I

.field public final width:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 131
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame$1;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame$1;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;IIII[B)V
    .locals 0
    .param p1, "pictureType"    # I
    .param p2, "mimeType"    # Ljava/lang/String;
    .param p3, "description"    # Ljava/lang/String;
    .param p4, "width"    # I
    .param p5, "height"    # I
    .param p6, "depth"    # I
    .param p7, "colors"    # I
    .param p8, "pictureData"    # [B

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->pictureType:I

    .line 56
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->mimeType:Ljava/lang/String;

    .line 57
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->description:Ljava/lang/String;

    .line 58
    iput p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->width:I

    .line 59
    iput p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->height:I

    .line 60
    iput p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->depth:I

    .line 61
    iput p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->colors:I

    .line 62
    iput-object p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->pictureData:[B

    .line 63
    return-void
.end method

.method constructor <init>(Landroid/os/Parcel;)V
    .locals 1
    .param p1, "in"    # Landroid/os/Parcel;

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->pictureType:I

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->mimeType:Ljava/lang/String;

    .line 68
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->description:Ljava/lang/String;

    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->width:I

    .line 70
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->height:I

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->depth:I

    .line 72
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->colors:I

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->pictureData:[B

    .line 74
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 128
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "obj"    # Ljava/lang/Object;

    .line 83
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 84
    return v0

    .line 86
    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 89
    :cond_1
    move-object v2, p1

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;

    .line 90
    .local v2, "other":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->pictureType:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->pictureType:I

    if-ne v3, v4, :cond_2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->mimeType:Ljava/lang/String;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->mimeType:Ljava/lang/String;

    .line 91
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->description:Ljava/lang/String;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->description:Ljava/lang/String;

    .line 92
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->width:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->width:I

    if-ne v3, v4, :cond_2

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->height:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->height:I

    if-ne v3, v4, :cond_2

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->depth:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->depth:I

    if-ne v3, v4, :cond_2

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->colors:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->colors:I

    if-ne v3, v4, :cond_2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->pictureData:[B

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->pictureData:[B

    .line 97
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    .line 90
    :goto_0
    return v0

    .line 87
    .end local v2    # "other":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;
    :cond_3
    :goto_1
    return v1
.end method

.method public hashCode()I
    .locals 3

    .line 102
    const/16 v0, 0x11

    .line 103
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->pictureType:I

    add-int/2addr v1, v2

    .line 104
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->mimeType:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    .line 105
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->description:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    .line 106
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->width:I

    add-int/2addr v0, v2

    .line 107
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->height:I

    add-int/2addr v1, v2

    .line 108
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->depth:I

    add-int/2addr v0, v2

    .line 109
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->colors:I

    add-int/2addr v1, v2

    .line 110
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->pictureData:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v0, v2

    .line 111
    .end local v1    # "result":I
    .restart local v0    # "result":I
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Picture: mimeType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->mimeType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", description="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->description:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 116
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->pictureType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 117
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->mimeType:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 118
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->description:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 119
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->width:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 120
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->height:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 121
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->depth:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 122
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->colors:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 123
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;->pictureData:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 124
    return-void
.end method
