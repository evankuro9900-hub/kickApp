.class public final Lorg/mozilla/gecko/gfx/GeckoSurface;
.super Ljava/lang/Object;
.source "GeckoSurface.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/gecko/gfx/GeckoSurface;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOGTAG:Ljava/lang/String; = "GeckoSurface"


# instance fields
.field private mHandle:J

.field private volatile mIsAvailable:Z

.field private volatile mIsReleased:Z

.field private mIsSingleBuffer:Z

.field private mMyPid:I

.field private mOwned:Z

.field private mSurface:Landroid/view/Surface;

.field private mSyncSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 45
    new-instance v0, Lorg/mozilla/gecko/gfx/GeckoSurface$1;

    invoke-direct {v0}, Lorg/mozilla/gecko/gfx/GeckoSurface$1;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/gfx/GeckoSurface;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 4

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mOwned:Z

    .line 22
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsReleased:Z

    .line 38
    sget-object v2, Landroid/view/Surface;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/Surface;

    iput-object v2, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mSurface:Landroid/view/Surface;

    .line 39
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    iput-wide v2, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mHandle:J

    .line 40
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    if-ne v2, v0, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    iput-boolean v2, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsSingleBuffer:Z

    .line 41
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    if-ne v2, v0, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsAvailable:Z

    .line 42
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mMyPid:I

    .line 43
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;)V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "nsresult"
    .end annotation

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mOwned:Z

    .line 22
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsReleased:Z

    .line 30
    new-instance v1, Landroid/view/Surface;

    invoke-direct {v1, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mSurface:Landroid/view/Surface;

    .line 31
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->getHandle()J

    move-result-wide v1

    iput-wide v1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mHandle:J

    .line 32
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->isSingleBuffer()Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsSingleBuffer:Z

    .line 33
    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsAvailable:Z

    .line 34
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    iput p1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mMyPid:I

    .line 35
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 58
    const/4 v0, 0x0

    return v0
.end method

.method public getAvailable()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 114
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsAvailable:Z

    return v0
.end method

.method public getHandle()J
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 104
    iget-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mHandle:J

    return-wide v0
.end method

.method public getSurface()Landroid/view/Surface;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 109
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mSurface:Landroid/view/Surface;

    return-object v0
.end method

.method inProcess()Z
    .locals 2

    .line 128
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    iget v1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mMyPid:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method initSyncSurface(II)Lorg/mozilla/gecko/gfx/SyncConfig;
    .locals 8

    .line 137
    iget-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mHandle:J

    invoke-static {v0, v1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->lookup(J)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    move-result-object v0

    if-nez v0, :cond_1

    .line 140
    const/4 v0, 0x1

    iget-wide v1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mHandle:J

    invoke-static {v0, v1, v2}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->acquire(ZJ)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    move-result-object v0

    .line 141
    if-eqz v0, :cond_0

    .line 142
    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->setDefaultBufferSize(II)V

    .line 143
    iget-wide v1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mHandle:J

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->track(J)V

    .line 144
    new-instance v1, Lorg/mozilla/gecko/gfx/GeckoSurface;

    invoke-direct {v1, v0}, Lorg/mozilla/gecko/gfx/GeckoSurface;-><init>(Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;)V

    iput-object v1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mSyncSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 145
    new-instance v2, Lorg/mozilla/gecko/gfx/SyncConfig;

    iget-wide v3, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mHandle:J

    iget-object v5, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mSyncSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    move v6, p1

    move v7, p2

    invoke-direct/range {v2 .. v7}, Lorg/mozilla/gecko/gfx/SyncConfig;-><init>(JLorg/mozilla/gecko/gfx/GeckoSurface;II)V

    return-object v2

    .line 148
    :cond_0
    const/4 p1, 0x0

    return-object p1

    .line 138
    :cond_1
    new-instance p1, Ljava/lang/AssertionError;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v0, "texture#"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mHandle:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " already in use."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1
.end method

.method public isReleased()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 119
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsReleased:Z

    return v0
.end method

.method public release()V
    .locals 2

    .line 83
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsReleased:Z

    if-eqz v0, :cond_0

    .line 84
    return-void

    .line 86
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsReleased:Z

    .line 88
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mSyncSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    if-eqz v0, :cond_2

    .line 89
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mSyncSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    invoke-virtual {v0}, Lorg/mozilla/gecko/gfx/GeckoSurface;->release()V

    .line 90
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mSyncSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    invoke-virtual {v0}, Lorg/mozilla/gecko/gfx/GeckoSurface;->getHandle()J

    move-result-wide v0

    invoke-static {v0, v1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->lookup(J)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    move-result-object v0

    .line 91
    if-eqz v0, :cond_1

    .line 92
    invoke-virtual {v0}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->decrementUse()V

    .line 94
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mSyncSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 97
    :cond_2
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mOwned:Z

    if-eqz v0, :cond_3

    .line 98
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mSurface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 100
    :cond_3
    return-void
.end method

.method public setAvailable(Z)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 124
    iput-boolean p1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsAvailable:Z

    .line 125
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 63
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mSurface:Landroid/view/Surface;

    invoke-virtual {v0, p1, p2}, Landroid/view/Surface;->writeToParcel(Landroid/os/Parcel;I)V

    .line 64
    and-int/lit8 p2, p2, 0x1

    if-nez p2, :cond_0

    .line 72
    iget-object p2, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mSurface:Landroid/view/Surface;

    invoke-virtual {p2}, Landroid/view/Surface;->release()V

    .line 74
    :cond_0
    const/4 p2, 0x0

    iput-boolean p2, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mOwned:Z

    .line 76
    iget-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mHandle:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 77
    iget-boolean p2, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsSingleBuffer:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 78
    iget-boolean p2, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsAvailable:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 79
    iget p2, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mMyPid:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 80
    return-void
.end method
