.class public final Lorg/mozilla/gecko/media/Sample;
.super Ljava/lang/Object;
.source "Sample.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/gecko/media/Sample;",
            ">;"
        }
    .end annotation
.end field

.field public static final EOS:Lorg/mozilla/gecko/media/Sample;

.field public static final NO_BUFFER:I = -0x1

.field private static sPool:Lorg/mozilla/gecko/media/Sample;

.field private static sPoolSize:I


# instance fields
.field public bufferId:I

.field public cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

.field public info:Landroid/media/MediaCodec$BufferInfo;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private mNext:Lorg/mozilla/gecko/media/Sample;

.field public session:J
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$mreadCrypto(Lorg/mozilla/gecko/media/Sample;Landroid/os/Parcel;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Sample;->readCrypto(Landroid/os/Parcel;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreadInfo(Lorg/mozilla/gecko/media/Sample;Landroid/os/Parcel;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Sample;->readInfo(Landroid/os/Parcel;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 7

    .line 23
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 24
    new-instance v0, Lorg/mozilla/gecko/media/Sample;

    invoke-direct {v0}, Lorg/mozilla/gecko/media/Sample;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/media/Sample;->EOS:Lorg/mozilla/gecko/media/Sample;

    .line 25
    sget-object v0, Lorg/mozilla/gecko/media/Sample;->EOS:Lorg/mozilla/gecko/media/Sample;

    iget-object v1, v0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    const-wide/high16 v4, -0x8000000000000000L

    const/4 v6, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 39
    new-instance v0, Lorg/mozilla/gecko/media/Sample;

    invoke-direct {v0}, Lorg/mozilla/gecko/media/Sample;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/media/Sample;->sPool:Lorg/mozilla/gecko/media/Sample;

    .line 40
    const/4 v0, 0x1

    sput v0, Lorg/mozilla/gecko/media/Sample;->sPoolSize:I

    .line 157
    new-instance v0, Lorg/mozilla/gecko/media/Sample$1;

    invoke-direct {v0}, Lorg/mozilla/gecko/media/Sample$1;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/media/Sample;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    .line 33
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 42
    return-void
.end method

.method public static byteArrayFromBuffer(Ljava/nio/ByteBuffer;II)[B
    .locals 1

    .line 224
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    if-eqz v0, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    .line 227
    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    array-length v0, v0

    if-ne v0, p2, :cond_1

    .line 228
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0

    .line 230
    :cond_1
    add-int/2addr p2, p1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    sub-int/2addr p2, p1

    .line 231
    new-array p2, p2, [B

    .line 232
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 233
    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 234
    return-object p2

    .line 225
    :cond_2
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getCryptoPatternCompat(Landroid/media/MediaCodec$CryptoInfo;)Landroid/media/MediaCodec$CryptoInfo$Pattern;
    .locals 2

    .line 266
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_0

    .line 267
    invoke-virtual {p0}, Landroid/media/MediaCodec$CryptoInfo;->getPattern()Landroid/media/MediaCodec$CryptoInfo$Pattern;

    move-result-object p0

    return-object p0

    .line 273
    :cond_0
    :try_start_0
    const-class v0, Landroid/media/MediaCodec$CryptoInfo;

    const-string v1, "pattern"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 274
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 275
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/MediaCodec$CryptoInfo$Pattern;
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 276
    :catch_0
    move-exception p0

    .line 277
    const/4 p0, 0x0

    return-object p0
.end method

.method public static obtain()Lorg/mozilla/gecko/media/Sample;
    .locals 3

    .line 143
    sget-object v0, Lorg/mozilla/gecko/media/Sample;->CREATOR:Landroid/os/Parcelable$Creator;

    monitor-enter v0

    .line 144
    nop

    .line 145
    :try_start_0
    sget v1, Lorg/mozilla/gecko/media/Sample;->sPoolSize:I

    if-lez v1, :cond_0

    .line 146
    sget-object v1, Lorg/mozilla/gecko/media/Sample;->sPool:Lorg/mozilla/gecko/media/Sample;

    .line 147
    iget-object v2, v1, Lorg/mozilla/gecko/media/Sample;->mNext:Lorg/mozilla/gecko/media/Sample;

    sput-object v2, Lorg/mozilla/gecko/media/Sample;->sPool:Lorg/mozilla/gecko/media/Sample;

    .line 148
    const/4 v2, 0x0

    iput-object v2, v1, Lorg/mozilla/gecko/media/Sample;->mNext:Lorg/mozilla/gecko/media/Sample;

    .line 149
    sget v2, Lorg/mozilla/gecko/media/Sample;->sPoolSize:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Lorg/mozilla/gecko/media/Sample;->sPoolSize:I

    goto :goto_0

    .line 151
    :cond_0
    new-instance v1, Lorg/mozilla/gecko/media/Sample;

    invoke-direct {v1}, Lorg/mozilla/gecko/media/Sample;-><init>()V

    .line 153
    :goto_0
    monitor-exit v0

    return-object v1

    .line 154
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private readCrypto(Landroid/os/Parcel;)V
    .locals 7

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 55
    if-nez v0, :cond_0

    .line 56
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    .line 57
    return-void

    .line 60
    :cond_0
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v5

    .line 61
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v4

    .line 62
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 65
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 67
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    if-nez v0, :cond_1

    .line 68
    new-instance v0, Landroid/media/MediaCodec$CryptoInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$CryptoInfo;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    .line 70
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    invoke-virtual/range {v0 .. v6}, Landroid/media/MediaCodec$CryptoInfo;->set(I[I[I[B[BI)V

    .line 72
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 74
    iget-object v1, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    new-instance v2, Landroid/media/MediaCodec$CryptoInfo$Pattern;

    invoke-direct {v2, v0, p1}, Landroid/media/MediaCodec$CryptoInfo$Pattern;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/media/MediaCodec$CryptoInfo;->setPattern(Landroid/media/MediaCodec$CryptoInfo$Pattern;)V

    .line 75
    return-void
.end method

.method private readInfo(Landroid/os/Parcel;)V
    .locals 6

    .line 45
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 46
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 47
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 50
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 51
    return-void
.end method

.method private writeCrypto(Landroid/os/Parcel;)V
    .locals 2

    .line 200
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 201
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 202
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    iget-object v0, v0, Landroid/media/MediaCodec$CryptoInfo;->iv:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 203
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    iget-object v0, v0, Landroid/media/MediaCodec$CryptoInfo;->key:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 204
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    iget v0, v0, Landroid/media/MediaCodec$CryptoInfo;->mode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 205
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    iget-object v0, v0, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfClearData:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 206
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    iget-object v0, v0, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfEncryptedData:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 207
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    iget v0, v0, Landroid/media/MediaCodec$CryptoInfo;->numSubSamples:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 208
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Sample;->getCryptoPatternCompat(Landroid/media/MediaCodec$CryptoInfo;)Landroid/media/MediaCodec$CryptoInfo$Pattern;

    move-result-object v0

    .line 209
    if-eqz v0, :cond_0

    .line 210
    invoke-virtual {v0}, Landroid/media/MediaCodec$CryptoInfo$Pattern;->getEncryptBlocks()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 211
    invoke-virtual {v0}, Landroid/media/MediaCodec$CryptoInfo$Pattern;->getSkipBlocks()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_0

    .line 214
    :cond_0
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 215
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 217
    :goto_0
    goto :goto_1

    .line 218
    :cond_1
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 220
    :goto_1
    return-void
.end method

.method private writeInfo(Landroid/os/Parcel;)V
    .locals 2

    .line 193
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v0, v0, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 194
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v0, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 195
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v0, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 196
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v0, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 197
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 181
    const/4 v0, 0x0

    return v0
.end method

.method public dispose()V
    .locals 8
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 120
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/Sample;->isEOS()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 121
    return-void

    .line 124
    :cond_0
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    .line 125
    iget-object v1, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 126
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    if-eqz v0, :cond_1

    .line 127
    iget-object v1, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v1 .. v7}, Landroid/media/MediaCodec$CryptoInfo;->set(I[I[I[B[BI)V

    .line 131
    :cond_1
    sget-object v1, Lorg/mozilla/gecko/media/Sample;->CREATOR:Landroid/os/Parcelable$Creator;

    monitor-enter v1

    .line 132
    :try_start_0
    sget-object v0, Lorg/mozilla/gecko/media/Sample;->sPool:Lorg/mozilla/gecko/media/Sample;

    iput-object v0, p0, Lorg/mozilla/gecko/media/Sample;->mNext:Lorg/mozilla/gecko/media/Sample;

    .line 133
    sput-object p0, Lorg/mozilla/gecko/media/Sample;->sPool:Lorg/mozilla/gecko/media/Sample;

    .line 134
    sget v0, Lorg/mozilla/gecko/media/Sample;->sPoolSize:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lorg/mozilla/gecko/media/Sample;->sPoolSize:I

    .line 135
    monitor-exit v1

    .line 136
    return-void

    .line 135
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public isEOS()Z
    .locals 1

    .line 139
    sget-object v0, Lorg/mozilla/gecko/media/Sample;->EOS:Lorg/mozilla/gecko/media/Sample;

    if-eq p0, v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v0, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public set(Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec$CryptoInfo;)Lorg/mozilla/gecko/media/Sample;
    .locals 0

    .line 78
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/Sample;->setBufferInfo(Landroid/media/MediaCodec$BufferInfo;)V

    .line 79
    invoke-virtual {p0, p2}, Lorg/mozilla/gecko/media/Sample;->setCryptoInfo(Landroid/media/MediaCodec$CryptoInfo;)V

    .line 80
    return-object p0
.end method

.method public setBufferInfo(Landroid/media/MediaCodec$BufferInfo;)V
    .locals 6

    .line 84
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v2, p1, Landroid/media/MediaCodec$BufferInfo;->size:I

    iget-wide v3, p1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget v5, p1, Landroid/media/MediaCodec$BufferInfo;->flags:I

    const/4 v1, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 85
    return-void
.end method

.method public setCryptoInfo(Landroid/media/MediaCodec$CryptoInfo;)V
    .locals 8

    .line 88
    if-nez p1, :cond_0

    .line 89
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    .line 90
    return-void

    .line 93
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    if-nez v0, :cond_1

    .line 94
    new-instance v0, Landroid/media/MediaCodec$CryptoInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$CryptoInfo;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    .line 96
    :cond_1
    iget v0, p1, Landroid/media/MediaCodec$CryptoInfo;->numSubSamples:I

    .line 109
    iget-object v1, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    .line 96
    if-lez v0, :cond_2

    .line 97
    iget v2, p1, Landroid/media/MediaCodec$CryptoInfo;->numSubSamples:I

    iget-object v3, p1, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfClearData:[I

    iget-object v4, p1, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfEncryptedData:[I

    iget-object v5, p1, Landroid/media/MediaCodec$CryptoInfo;->key:[B

    iget-object v6, p1, Landroid/media/MediaCodec$CryptoInfo;->iv:[B

    iget v7, p1, Landroid/media/MediaCodec$CryptoInfo;->mode:I

    invoke-virtual/range {v1 .. v7}, Landroid/media/MediaCodec$CryptoInfo;->set(I[I[I[B[BI)V

    goto :goto_0

    .line 109
    :cond_2
    const/4 v0, 0x0

    filled-new-array {v0}, [I

    move-result-object v3

    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v0, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    filled-new-array {v0}, [I

    move-result-object v4

    iget-object v5, p1, Landroid/media/MediaCodec$CryptoInfo;->key:[B

    iget-object v6, p1, Landroid/media/MediaCodec$CryptoInfo;->iv:[B

    iget v7, p1, Landroid/media/MediaCodec$CryptoInfo;->mode:I

    const/4 v2, 0x1

    invoke-virtual/range {v1 .. v7}, Landroid/media/MediaCodec$CryptoInfo;->set(I[I[I[B[BI)V

    .line 111
    :goto_0
    invoke-static {p1}, Lorg/mozilla/gecko/media/Sample;->getCryptoPatternCompat(Landroid/media/MediaCodec$CryptoInfo;)Landroid/media/MediaCodec$CryptoInfo$Pattern;

    move-result-object p1

    .line 112
    if-nez p1, :cond_3

    .line 113
    return-void

    .line 115
    :cond_3
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    invoke-virtual {v0, p1}, Landroid/media/MediaCodec$CryptoInfo;->setPattern(Landroid/media/MediaCodec$CryptoInfo$Pattern;)V

    .line 116
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 239
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/Sample;->isEOS()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 240
    const-string v0, "EOS sample"

    return-object v0

    .line 243
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 244
    const-string/jumbo v1, "{ session#:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lorg/mozilla/gecko/media/Sample;->session:J

    .line 245
    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 246
    const-string v2, ", buffer#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    .line 247
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 248
    const-string v2, ", info="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 249
    const-string/jumbo v2, "{ offset="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v2, v2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 250
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 251
    const-string v2, ", size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v2, v2, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 252
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 253
    const-string v2, ", pts="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v2, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 254
    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 255
    const-string v2, ", flags="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v2, v2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 256
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 257
    const-string v2, " }"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 258
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 259
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 186
    iget-wide v0, p0, Lorg/mozilla/gecko/media/Sample;->session:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 187
    iget p2, p0, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 188
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Sample;->writeInfo(Landroid/os/Parcel;)V

    .line 189
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Sample;->writeCrypto(Landroid/os/Parcel;)V

    .line 190
    return-void
.end method
