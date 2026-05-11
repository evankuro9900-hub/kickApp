.class Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;
.super Ljava/lang/Object;
.source "DefaultDrmSession.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ReleaseCallback;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ResponseHandler;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$UnexpectedDrmSessionException;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<",
        "TT;>;"
    }
.end annotation


# static fields
.field private static final MAX_LICENSE_DURATION_TO_RENEW_SECONDS:I = 0x3c

.field private static final MSG_KEYS:I = 0x1

.field private static final MSG_PROVISION:I = 0x0

.field private static final TAG:Ljava/lang/String; = "DefaultDrmSession"


# instance fields
.field final callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;

.field private currentKeyRequest:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$KeyRequest;

.field private currentProvisionRequest:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$ProvisionRequest;

.field private final eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private final isPlaceholderSession:Z

.field private final keyRequestParameters:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private lastException:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;

.field private final loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

.field private mediaCrypto:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final mediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final mode:I

.field private offlineLicenseKeySetId:[B

.field private final playClearSamplesWithoutKeys:Z

.field private final provisioningManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager<",
            "TT;>;"
        }
    .end annotation
.end field

.field private referenceCount:I

.field private final releaseCallback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ReleaseCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ReleaseCallback<",
            "TT;>;"
        }
    .end annotation
.end field

.field private requestHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<",
            "TT;>.RequestHandler;"
        }
    .end annotation
.end field

.field private requestHandlerThread:Landroid/os/HandlerThread;

.field final responseHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ResponseHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<",
            "TT;>.ResponseHandler;"
        }
    .end annotation
.end field

.field public final schemeDatas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;",
            ">;"
        }
    .end annotation
.end field

