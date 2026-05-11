.class public abstract Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub;
.super Landroid/os/Binder;
.source "ISurfaceAllocator.java"

# interfaces
.implements Lorg/mozilla/gecko/gfx/ISurfaceAllocator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_acquireSurface:I = 0x1

.field static final TRANSACTION_configureSync:I = 0x3

.field static final TRANSACTION_releaseSurface:I = 0x2

.field static final TRANSACTION_sync:I = 0x4


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 40
    const-string v0, "org.mozilla.gecko.gfx.ISurfaceAllocator"

    invoke-virtual {p0, p0, v0}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 41
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    .locals 2

    .line 48
    if-nez p0, :cond_0

    .line 49
    const/4 p0, 0x0

    return-object p0

    .line 51
    :cond_0
    const-string v0, "org.mozilla.gecko.gfx.ISurfaceAllocator"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 52
    if-eqz v0, :cond_1

    instance-of v1, v0, Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    if-eqz v1, :cond_1

    .line 53
    check-cast v0, Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    return-object v0

    .line 55
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub$Proxy;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 59
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 63
    nop

    .line 64
    const-string v0, "org.mozilla.gecko.gfx.ISurfaceAllocator"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_0

    const v2, 0xffffff

    if-gt p1, v2, :cond_0

    .line 65
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 67
    :cond_0
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_1

    .line 68
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 69
    return v1

    .line 71
    :cond_1
    packed-switch p1, :pswitch_data_0

    .line 112
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 105
    :pswitch_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide p1

    .line 106
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub;->sync(J)V

    .line 107
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 108
    goto :goto_1

    .line 97
    :pswitch_1
    sget-object p1, Lorg/mozilla/gecko/gfx/SyncConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/gfx/SyncConfig;

    .line 98
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub;->configureSync(Lorg/mozilla/gecko/gfx/SyncConfig;)V

    .line 99
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 100
    goto :goto_1

    .line 89
    :pswitch_2
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide p1

    .line 90
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub;->releaseSurface(J)V

    .line 91
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 92
    goto :goto_1

    .line 76
    :pswitch_3
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 78
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 80
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_2

    move p2, v1

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    .line 81
    :goto_0
    invoke-virtual {p0, p1, p4, p2}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub;->acquireSurface(IIZ)Lorg/mozilla/gecko/gfx/GeckoSurface;

    move-result-object p1

    .line 82
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 83
    invoke-static {p3, p1, v1}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$_Parcel;->-$$Nest$smwriteTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable;I)V

    .line 84
    nop

    .line 115
    :goto_1
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
