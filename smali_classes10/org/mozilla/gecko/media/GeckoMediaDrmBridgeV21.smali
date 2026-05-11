.class public Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;
.super Ljava/lang/Object;
.source "GeckoMediaDrmBridgeV21.java"

# interfaces
.implements Lorg/mozilla/gecko/media/GeckoMediaDrm;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$MediaDrmListener;,
        Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;,
        Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;,
        Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingCreateSessionData;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final DUMMY_KEY_ID:[B

.field private static final INVALID_SESSION_ID:Ljava/lang/String; = "Invalid"

.field public static final LICENSE_REQUEST_INITIAL:I = 0x0

.field public static final LICENSE_REQUEST_RELEASE:I = 0x2

.field public static final LICENSE_REQUEST_RENEWAL:I = 0x1

.field private static final MAX_PROMISE_ID:I = 0x7fffffff

.field public static final UTF_8:Ljava/nio/charset/Charset;

.field private static final WIDEVINE_KEY_SYSTEM:Ljava/lang/String; = "com.widevine.alpha"

.field private static final WIDEVINE_SCHEME_UUID:Ljava/util/UUID;


# instance fields
.field protected final LOGTAG:Ljava/lang/String;

.field private mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

.field private mCrypto:Landroid/media/MediaCrypto;

.field private mCryptoSessionId:Ljava/nio/ByteBuffer;

.field protected mDrm:Landroid/media/MediaDrm;

.field private mHandler:Landroid/os/Handler;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field private mPendingCreateSessionDataQueue:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingCreateSessionData;",
            ">;"
        }
    .end annotation
.end field

.field private mPendingKeyRequest:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;

.field mProvisionTask:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;

.field private mProvisioningPromiseId:I

.field private mSchemeUUID:Ljava/util/UUID;