.field private sessionId:[B

.field private state:I

.field final uuid:Ljava/util/UUID;


# direct methods
.method public constructor <init>(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ReleaseCallback;Ljava/util/List;IZZ[BLjava/util/HashMap;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;Landroid/os/Looper;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;)V
    .locals 1
    .param p1, "uuid"    # Ljava/util/UUID;
    .param p6, "mode"    # I
    .param p7, "playClearSamplesWithoutKeys"    # Z
    .param p8, "isPlaceholderSession"    # Z
    .param p9, "offlineLicenseKeySetId"    # [B
    .param p11, "callback"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;
    .param p12, "playbackLooper"    # Landroid/os/Looper;
    .param p14, "loadErrorHandlingPolicy"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/UUID;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm<",
            "TT;>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager<",
            "TT;>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ReleaseCallback<",
            "TT;>;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;",
            ">;IZZ[B",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;",
            "Landroid/os/Looper;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;",
            ")V"
        }
    .end annotation

    .line 166
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    .local p2, "mediaDrm":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm<TT;>;"
    .local p3, "provisioningManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager<TT;>;"
    .local p4, "releaseCallback":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ReleaseCallback;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ReleaseCallback<TT;>;"
    .local p5, "schemeDatas":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;>;"
    .local p10, "keyRequestParameters":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .local p13, "eventDispatcher":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 167
    const/4 v0, 0x1

    if-eq p6, v0, :cond_0

    const/4 v0, 0x3

    if-ne p6, v0, :cond_1

    .line 169
    :cond_0
    invoke-static {p9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    :cond_1
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->uuid:Ljava/util/UUID;

    .line 172
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->provisioningManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager;

    .line 173
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->releaseCallback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ReleaseCallback;

    .line 174
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    .line 175
    iput p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mode:I

    .line 176
    iput-boolean p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->playClearSamplesWithoutKeys:Z

    .line 177
    iput-boolean p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->isPlaceholderSession:Z

    .line 178
    if-eqz p9, :cond_2

    .line 179
    iput-object p9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->offlineLicenseKeySetId:[B

    .line 180
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->schemeDatas:Ljava/util/List;

    goto :goto_0

    .line 182
    :cond_2
    invoke-static {p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->schemeDatas:Ljava/util/List;

    .line 184
    :goto_0
    iput-object p10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->keyRequestParameters:Ljava/util/HashMap;

    .line 185
    iput-object p11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;

    .line 186
    iput-object p13, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;

    .line 187
    iput-object p14, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 188
    const/4 v0, 0x2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->state:I

    .line 189
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ResponseHandler;

    invoke-direct {v0, p0, p12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ResponseHandler;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->responseHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ResponseHandler;

    .line 190
    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;
    .param p1, "x1"    # Ljava/lang/Object;
    .param p2, "x2"    # Ljava/lang/Object;

    .line 50
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->onProvisionResponse(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;
    .param p1, "x1"    # Ljava/lang/Object;
    .param p2, "x2"    # Ljava/lang/Object;

    .line 50
    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->onKeyResponse(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    .line 50
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    return-object v0
.end method

.method private doLicense(Z)V
    .locals 8
    .param p1, "allowRetry"    # Z
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "sessionId"
        }
    .end annotation

    .line 359
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->isPlaceholderSession:Z

    if-eqz v0, :cond_0

    .line 360
    return-void

    .line 362
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->sessionId:[B

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 363
    .local v0, "sessionId":[B
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mode:I

    const/4 v2, 0x2

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_1

    .line 392
    :pswitch_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->offlineLicenseKeySetId:[B

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 393
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->sessionId:[B

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 396
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->restoreKeys()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 397
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->offlineLicenseKeySetId:[B

    const/4 v2, 0x3

    invoke-direct {p0, v1, v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->postKeyRequest([BIZ)V

    goto :goto_1

    .line 387
    :pswitch_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->offlineLicenseKeySetId:[B

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->restoreKeys()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 388
    :cond_1
    invoke-direct {p0, v0, v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->postKeyRequest([BIZ)V

    goto :goto_1

    .line 366
    :pswitch_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->offlineLicenseKeySetId:[B

    if-nez v1, :cond_2

    .line 367
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->postKeyRequest([BIZ)V

    goto :goto_1

    .line 368
    :cond_2
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->state:I

    const/4 v3, 0x4

    if-eq v1, v3, :cond_3

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->restoreKeys()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 369
    :cond_3
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->getLicenseDurationRemainingSec()J

    move-result-wide v4

    .line 370
    .local v4, "licenseDurationRemainingSec":J
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mode:I

    if-nez v1, :cond_4

    const-wide/16 v6, 0x3c

    cmp-long v1, v4, v6

    if-gtz v1, :cond_4

    .line 372
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Offline license has expired or will expire soon. Remaining seconds: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "DefaultDrmSession"

    invoke-static {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    invoke-direct {p0, v0, v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->postKeyRequest([BIZ)V

    goto :goto_0

    .line 378
    :cond_4
    const-wide/16 v1, 0x0

    cmp-long v1, v4, v1

    if-gtz v1, :cond_5

    .line 379
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/KeysExpiredException;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/KeysExpiredException;-><init>()V

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->onError(Ljava/lang/Exception;)V

    goto :goto_0

    .line 381
    :cond_5
    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->state:I

    .line 382
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;

    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;->dispatch(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher$Event;)V

    .line 384
    .end local v4    # "licenseDurationRemainingSec":J
    :goto_0
    nop

    .line 403
    :cond_6
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private getLicenseDurationRemainingSec()J
    .locals 5

    .line 418
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->WIDEVINE_UUID:Ljava/util/UUID;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->uuid:Ljava/util/UUID;

    invoke-virtual {v0, v1}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 419
    const-wide v0, 0x7fffffffffffffffL

    return-wide v0

    .line 421
    :cond_0
    nop

    .line 422
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/WidevineUtil;->getLicenseDurationRemainingSec(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)Landroid/util/Pair;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    .line 423
    .local v0, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Long;>;"
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iget-object v3, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    return-wide v1
.end method

.method private isOpen()Z
    .locals 2
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNullIf;
        expression = {
            "sessionId"
        }
        result = true
    .end annotation

    .line 496
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->state:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->state:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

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

.method static synthetic lambda$onError$0(Ljava/lang/Exception;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;)V
    .locals 0
    .param p0, "e"    # Ljava/lang/Exception;
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;

    .line 487
    invoke-interface {p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;->onDrmSessionManagerError(Ljava/lang/Exception;)V

    return-void
.end method

.method private onError(Ljava/lang/Exception;)V
    .locals 2
    .param p1, "e"    # Ljava/lang/Exception;

    .line 486
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;-><init>(Ljava/lang/Throwable;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->lastException:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;

    .line 487
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$$ExternalSyntheticLambda4;

    invoke-direct {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$$ExternalSyntheticLambda4;-><init>(Ljava/lang/Exception;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;->dispatch(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher$Event;)V

    .line 488
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->state:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 489
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->state:I

    .line 491
    :cond_0
    return-void
.end method

.method private onKeyResponse(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 4
    .param p1, "request"    # Ljava/lang/Object;
    .param p2, "response"    # Ljava/lang/Object;

    .line 437
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->currentKeyRequest:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$KeyRequest;

    if-ne p1, v0, :cond_5

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 441
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->currentKeyRequest:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$KeyRequest;

    .line 443
    instance-of v0, p2, Ljava/lang/Exception;

    if-eqz v0, :cond_1

    .line 444
    move-object v0, p2

    check-cast v0, Ljava/lang/Exception;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->onKeysError(Ljava/lang/Exception;)V

    .line 445
    return-void

    .line 449
    :cond_1
    :try_start_0
    move-object v0, p2

    check-cast v0, [B

    .line 450
    .local v0, "responseData":[B
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mode:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 454
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    .line 450
    const/4 v3, 0x3

    if-ne v1, v3, :cond_2

    .line 451
    :try_start_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->offlineLicenseKeySetId:[B

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-interface {v2, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;->provideKeyResponse([B[B)[B

    .line 452
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;

    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;->dispatch(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher$Event;)V

    goto :goto_0

    .line 454
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->sessionId:[B

    invoke-interface {v2, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;->provideKeyResponse([B[B)[B

    move-result-object v1

    .line 455
    .local v1, "keySetId":[B
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mode:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_3

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mode:I

    if-nez v2, :cond_4

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->offlineLicenseKeySetId:[B

    if-eqz v2, :cond_4

    :cond_3
    if-eqz v1, :cond_4

    array-length v2, v1

    if-eqz v2, :cond_4

    .line 460
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->offlineLicenseKeySetId:[B

    .line 462
    :cond_4
    const/4 v2, 0x4

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->state:I

    .line 463
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;->dispatch(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher$Event;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 467
    .end local v0    # "responseData":[B
    .end local v1    # "keySetId":[B
    :goto_0
    goto :goto_1

    .line 465
    :catch_0
    move-exception v0

    .line 466
    .local v0, "e":Ljava/lang/Exception;
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->onKeysError(Ljava/lang/Exception;)V

    .line 468
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    return-void

    .line 439
    :cond_5
    :goto_2
    return-void
.end method

.method private onKeysError(Ljava/lang/Exception;)V
    .locals 1
    .param p1, "e"    # Ljava/lang/Exception;

    .line 478
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    instance-of v0, p1, Landroid/media/NotProvisionedException;

    if-eqz v0, :cond_0

    .line 479
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->provisioningManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager;

    invoke-interface {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager;->provisionRequired(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;)V

    goto :goto_0

    .line 481
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->onError(Ljava/lang/Exception;)V

    .line 483
    :goto_0
    return-void
.end method

.method private onKeysRequired()V
    .locals 2

    .line 471
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mode:I

    if-nez v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->state:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 472
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->sessionId:[B

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 473
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->doLicense(Z)V

    .line 475
    :cond_0
    return-void
.end method

.method private onProvisionResponse(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2
    .param p1, "request"    # Ljava/lang/Object;
    .param p2, "response"    # Ljava/lang/Object;

    .line 336
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->currentProvisionRequest:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$ProvisionRequest;

    if-ne p1, v0, :cond_2

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->state:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 340
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->currentProvisionRequest:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$ProvisionRequest;

    .line 342
    instance-of v0, p2, Ljava/lang/Exception;

    if-eqz v0, :cond_1

    .line 343
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->provisioningManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager;

    move-object v1, p2

    check-cast v1, Ljava/lang/Exception;

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager;->onProvisionError(Ljava/lang/Exception;)V

    .line 344
    return-void

    .line 348
    :cond_1
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    move-object v1, p2

    check-cast v1, [B

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;->provideProvisionResponse([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 352
    nop

    .line 354
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->provisioningManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager;->onProvisionCompleted()V

    .line 355
    return-void

    .line 349
    :catch_0
    move-exception v0

    .line 350
    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->provisioningManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager;

    invoke-interface {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager;->onProvisionError(Ljava/lang/Exception;)V

    .line 351
    return-void

    .line 338
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_2
    :goto_0
    return-void
.end method

.method private openInternal(Z)Z
    .locals 3
    .param p1, "allowProvisioning"    # Z
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNullIf;
        expression = {
            "sessionId"
        }
        result = true
    .end annotation

    .line 310
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->isOpen()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 312
    return v1

    .line 316
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;->openSession()[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->sessionId:[B

    .line 317
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->sessionId:[B

    invoke-interface {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;->createMediaCrypto([B)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mediaCrypto:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;

    .line 318
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;

    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;->dispatch(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher$Event;)V

    .line 319
    const/4 v0, 0x3

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->state:I

    .line 320
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->sessionId:[B

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Landroid/media/NotProvisionedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 321
    return v1

    .line 328
    :catch_0
    move-exception v0

    .line 329
    .local v0, "e":Ljava/lang/Exception;
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->onError(Ljava/lang/Exception;)V

    goto :goto_1

    .line 322
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v0

    .line 323
    .local v0, "e":Landroid/media/NotProvisionedException;
    if-eqz p1, :cond_1

    .line 324
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->provisioningManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager;

    invoke-interface {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager;->provisionRequired(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;)V

    goto :goto_0

    .line 326
    :cond_1
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->onError(Ljava/lang/Exception;)V

    .line 330
    .end local v0    # "e":Landroid/media/NotProvisionedException;
    :goto_0
    nop

    .line 332
    :goto_1
    const/4 v0, 0x0

    return v0
.end method

.method private postKeyRequest([BIZ)V
    .locals 3
    .param p1, "scope"    # [B
    .param p2, "type"    # I
    .param p3, "allowRetry"    # Z

    .line 428
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->schemeDatas:Ljava/util/List;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->keyRequestParameters:Ljava/util/HashMap;

    invoke-interface {v0, p1, v1, p2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;->getKeyRequest([BLjava/util/List;ILjava/util/HashMap;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$KeyRequest;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->currentKeyRequest:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$KeyRequest;

    .line 429
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->requestHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->currentKeyRequest:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$KeyRequest;

    .line 430
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;->post(ILjava/lang/Object;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 433
    goto :goto_0

    .line 431
    :catch_0
    move-exception v0

    .line 432
    .local v0, "e":Ljava/lang/Exception;
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->onKeysError(Ljava/lang/Exception;)V

    .line 434
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private restoreKeys()Z
    .locals 3
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "sessionId",
            "offlineLicenseKeySetId"
        }
    .end annotation

    .line 408
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->sessionId:[B

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->offlineLicenseKeySetId:[B

    invoke-interface {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;->restoreKeys([B[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 409
    const/4 v0, 0x1

    return v0

    .line 410
    :catch_0
    move-exception v0

    .line 411
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "DefaultDrmSession"

    const-string v2, "Error trying to restore keys."

    invoke-static {v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 412
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->onError(Ljava/lang/Exception;)V

    .line 414
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public acquire()V
    .locals 4

    .line 264
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->referenceCount:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ltz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 265
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->referenceCount:I

    add-int/2addr v0, v2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->referenceCount:I

    if-ne v0, v2, :cond_2

    .line 266
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->state:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    move v1, v2

    :cond_1
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 267
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "DrmRequestHandler"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->requestHandlerThread:Landroid/os/HandlerThread;

    .line 268
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->requestHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 269
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->requestHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->requestHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;

    .line 270
    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->openInternal(Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 271
    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->doLicense(Z)V

    .line 274
    :cond_2
    return-void
.end method

.method public final getError()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;
    .locals 2

    .line 242
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->lastException:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final getMediaCrypto()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 247
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mediaCrypto:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;

    return-object v0
.end method

.method public getOfflineLicenseKeySetId()[B
    .locals 1

    .line 259
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->offlineLicenseKeySetId:[B

    return-object v0
.end method

.method public final getState()I
    .locals 1

    .line 232
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->state:I

    return v0
.end method

.method public hasSessionId([B)Z
    .locals 1
    .param p1, "sessionId"    # [B

    .line 193
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->sessionId:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    return v0
.end method

.method public onMediaDrmEvent(I)V
    .locals 0
    .param p1, "what"    # I

    .line 197
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 199
    :pswitch_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->onKeysRequired()V

    .line 200
    nop

    .line 204
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method

.method public onProvisionCompleted()V
    .locals 1

    .line 218
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->openInternal(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 219
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->doLicense(Z)V

    .line 221
    :cond_0
    return-void
.end method

.method public onProvisionError(Ljava/lang/Exception;)V
    .locals 0
    .param p1, "error"    # Ljava/lang/Exception;

    .line 224
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->onError(Ljava/lang/Exception;)V

    .line 225
    return-void
.end method

.method public playClearSamplesWithoutKeys()Z
    .locals 1

    .line 237
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->playClearSamplesWithoutKeys:Z

    return v0
.end method

.method public provision()V
    .locals 4

    .line 209
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;->getProvisionRequest()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$ProvisionRequest;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->currentProvisionRequest:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$ProvisionRequest;

    .line 210
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->requestHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->currentProvisionRequest:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$ProvisionRequest;

    .line 213
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 211
    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;->post(ILjava/lang/Object;Z)V

    .line 215
    return-void
.end method

.method public queryKeyStatus()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 253
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->sessionId:[B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->sessionId:[B

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;->queryKeyStatus([B)Ljava/util/Map;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public release()V
    .locals 3

    .line 278
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->referenceCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->referenceCount:I

    if-nez v0, :cond_1

    .line 280
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->state:I

    .line 281
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->responseHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ResponseHandler;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ResponseHandler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ResponseHandler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 282
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->requestHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 283
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->requestHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;

    .line 284
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->requestHandlerThread:Landroid/os/HandlerThread;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 285
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->requestHandlerThread:Landroid/os/HandlerThread;

    .line 286
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mediaCrypto:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;

    .line 287
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->lastException:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;

    .line 288
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->currentKeyRequest:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$KeyRequest;

    .line 289
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->currentProvisionRequest:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$ProvisionRequest;

    .line 290
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->sessionId:[B

    if-eqz v0, :cond_0

    .line 291
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->mediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->sessionId:[B

    invoke-interface {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;->closeSession([B)V

    .line 292
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->sessionId:[B

    .line 293
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;->dispatch(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher$Event;)V

    .line 295
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->releaseCallback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ReleaseCallback;

    invoke-interface {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ReleaseCallback;->onSessionReleased(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;)V

    .line 297
    :cond_1
    return-void
.end method
