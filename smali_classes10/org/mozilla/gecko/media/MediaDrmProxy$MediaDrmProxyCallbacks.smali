.class public Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;
.super Ljava/lang/Object;
.source "MediaDrmProxy.java"

# interfaces
.implements Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/MediaDrmProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MediaDrmProxyCallbacks"
.end annotation


# instance fields
.field private final mNativeCallbacks:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

.field private final mProxy:Lorg/mozilla/gecko/media/MediaDrmProxy;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/media/MediaDrmProxy;Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;)V
    .locals 0

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    iput-object p2, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mNativeCallbacks:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    .line 125
    iput-object p1, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mProxy:Lorg/mozilla/gecko/media/MediaDrmProxy;

    .line 126
    return-void
.end method


# virtual methods
.method public onRejectPromise(ILjava/lang/String;)V
    .locals 1

    .line 178
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mProxy:Lorg/mozilla/gecko/media/MediaDrmProxy;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/MediaDrmProxy;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 179
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mNativeCallbacks:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onRejectPromise(ILjava/lang/String;)V

    .line 181
    :cond_0
    return-void
.end method

.method public onSessionBatchedKeyChanged([B[Lorg/mozilla/gecko/media/SessionKeyInfo;)V
    .locals 1

    .line 171
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mProxy:Lorg/mozilla/gecko/media/MediaDrmProxy;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/MediaDrmProxy;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 172
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mNativeCallbacks:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onSessionBatchedKeyChanged([B[Lorg/mozilla/gecko/media/SessionKeyInfo;)V

    .line 174
    :cond_0
    return-void
.end method

.method public onSessionClosed(I[B)V
    .locals 1

    .line 148
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mProxy:Lorg/mozilla/gecko/media/MediaDrmProxy;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/MediaDrmProxy;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 149
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mNativeCallbacks:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onSessionClosed(I[B)V

    .line 151
    :cond_0
    return-void
.end method

.method public onSessionCreated(II[B[B)V
    .locals 1

    .line 134
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mProxy:Lorg/mozilla/gecko/media/MediaDrmProxy;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/MediaDrmProxy;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 135
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mNativeCallbacks:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    invoke-interface {v0, p1, p2, p3, p4}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onSessionCreated(II[B[B)V

    .line 137
    :cond_0
    return-void
.end method

.method public onSessionError([BLjava/lang/String;)V
    .locals 1

    .line 163
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mProxy:Lorg/mozilla/gecko/media/MediaDrmProxy;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/MediaDrmProxy;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 164
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mNativeCallbacks:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onSessionError([BLjava/lang/String;)V

    .line 166
    :cond_0
    return-void
.end method

.method public onSessionMessage([BI[B)V
    .locals 1

    .line 156
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mProxy:Lorg/mozilla/gecko/media/MediaDrmProxy;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/MediaDrmProxy;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 157
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mNativeCallbacks:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onSessionMessage([BI[B)V

    .line 159
    :cond_0
    return-void
.end method

.method public onSessionUpdated(I[B)V
    .locals 1

    .line 141
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mProxy:Lorg/mozilla/gecko/media/MediaDrmProxy;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/MediaDrmProxy;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 142
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mNativeCallbacks:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onSessionUpdated(I[B)V

    .line 144
    :cond_0
    return-void
.end method
