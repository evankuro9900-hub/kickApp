.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;
.super Ljava/lang/Object;
.source "DummyExoMediaDrm.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ">()",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<",
            "TT;>;"
        }
    .end annotation

    .line 34
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;-><init>()V

    return-object v0
.end method


# virtual methods
.method public acquire()V
    .locals 0

    .line 95
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    return-void
.end method

.method public closeSession([B)V
    .locals 0
    .param p1, "sessionId"    # [B

    .line 55
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    return-void
.end method

.method public createMediaCrypto([B)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;
    .locals 1
    .param p1, "sessionId"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)TT;"
        }
    .end annotation

    .line 137
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public getExoMediaCryptoType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation

    .line 144
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    const/4 v0, 0x0

    return-object v0
.end method

.method public getKeyRequest([BLjava/util/List;ILjava/util/HashMap;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$KeyRequest;
    .locals 1
    .param p1, "scope"    # [B
    .param p3, "keyType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;",
            ">;I",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$KeyRequest;"
        }
    .end annotation

    .line 64
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    .local p2, "schemeDatas":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;>;"
    .local p4, "optionalParameters":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public getMetrics()Landroid/os/PersistableBundle;
    .locals 1

    .line 111
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPropertyByteArray(Ljava/lang/String;)[B
    .locals 1
    .param p1, "propertyName"    # Ljava/lang/String;

    .line 121
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->EMPTY_BYTE_ARRAY:[B

    return-object v0
.end method

.method public getPropertyString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "propertyName"    # Ljava/lang/String;

    .line 116
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    const-string v0, ""

    return-object v0
.end method

.method public getProvisionRequest()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$ProvisionRequest;
    .locals 1

    .line 77
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public openSession()[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/media/MediaDrmException;
        }
    .end annotation

    .line 49
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    new-instance v0, Landroid/media/MediaDrmException;

    const-string v1, "Attempting to open a session using a dummy ExoMediaDrm."

    invoke-direct {v0, v1}, Landroid/media/MediaDrmException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public provideKeyResponse([B[B)[B
    .locals 1
    .param p1, "scope"    # [B
    .param p2, "response"    # [B

    .line 71
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public provideProvisionResponse([B)V
    .locals 1
    .param p1, "response"    # [B

    .line 83
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public queryKeyStatus([B)Ljava/util/Map;
    .locals 1
    .param p1, "sessionId"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 89
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public release()V
    .locals 0

    .line 100
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    return-void
.end method

.method public restoreKeys([B[B)V
    .locals 1
    .param p1, "sessionId"    # [B
    .param p2, "keySetId"    # [B

    .line 105
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public setOnEventListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$OnEventListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$OnEventListener<",
            "-TT;>;)V"
        }
    .end annotation

    .line 40
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    .local p1, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$OnEventListener;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$OnEventListener<-TT;>;"
    return-void
.end method

.method public setOnKeyStatusChangeListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$OnKeyStatusChangeListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$OnKeyStatusChangeListener<",
            "-TT;>;)V"
        }
    .end annotation

    .line 45
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    .local p1, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$OnKeyStatusChangeListener;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$OnKeyStatusChangeListener<-TT;>;"
    return-void
.end method

.method public setPropertyByteArray(Ljava/lang/String;[B)V
    .locals 0
    .param p1, "propertyName"    # Ljava/lang/String;
    .param p2, "value"    # [B

    .line 132
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    return-void
.end method

.method public setPropertyString(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "propertyName"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 127
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DummyExoMediaDrm<TT;>;"
    return-void
.end method
