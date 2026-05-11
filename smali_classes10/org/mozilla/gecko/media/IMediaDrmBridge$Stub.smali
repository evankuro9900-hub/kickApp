.class public abstract Lorg/mozilla/gecko/media/IMediaDrmBridge$Stub;
.super Landroid/os/Binder;
.source "IMediaDrmBridge.java"

# interfaces
.implements Lorg/mozilla/gecko/media/IMediaDrmBridge;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/IMediaDrmBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/IMediaDrmBridge$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_closeSession:I = 0x4

.field static final TRANSACTION_createSession:I = 0x2

.field static final TRANSACTION_release:I = 0x5

.field static final TRANSACTION_setCallbacks:I = 0x1

.field static final TRANSACTION_setOriginID:I = 0x7

.field static final TRANSACTION_setServerCertificate:I = 0x6

.field static final TRANSACTION_updateSession:I = 0x3


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 48
    const-string v0, "org.mozilla.gecko.media.IMediaDrmBridge"

    invoke-virtual {p0, p0, v0}, Lorg/mozilla/gecko/media/IMediaDrmBridge$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 49
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/media/IMediaDrmBridge;
    .locals 2

    .line 56
    if-nez p0, :cond_0

    .line 57
    const/4 p0, 0x0

    return-object p0

    .line 59
    :cond_0
    const-string v0, "org.mozilla.gecko.media.IMediaDrmBridge"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 60
    if-eqz v0, :cond_1

    instance-of v1, v0, Lorg/mozilla/gecko/media/IMediaDrmBridge;

    if-eqz v1, :cond_1

    .line 61
    check-cast v0, Lorg/mozilla/gecko/media/IMediaDrmBridge;

    return-object v0

    .line 63
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/media/IMediaDrmBridge$Stub$Proxy;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/IMediaDrmBridge$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 67
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 71
    nop

    .line 72
    const-string v0, "org.mozilla.gecko.media.IMediaDrmBridge"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_0

    const v2, 0xffffff

    if-gt p1, v2, :cond_0

    .line 73
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 75
    :cond_0
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_1

    .line 76
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 77
    return v1

    .line 79
    :cond_1
    packed-switch p1, :pswitch_data_0

    .line 145
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 138
    :pswitch_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 139
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/IMediaDrmBridge$Stub;->setOriginID(Ljava/lang/String;)V

    .line 140
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 141
    goto :goto_0

    .line 130
    :pswitch_1
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p1

    .line 131
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/IMediaDrmBridge$Stub;->setServerCertificate([B)V

    .line 132
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 133
    goto :goto_0

    .line 124
    :pswitch_2
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/IMediaDrmBridge$Stub;->release()V

    .line 125
    goto :goto_0

    .line 116
    :pswitch_3
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 118
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 119
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/IMediaDrmBridge$Stub;->closeSession(ILjava/lang/String;)V

    .line 120
    goto :goto_0

    .line 105
    :pswitch_4
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 107
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p3

    .line 109
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p2

    .line 110
    invoke-virtual {p0, p1, p3, p2}, Lorg/mozilla/gecko/media/IMediaDrmBridge$Stub;->updateSession(ILjava/lang/String;[B)V

    .line 111
    goto :goto_0

    .line 92
    :pswitch_5
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 94
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p3

    .line 96
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 98
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p2

    .line 99
    invoke-virtual {p0, p1, p3, p4, p2}, Lorg/mozilla/gecko/media/IMediaDrmBridge$Stub;->createSession(IILjava/lang/String;[B)V

    .line 100
    goto :goto_0

    .line 84
    :pswitch_6
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks$Stub;->asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    move-result-object p1

    .line 85
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/IMediaDrmBridge$Stub;->setCallbacks(Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;)V

    .line 86
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 87
    nop

    .line 148
    :goto_0
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
