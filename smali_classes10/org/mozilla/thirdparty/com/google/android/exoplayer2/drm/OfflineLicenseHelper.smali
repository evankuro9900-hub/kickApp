.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;
.super Ljava/lang/Object;
.source "OfflineLicenseHelper.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final DUMMY_DRM_INIT_DATA:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;


# instance fields
.field private final conditionVariable:Landroid/os/ConditionVariable;

.field private final drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final handlerThread:Landroid/os/HandlerThread;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 41
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    const/4 v1, 0x0

    new-array v1, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->DUMMY_DRM_INIT_DATA:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    return-void
.end method

.method public constructor <init>(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;Ljava/util/Map;)V
    .locals 4
    .param p1, "uuid"    # Ljava/util/UUID;
    .param p3, "callback"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/UUID;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider<",
            "TT;>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 127
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper<TT;>;"
    .local p2, "mediaDrmProvider":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider<TT;>;"
    .local p4, "optionalKeyRequestParameters":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "OfflineLicenseHelper"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->handlerThread:Landroid/os/HandlerThread;

    .line 129
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->handlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 130
    new-instance v0, Landroid/os/ConditionVariable;

    invoke-direct {v0}, Landroid/os/ConditionVariable;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->conditionVariable:Landroid/os/ConditionVariable;

    .line 131
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper$1;

    invoke-direct {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper$1;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;)V

    .line 153
    .local v0, "eventListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;
    if-nez p4, :cond_0

    .line 154
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p4

    .line 156
    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;-><init>()V

    .line 159
    invoke-virtual {v1, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->setUuidAndExoMediaDrmProvider(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;

    move-result-object v1

    .line 160
    invoke-virtual {v1, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->setKeyRequestParameters(Ljava/util/Map;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;

    move-result-object v1

    .line 161
    invoke-virtual {v1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->build(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;

    .line 162
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;

    new-instance v2, Landroid/os/Handler;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->handlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->addListener(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;)V

    .line 163
    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;)Landroid/os/ConditionVariable;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;

    .line 39
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->conditionVariable:Landroid/os/ConditionVariable;

    return-object v0
.end method

.method private blockingKeyRequest(I[BLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)[B
    .locals 4
    .param p1, "licenseMode"    # I
    .param p2, "offlineLicenseKeySetId"    # [B
    .param p3, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;
        }
    .end annotation

    .line 242
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->prepare()V

    .line 243
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->openBlockingKeyRequest(I[BLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    move-result-object v0

    .line 245
    .local v0, "drmSession":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<TT;>;"
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getError()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;

    move-result-object v1

    .line 246
    .local v1, "error":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getOfflineLicenseKeySetId()[B

    move-result-object v2

    .line 247
    .local v2, "keySetId":[B
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->release()V

    .line 248
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->release()V

    .line 249
    if-nez v1, :cond_0

    .line 252
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    return-object v3

    .line 250
    :cond_0
    throw v1
.end method

.method public static newWidevineInstance(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$Factory;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;
    .locals 2
    .param p0, "defaultLicenseUrl"    # Ljava/lang/String;
    .param p1, "httpDataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$Factory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$Factory;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/UnsupportedDrmException;
        }
    .end annotation

    .line 61
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->newWidevineInstance(Ljava/lang/String;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$Factory;Ljava/util/Map;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;

    move-result-object v0

    return-object v0
.end method

.method public static newWidevineInstance(Ljava/lang/String;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$Factory;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;
    .locals 1
    .param p0, "defaultLicenseUrl"    # Ljava/lang/String;
    .param p1, "forceDefaultLicenseUrl"    # Z
    .param p2, "httpDataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$Factory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$Factory;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/UnsupportedDrmException;
        }
    .end annotation

    .line 80
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->newWidevineInstance(Ljava/lang/String;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$Factory;Ljava/util/Map;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;

    move-result-object v0

    return-object v0
.end method

.method public static newWidevineInstance(Ljava/lang/String;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$Factory;Ljava/util/Map;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;
    .locals 4
    .param p0, "defaultLicenseUrl"    # Ljava/lang/String;
    .param p1, "forceDefaultLicenseUrl"    # Z
    .param p2, "httpDataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$Factory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$Factory;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/UnsupportedDrmException;
        }
    .end annotation

    .line 105
    .local p3, "optionalKeyRequestParameters":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->WIDEVINE_UUID:Ljava/util/UUID;

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaDrm;->DEFAULT_PROVIDER:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/HttpMediaDrmCallback;

    invoke-direct {v3, p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/HttpMediaDrmCallback;-><init>(Ljava/lang/String;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$Factory;)V

    invoke-direct {v0, v1, v2, v3, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;-><init>(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;Ljava/util/Map;)V

    return-object v0
.end method

.method private openBlockingKeyRequest(I[BLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;
    .locals 2
    .param p1, "licenseMode"    # I
    .param p2, "offlineLicenseKeySetId"    # [B
    .param p3, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[B",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<",
            "TT;>;"
        }
    .end annotation

    .line 257
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->setMode(I[B)V

    .line 258
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->conditionVariable:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->close()V

    .line 259
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->handlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v0, v1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->acquireSession(Landroid/os/Looper;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    move-result-object v0

    .line 262
    .local v0, "drmSession":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<TT;>;"
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->conditionVariable:Landroid/os/ConditionVariable;

    invoke-virtual {v1}, Landroid/os/ConditionVariable;->block()V

    .line 263
    return-object v0
.end method


# virtual methods
.method public declared-synchronized downloadLicense(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)[B
    .locals 2
    .param p1, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;
        }
    .end annotation

    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper<TT;>;"
    monitor-enter p0

    .line 173
    if-eqz p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    :try_start_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 174
    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->blockingKeyRequest(I[BLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 172
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper<TT;>;"
    .end local p1    # "drmInitData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized getLicenseDurationRemainingSec([B)Landroid/util/Pair;
    .locals 6
    .param p1, "offlineLicenseKeySetId"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;
        }
    .end annotation

    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper<TT;>;"
    monitor-enter p0

    .line 213
    :try_start_0
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 214
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->prepare()V

    .line 215
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->DUMMY_DRM_INIT_DATA:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 216
    const/4 v1, 0x1

    invoke-direct {p0, v1, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->openBlockingKeyRequest(I[BLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    move-result-object v0

    .line 218
    .local v0, "drmSession":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<TT;>;"
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->getError()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;

    move-result-object v1

    .line 219
    .local v1, "error":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;
    nop

    .line 220
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/WidevineUtil;->getLicenseDurationRemainingSec(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;)Landroid/util/Pair;

    move-result-object v2

    .line 221
    .local v2, "licenseDurationRemainingSec":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Long;>;"
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;->release()V

    .line 222
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->release()V

    .line 223
    if-eqz v1, :cond_1

    .line 224
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;->getCause()Ljava/lang/Throwable;

    move-result-object v3

    instance-of v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/KeysExpiredException;

    if-eqz v3, :cond_0

    .line 225
    const-wide/16 v3, 0x0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v3

    .line 227
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper<TT;>;"
    :cond_0
    :try_start_1
    throw v1

    .line 229
    :cond_1
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v3

    .line 212
    .end local v0    # "drmSession":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<TT;>;"
    .end local v1    # "error":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;
    .end local v2    # "licenseDurationRemainingSec":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Long;>;"
    .end local p1    # "offlineLicenseKeySetId":[B
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public release()V
    .locals 1

    .line 236
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->handlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 237
    return-void
.end method

.method public declared-synchronized releaseLicense([B)V
    .locals 2
    .param p1, "offlineLicenseKeySetId"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;
        }
    .end annotation

    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper<TT;>;"
    monitor-enter p0

    .line 199
    :try_start_0
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->DUMMY_DRM_INIT_DATA:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    const/4 v1, 0x3

    invoke-direct {p0, v1, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->blockingKeyRequest(I[BLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 202
    monitor-exit p0

    return-void

    .line 198
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper<TT;>;"
    .end local p1    # "offlineLicenseKeySetId":[B
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized renewLicense([B)[B
    .locals 2
    .param p1, "offlineLicenseKeySetId"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;
        }
    .end annotation

    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper<TT;>;"
    monitor-enter p0

    .line 186
    :try_start_0
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->DUMMY_DRM_INIT_DATA:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    const/4 v1, 0x2

    invoke-direct {p0, v1, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->blockingKeyRequest(I[BLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 185
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper<TT;>;"
    .end local p1    # "offlineLicenseKeySetId":[B
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
