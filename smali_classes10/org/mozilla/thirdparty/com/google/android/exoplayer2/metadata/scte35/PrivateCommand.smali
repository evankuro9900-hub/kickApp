.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceCommand;
.source "PrivateCommand.java"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final commandBytes:[B

.field public final identifier:J

.field public final ptsAdjustment:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 70
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand$1;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand$1;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(J[BJ)V
    .locals 0
    .param p1, "identifier"    # J
    .param p3, "commandBytes"    # [B
    .param p4, "ptsAdjustment"    # J

    .line 41
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceCommand;-><init>()V

    .line 42
    iput-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;->ptsAdjustment:J

    .line 43
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;->identifier:J

    .line 44
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;->commandBytes:[B

    .line 45
    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 2
    .param p1, "in"    # Landroid/os/Parcel;

    .line 47
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/SpliceCommand;-><init>()V

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;->ptsAdjustment:J

    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;->identifier:J

    .line 50
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;->commandBytes:[B

    .line 51
    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand$1;)V
    .locals 0
    .param p1, "x0"    # Landroid/os/Parcel;
    .param p2, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand$1;

    .line 26
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method static parseFromSection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;IJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;
    .locals 6
    .param p0, "sectionData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "commandLength"    # I
    .param p2, "ptsAdjustment"    # J

    .line 55
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v1

    .line 56
    .local v1, "identifier":J
    add-int/lit8 v0, p1, -0x4

    new-array v3, v0, [B

    .line 57
    .local v3, "privateBytes":[B
    const/4 v0, 0x0

    array-length v4, v3

    invoke-virtual {p0, v3, v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 58
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;

    move-wide v4, p2

    .end local p2    # "ptsAdjustment":J
    .local v4, "ptsAdjustment":J
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;-><init>(J[BJ)V

    return-object v0
.end method


# virtual methods
.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 65
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;->ptsAdjustment:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 66
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;->identifier:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 67
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/scte35/PrivateCommand;->commandBytes:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 68
    return-void
.end method