.field private mSessionIds:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private mSessionMIMETypes:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/nio/ByteBuffer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmPendingKeyRequest(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;)Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mPendingKeyRequest:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSessionMIMETypes(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;)Ljava/util/HashMap;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mSessionMIMETypes:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmPendingKeyRequest(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;)V
    .locals 0

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mPendingKeyRequest:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetCDMUserAgent(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->getCDMUserAgent()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetKeyRequest(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;Ljava/nio/ByteBuffer;[BLjava/lang/String;)Landroid/media/MediaDrm$KeyRequest;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->getKeyRequest(Ljava/nio/ByteBuffer;[BLjava/lang/String;)Landroid/media/MediaDrm$KeyRequest;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$monProvisionResponse(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;I[B)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onProvisionResponse(I[B)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprocessPendingCreateSessionData(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->processPendingCreateSessionData()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrequestLicense(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;[BLandroid/media/MediaDrm$KeyRequest;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->requestLicense([BLandroid/media/MediaDrm$KeyRequest;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartProvisioning(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;I)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->startProvisioning(I)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 35
    new-instance v0, Ljava/util/UUID;

    const-wide v1, -0x121074568629b532L    # -3.563403477674908E221

    const-wide v3, -0x5c37d8232ae2de13L

    invoke-direct {v0, v1, v2, v3, v4}, Ljava/util/UUID;-><init>(JJ)V

    sput-object v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->WIDEVINE_SCHEME_UUID:Ljava/util/UUID;

    .line 40
    const/4 v0, 0x1

    new-array v0, v0, [B

    const/4 v1, 0x0

    aput-byte v1, v0, v1

    sput-object v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->DUMMY_KEY_ID:[B

    .line 42
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->UTF_8:Ljava/nio/charset/Charset;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 121
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->LOGTAG:Ljava/lang/String;

    .line 124
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mProvisioningPromiseId:I

    .line 125
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mSessionIds:Ljava/util/HashSet;

    .line 126
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mSessionMIMETypes:Ljava/util/HashMap;

    .line 127
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mPendingCreateSessionDataQueue:Ljava/util/ArrayDeque;

    .line 129
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->convertKeySystemToSchemeUUID(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mSchemeUUID:Ljava/util/UUID;

    .line 130
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCryptoSessionId:Ljava/nio/ByteBuffer;

    .line 136
    new-instance v0, Landroid/media/MediaDrm;

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mSchemeUUID:Ljava/util/UUID;

    invoke-direct {v0, v1}, Landroid/media/MediaDrm;-><init>(Ljava/util/UUID;)V

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    .line 137
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->configureVendorSpecificProperty()V

    .line 138
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    new-instance v1, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$MediaDrmListener;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$MediaDrmListener;-><init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21-IA;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaDrm;->setOnEventListener(Landroid/media/MediaDrm$OnEventListener;)V

    .line 142
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->ensureMediaCryptoCreated()Z
    :try_end_0
    .catch Landroid/media/NotProvisionedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 146
    goto :goto_0

    .line 143
    :catch_0
    move-exception p1

    .line 145
    const p1, 0x7fffffff

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->startProvisioning(I)V

    .line 147
    :goto_0
    return-void
.end method

.method private static assertTrue(Z)V
    .locals 0

    .line 104
    return-void
.end method

.method private configureVendorSpecificProperty()V
    .locals 3

    .line 107
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->assertTrue(Z)V

    .line 108
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    if-nez v0, :cond_1

    .line 109
    return-void

    .line 112
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    const-string v1, "securityLevel"

    const-string v2, "L3"

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaDrm;->setPropertyString(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mSchemeUUID:Ljava/util/UUID;

    sget-object v1, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->WIDEVINE_SCHEME_UUID:Ljava/util/UUID;

    invoke-virtual {v0, v1}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 115
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    const-string v1, "privacyMode"

    const-string v2, "enable"

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaDrm;->setPropertyString(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    const-string v1, "sessionSharing"

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaDrm;->setPropertyString(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    :cond_2
    return-void
.end method

.method private convertKeySystemToSchemeUUID(Ljava/lang/String;)Ljava/util/UUID;
    .locals 2

    .line 761
    const-string v0, "com.widevine.alpha"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 762
    sget-object p1, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->WIDEVINE_SCHEME_UUID:Ljava/util/UUID;

    return-object p1

    .line 765
    :cond_0
    new-instance p1, Ljava/util/UUID;

    const-wide/16 v0, 0x0

    invoke-direct {p1, v0, v1, v0, v1}, Ljava/util/UUID;-><init>(JJ)V

    return-object p1
.end method

.method private ensureMediaCryptoCreated()Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/media/NotProvisionedException;
        }
    .end annotation

    .line 723
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCrypto:Landroid/media/MediaCrypto;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 724
    return v1

    .line 727
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->openSession()Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCryptoSessionId:Ljava/nio/ByteBuffer;

    .line 728
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCryptoSessionId:Ljava/nio/ByteBuffer;

    if-nez v2, :cond_1

    .line 730
    return v0

    .line 733
    :cond_1
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mSchemeUUID:Ljava/util/UUID;

    invoke-static {v2}, Landroid/media/MediaCrypto;->isCryptoSchemeSupported(Ljava/util/UUID;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 734
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCryptoSessionId:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    .line 735
    new-instance v3, Landroid/media/MediaCrypto;

    iget-object v4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mSchemeUUID:Ljava/util/UUID;

    invoke-direct {v3, v4, v2}, Landroid/media/MediaCrypto;-><init>(Ljava/util/UUID;[B)V

    iput-object v3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCrypto:Landroid/media/MediaCrypto;

    .line 736
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mSessionIds:Ljava/util/HashSet;

    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCryptoSessionId:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/media/MediaCryptoException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/media/NotProvisionedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 744
    return v1

    .line 747
    :cond_2
    return v0

    .line 753
    :catch_0
    move-exception v0

    .line 756
    throw v0

    .line 749
    :catch_1
    move-exception v1

    .line 751
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->release()V

    .line 752
    return v0
.end method

.method private getCDMUserAgent()Ljava/lang/String;
    .locals 1

    .line 771
    const-string v0, "Widevine CDM v1.0"

    return-object v0
.end method

.method private getKeyRequest(Ljava/nio/ByteBuffer;[BLjava/lang/String;)Landroid/media/MediaDrm$KeyRequest;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/media/NotProvisionedException;
        }
    .end annotation

    .line 406
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mProvisioningPromiseId:I

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 408
    return-object v1

    .line 412
    :cond_0
    :try_start_0
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 413
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    .line 414
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    .line 413
    const/4 v6, 0x1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v2 .. v7}, Landroid/media/MediaDrm;->getKeyRequest([B[BLjava/lang/String;ILjava/util/HashMap;)Landroid/media/MediaDrm$KeyRequest;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 415
    :catch_0
    move-exception v0

    move-object p1, v0

    .line 416
    iget-object p2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->LOGTAG:Ljava/lang/String;

    const-string p3, "Got excpetion during MediaDrm.getKeyRequest"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 418
    return-object v1
.end method

.method private onProvisionResponse(I[B)V
    .locals 1

    .line 710
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mProvisionTask:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;

    .line 711
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mProvisioningPromiseId:I

    .line 712
    invoke-direct {p0, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->provideProvisionResponse([B)Z

    move-result p2

    .line 713
    if-eqz p2, :cond_0

    .line 716
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->resumePendingOperations()V

    goto :goto_0

    .line 718
    :cond_0
    const-string p2, "Failed to provide provision response."

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onRejectPromise(ILjava/lang/String;)V

    .line 720
    :goto_0
    return-void
.end method

.method private openSession()Ljava/nio/ByteBuffer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/media/NotProvisionedException;
        }
    .end annotation

    .line 490
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    invoke-virtual {v1}, Landroid/media/MediaDrm;->openSession()[B

    move-result-object v1

    .line 493
    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0
    :try_end_0
    .catch Landroid/media/NotProvisionedException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/media/MediaDrmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 501
    :catch_0
    move-exception v1

    .line 504
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->release()V

    .line 505
    return-object v0

    .line 497
    :catch_1
    move-exception v1

    .line 499
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->release()V

    .line 500
    return-object v0

    .line 494
    :catch_2
    move-exception v0

    .line 496
    throw v0
.end method

.method private processPendingCreateSessionData()V
    .locals 4

    .line 623
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mProvisioningPromiseId:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->assertTrue(Z)V

    .line 625
    :goto_1
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mPendingCreateSessionDataQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 626
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mPendingCreateSessionDataQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingCreateSessionData;

    .line 627
    if-nez v0, :cond_1

    .line 628
    return-void

    .line 633
    :cond_1
    iget v1, v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingCreateSessionData;->mToken:I

    iget v2, v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingCreateSessionData;->mPromiseId:I

    iget-object v3, v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingCreateSessionData;->mMimeType:Ljava/lang/String;

    iget-object v0, v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingCreateSessionData;->mInitData:[B

    invoke-virtual {p0, v1, v2, v3, v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->createSession(IILjava/lang/String;[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 638
    goto :goto_1

    .line 641
    :cond_2
    goto :goto_2

    .line 639
    :catch_0
    move-exception v0

    .line 640
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->LOGTAG:Ljava/lang/String;

    const-string v2, "Got excpetion during processPendingCreateSessionData ..."

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 642
    :goto_2
    return-void
.end method

.method private provideProvisionResponse([B)Z
    .locals 2

    .line 597
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    array-length v1, p1

    if-nez v1, :cond_0

    goto :goto_1

    .line 603
    :cond_0
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    invoke-virtual {v1, p1}, Landroid/media/MediaDrm;->provideProvisionResponse([B)V
    :try_end_0
    .catch Landroid/media/DeniedByServerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 604
    const/4 p1, 0x1

    return p1

    .line 607
    :catch_0
    move-exception p1

    goto :goto_0

    .line 605
    :catch_1
    move-exception p1

    .line 609
    nop

    .line 610
    :goto_0
    return v0

    .line 599
    :cond_1
    :goto_1
    return v0
.end method

.method private requestLicense([BLandroid/media/MediaDrm$KeyRequest;)V
    .locals 1

    .line 679
    if-nez p2, :cond_0

    .line 680
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->LOGTAG:Ljava/lang/String;

    const-string p2, "null key request when requesting license"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 681
    return-void

    .line 685
    :cond_0
    nop

    .line 686
    invoke-virtual {p2}, Landroid/media/MediaDrm$KeyRequest;->getRequestType()I

    move-result v0

    .line 687
    invoke-virtual {p2}, Landroid/media/MediaDrm$KeyRequest;->getData()[B

    move-result-object p2

    invoke-virtual {p0, p1, v0, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onSessionMessage([BI[B)V

    .line 688
    return-void
.end method

.method private resumePendingOperations()V
    .locals 2

    .line 645
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mHandlerThread:Landroid/os/HandlerThread;

    if-nez v0, :cond_0

    .line 646
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "PendingSessionOpsThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mHandlerThread:Landroid/os/HandlerThread;

    .line 647
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 649
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mHandler:Landroid/os/Handler;

    if-nez v0, :cond_1

    .line 650
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mHandler:Landroid/os/Handler;

    .line 652
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mHandler:Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$1;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$1;-><init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 676
    return-void
.end method

.method private savePendingCreateSessionData(II[BLjava/lang/String;)V
    .locals 7

    .line 616
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mPendingCreateSessionDataQueue:Ljava/util/ArrayDeque;

    new-instance v1, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingCreateSessionData;

    const/4 v6, 0x0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingCreateSessionData;-><init>(II[BLjava/lang/String;Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21-IA;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->offer(Ljava/lang/Object;)Z

    .line 618
    return-void
.end method

.method private startProvisioning(I)V
    .locals 4

    .line 693
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mProvisioningPromiseId:I

    if-lez v0, :cond_0

    .line 695
    return-void

    .line 698
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    iput p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mProvisioningPromiseId:I

    .line 699
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    invoke-virtual {v1}, Landroid/media/MediaDrm;->getProvisionRequest()Landroid/media/MediaDrm$ProvisionRequest;

    move-result-object v1

    .line 700
    new-instance v2, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;

    invoke-virtual {v1}, Landroid/media/MediaDrm$ProvisionRequest;->getDefaultUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Landroid/media/MediaDrm$ProvisionRequest;->getData()[B

    move-result-object v1

    invoke-direct {v2, p0, p1, v3, v1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;-><init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;ILjava/lang/String;[B)V

    iput-object v2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mProvisionTask:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;

    .line 701
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mProvisionTask:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;

    new-array v2, v0, [Ljava/lang/Void;

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 705
    goto :goto_0

    .line 702
    :catch_0
    move-exception v1

    .line 703
    const-string v1, "Exception happened in startProvisioning !"

    invoke-virtual {p0, p1, v1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onRejectPromise(ILjava/lang/String;)V

    .line 704
    iput v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mProvisioningPromiseId:I

    .line 706
    :goto_0
    return-void
.end method


# virtual methods
.method protected HandleKeyStatusChangeByDummyKey(Ljava/lang/String;)V
    .locals 4

    .line 342
    const/4 v0, 0x1

    new-array v0, v0, [Lorg/mozilla/gecko/media/SessionKeyInfo;

    .line 343
    new-instance v1, Lorg/mozilla/gecko/media/SessionKeyInfo;

    sget-object v2, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->DUMMY_KEY_ID:[B

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lorg/mozilla/gecko/media/SessionKeyInfo;-><init>([BI)V

    aput-object v1, v0, v3

    .line 344
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onSessionBatchedKeyChanged([B[Lorg/mozilla/gecko/media/SessionKeyInfo;)V

    .line 346
    return-void
.end method

.method public closeSession(ILjava/lang/String;)V
    .locals 2

    .line 255
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    if-nez v0, :cond_0

    .line 256
    const-string p2, "MediaDrm instance doesn\'t exist !!"

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onRejectPromise(ILjava/lang/String;)V

    .line 257
    return-void

    .line 260
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 261
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mSessionIds:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 262
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaDrm;->closeSession([B)V

    .line 263
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onSessionClosed(I[B)V

    .line 264
    return-void
.end method

.method public createSession(IILjava/lang/String;[B)V
    .locals 4

    .line 162
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    if-nez v0, :cond_0

    .line 163
    const-string p1, "MediaDrm instance doesn\'t exist !!"

    invoke-virtual {p0, p2, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onRejectPromise(ILjava/lang/String;)V

    .line 164
    return-void

    .line 167
    :cond_0
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mProvisioningPromiseId:I

    if-lez v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCrypto:Landroid/media/MediaCrypto;

    if-nez v0, :cond_1

    .line 169
    invoke-direct {p0, p1, p2, p4, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->savePendingCreateSessionData(II[BLjava/lang/String;)V

    .line 172
    return-void

    .line 175
    :cond_1
    nop

    .line 177
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->ensureMediaCryptoCreated()Z

    move-result v1

    .line 178
    if-nez v1, :cond_2

    .line 179
    const-string v1, "MediaCrypto intance is not created !"

    invoke-virtual {p0, p2, v1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onRejectPromise(ILjava/lang/String;)V

    .line 180
    return-void

    .line 183
    :cond_2
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->openSession()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 184
    if-nez v0, :cond_3

    .line 185
    const-string v1, "Cannot get a session id from MediaDrm !"

    invoke-virtual {p0, p2, v1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onRejectPromise(ILjava/lang/String;)V

    .line 186
    return-void

    .line 189
    :cond_3
    invoke-direct {p0, v0, p4, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->getKeyRequest(Ljava/nio/ByteBuffer;[BLjava/lang/String;)Landroid/media/MediaDrm$KeyRequest;

    move-result-object v1

    .line 190
    if-nez v1, :cond_4

    .line 191
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/MediaDrm;->closeSession([B)V

    .line 192
    const-string v1, "Cannot get a key request from MediaDrm !"

    invoke-virtual {p0, p2, v1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onRejectPromise(ILjava/lang/String;)V

    .line 193
    return-void

    .line 195
    :cond_4
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v1}, Landroid/media/MediaDrm$KeyRequest;->getData()[B

    move-result-object v3

    invoke-virtual {p0, p1, p2, v2, v3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onSessionCreated(II[B[B)V

    .line 196
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v1}, Landroid/media/MediaDrm$KeyRequest;->getData()[B

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3, v1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onSessionMessage([BI[B)V

    .line 197
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mSessionMIMETypes:Ljava/util/HashMap;

    invoke-virtual {v1, v0, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mSessionIds:Ljava/util/HashSet;

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/media/NotProvisionedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 214
    goto :goto_0

    .line 203
    :catch_0
    move-exception v1

    .line 205
    if-eqz v0, :cond_5

    .line 208
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/media/MediaDrm;->closeSession([B)V

    .line 210
    :cond_5
    invoke-direct {p0, p1, p2, p4, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->savePendingCreateSessionData(II[BLjava/lang/String;)V

    .line 213
    invoke-direct {p0, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->startProvisioning(I)V

    .line 215
    :goto_0
    return-void
.end method

.method public getMediaCrypto()Landroid/media/MediaCrypto;
    .locals 1

    .line 315
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCrypto:Landroid/media/MediaCrypto;

    return-object v0
.end method

.method public isSecureDecoderComonentRequired(Ljava/lang/String;)Z
    .locals 1

    .line 94
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCrypto:Landroid/media/MediaCrypto;

    if-eqz v0, :cond_0

    .line 95
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCrypto:Landroid/media/MediaCrypto;

    invoke-virtual {v0, p1}, Landroid/media/MediaCrypto;->requiresSecureDecoderComponent(Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 97
    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method protected onRejectPromise(ILjava/lang/String;)V
    .locals 1

    .line 397
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->assertTrue(Z)V

    .line 398
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_1

    .line 399
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;->onRejectPromise(ILjava/lang/String;)V

    .line 401
    :cond_1
    return-void
.end method

.method protected onSessionBatchedKeyChanged([B[Lorg/mozilla/gecko/media/SessionKeyInfo;)V
    .locals 1

    .line 390
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->assertTrue(Z)V

    .line 391
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_1

    .line 392
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;->onSessionBatchedKeyChanged([B[Lorg/mozilla/gecko/media/SessionKeyInfo;)V

    .line 394
    :cond_1
    return-void
.end method

.method protected onSessionClosed(I[B)V
    .locals 1

    .line 367
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->assertTrue(Z)V

    .line 368
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_1

    .line 369
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;->onSessionClosed(I[B)V

    .line 371
    :cond_1
    return-void
.end method

.method protected onSessionCreated(II[B[B)V
    .locals 1

    .line 353
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->assertTrue(Z)V

    .line 354
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_1

    .line 355
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    invoke-interface {v0, p1, p2, p3, p4}, Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;->onSessionCreated(II[B[B)V

    .line 357
    :cond_1
    return-void
.end method

.method protected onSessionError([BLjava/lang/String;)V
    .locals 1

    .line 382
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->assertTrue(Z)V

    .line 383
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_1

    .line 384
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;->onSessionError([BLjava/lang/String;)V

    .line 386
    :cond_1
    return-void
.end method

.method protected onSessionMessage([BI[B)V
    .locals 1

    .line 375
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->assertTrue(Z)V

    .line 376
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_1

    .line 377
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;->onSessionMessage([BI[B)V

    .line 379
    :cond_1
    return-void
.end method

.method protected onSessionUpdated(I[B)V
    .locals 1

    .line 360
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->assertTrue(Z)V

    .line 361
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_1

    .line 362
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;->onSessionUpdated(I[B)V

    .line 364
    :cond_1
    return-void
.end method

.method public release()V
    .locals 4

    .line 269
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mProvisionTask:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 270
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mProvisionTask:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->cancel(Z)Z

    .line 271
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mProvisionTask:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;

    .line 273
    :cond_0
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mProvisioningPromiseId:I

    if-lez v0, :cond_1

    .line 274
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mProvisioningPromiseId:I

    const-string v2, "Releasing ... reject provisioning session."

    invoke-virtual {p0, v0, v2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onRejectPromise(ILjava/lang/String;)V

    .line 275
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mProvisioningPromiseId:I

    .line 277
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mPendingKeyRequest:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;

    if-eqz v0, :cond_2

    .line 278
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mPendingKeyRequest:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;

    .line 280
    :cond_2
    :goto_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mPendingCreateSessionDataQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 281
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mPendingCreateSessionDataQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingCreateSessionData;

    .line 282
    if-eqz v0, :cond_3

    .line 283
    iget v0, v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingCreateSessionData;->mPromiseId:I

    const-string v2, "Releasing ... reject all pending sessions."

    invoke-virtual {p0, v0, v2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onRejectPromise(ILjava/lang/String;)V

    .line 285
    :cond_3
    goto :goto_0

    .line 286
    :cond_4
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mPendingCreateSessionDataQueue:Ljava/util/ArrayDeque;

    .line 288
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    if-eqz v0, :cond_6

    .line 289
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mSessionIds:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/nio/ByteBuffer;

    .line 290
    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/media/MediaDrm;->closeSession([B)V

    .line 291
    goto :goto_1

    .line 292
    :cond_5
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    invoke-virtual {v0}, Landroid/media/MediaDrm;->release()V

    .line 293
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    .line 295
    :cond_6
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mSessionIds:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 296
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mSessionIds:Ljava/util/HashSet;

    .line 297
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mSessionMIMETypes:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 298
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mSessionMIMETypes:Ljava/util/HashMap;

    .line 300
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCryptoSessionId:Ljava/nio/ByteBuffer;

    .line 301
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCrypto:Landroid/media/MediaCrypto;

    if-eqz v0, :cond_7

    .line 302
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCrypto:Landroid/media/MediaCrypto;

    invoke-virtual {v0}, Landroid/media/MediaCrypto;->release()V

    .line 303
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCrypto:Landroid/media/MediaCrypto;

    .line 305
    :cond_7
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mHandlerThread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_8

    .line 306
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 307
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mHandlerThread:Landroid/os/HandlerThread;

    .line 309
    :cond_8
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mHandler:Landroid/os/Handler;

    .line 310
    return-void
.end method

.method protected sessionExists(Ljava/nio/ByteBuffer;)Z
    .locals 2

    .line 510
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCryptoSessionId:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 513
    return v1

    .line 515
    :cond_0
    if-nez p1, :cond_1

    .line 517
    return v1

    .line 519
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCryptoSessionId:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mSessionIds:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public setCallbacks(Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;)V
    .locals 1

    .line 151
    if-eqz p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->assertTrue(Z)V

    .line 152
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    .line 153
    return-void
.end method

.method public setOriginID(Ljava/lang/String;)V
    .locals 3

    .line 331
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    if-eqz v0, :cond_0

    .line 335
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    const-string v1, "origin"

    invoke-virtual {v0, v1, p1}, Landroid/media/MediaDrm;->setPropertyString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 338
    goto :goto_0

    .line 336
    :catch_0
    move-exception p1

    .line 337
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->LOGTAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to set origin ID property: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    :goto_0
    return-void

    .line 332
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "MediaDrm instance doesn\'t exist !!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setServerCertificate([B)V
    .locals 2

    .line 321
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    if-eqz v0, :cond_0

    .line 324
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    const-string v1, "serviceCertificate"

    invoke-virtual {v0, v1, p1}, Landroid/media/MediaDrm;->setPropertyByteArray(Ljava/lang/String;[B)V

    .line 325
    return-void

    .line 322
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "MediaDrm instance doesn\'t exist !!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public updateSession(ILjava/lang/String;[B)V
    .locals 3

    .line 220
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    if-nez v0, :cond_0

    .line 221
    const-string p2, "MediaDrm instance doesn\'t exist !!"

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onRejectPromise(ILjava/lang/String;)V

    .line 222
    return-void

    .line 225
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 226
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->sessionExists(Ljava/nio/ByteBuffer;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 227
    const-string p2, "Invalid session during updateSession."

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onRejectPromise(ILjava/lang/String;)V

    .line 228
    return-void

    .line 232
    :cond_1
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->mDrm:Landroid/media/MediaDrm;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v1, v2, p3}, Landroid/media/MediaDrm;->provideKeyResponse([B[B)[B

    .line 240
    invoke-virtual {p0, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->HandleKeyStatusChangeByDummyKey(Ljava/lang/String;)V

    .line 241
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onSessionUpdated(I[B)V
    :try_end_0
    .catch Landroid/media/NotProvisionedException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Landroid/media/DeniedByServerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 242
    return-void

    .line 243
    :catch_0
    move-exception p2

    goto :goto_0

    :catch_1
    move-exception p2

    goto :goto_0

    :catch_2
    move-exception p2

    .line 245
    :goto_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    const-string p3, "Got exception during updateSession."

    invoke-virtual {p0, p2, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onSessionError([BLjava/lang/String;)V

    .line 246
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->onRejectPromise(ILjava/lang/String;)V

    .line 248
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->release()V

    .line 249
    return-void
.end method
