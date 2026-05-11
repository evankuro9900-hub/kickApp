.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;
.super Ljava/lang/Object;
.source "DefaultDrmSessionManager.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$ProvisioningManagerImpl;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MediaDrmEventListener;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MissingSchemeDataException;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MediaDrmHandler;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Mode;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
        "TT;>;"
    }
.end annotation


# static fields
.field public static final INITIAL_DRM_REQUEST_RETRY_COUNT:I = 0x3

.field public static final MODE_DOWNLOAD:I = 0x2

.field public static final MODE_PLAYBACK:I = 0x0

.field public static final MODE_QUERY:I = 0x1

.field public static final MODE_RELEASE:I = 0x3

.field public static final PLAYREADY_CUSTOM_DATA_KEY:Ljava/lang/String; = "PRCustomData"

.field private static final TAG:Ljava/lang/String; = "DefaultDrmSessionMgr"


# instance fields
.field private final callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;

.field private final eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private exoMediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final exoMediaDrmProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider<",
            "TT;>;"
        }
    .end annotation
.end field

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

.field private final loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

.field volatile mediaDrmHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MediaDrmHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<",
            "TT;>.MediaDrmHandler;"
        }
    .end annotation
.end field

.field private mode:I

.field private final multiSession:Z

.field private noMultiSessionDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<",
            "TT;>;"
        }
    .end annotation
.end field

.field private offlineLicenseKeySetId:[B

.field private placeholderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final playClearSamplesWithoutKeys:Z

.field private playbackLooper:Landroid/os/Looper;

.field private prepareCallsCount:I

.field private final provisioningManagerImpl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$ProvisioningManagerImpl;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<",
            "TT;>.ProvisioningManagerImpl;"
        }
    .end annotation
.end field

.field private final provisioningSessions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field private final sessions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field private final useDrmSessionsForClearContentTrackTypes:[I

.field private final uuid:Ljava/util/UUID;


# direct methods
.method public static synthetic $r8$lambda$non3070eE5xJvWXL8A1I5m379QA(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->onSessionReleased(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;)V

    return-void
.end method

.method private constructor <init>(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;Ljava/util/HashMap;Z[IZLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;)V
    .locals 2
    .param p1, "uuid"    # Ljava/util/UUID;
    .param p3, "callback"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;
    .param p5, "multiSession"    # Z
    .param p6, "useDrmSessionsForClearContentTrackTypes"    # [I
    .param p7, "playClearSamplesWithoutKeys"    # Z
    .param p8, "loadErrorHandlingPolicy"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/UUID;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider<",
            "TT;>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z[IZ",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;",
            ")V"
        }
    .end annotation

    .line 352
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<TT;>;"
    .local p2, "exoMediaDrmProvider":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider<TT;>;"
    .local p4, "keyRequestParameters":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 353
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 354
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->COMMON_PSSH_UUID:Ljava/util/UUID;

    invoke-virtual {v0, p1}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "Use C.CLEARKEY_UUID instead"

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 355
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->uuid:Ljava/util/UUID;

    .line 356
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->exoMediaDrmProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;

    .line 357
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;

    .line 358
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->keyRequestParameters:Ljava/util/HashMap;

    .line 359
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;

    .line 360
    iput-boolean p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->multiSession:Z

    .line 361
    iput-object p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->useDrmSessionsForClearContentTrackTypes:[I

    .line 362
    iput-boolean p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->playClearSamplesWithoutKeys:Z

    .line 363
    iput-object p8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 364
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$ProvisioningManagerImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$ProvisioningManagerImpl;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$1;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->provisioningManagerImpl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$ProvisioningManagerImpl;

    .line 365
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->mode:I

    .line 366
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->sessions:Ljava/util/List;

    .line 367
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->provisioningSessions:Ljava/util/List;

    .line 368
    return-void
.end method

.method synthetic constructor <init>(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;Ljava/util/HashMap;Z[IZLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$1;)V
    .locals 0
    .param p1, "x0"    # Ljava/util/UUID;
    .param p2, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;
    .param p3, "x2"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;
    .param p4, "x3"    # Ljava/util/HashMap;
    .param p5, "x4"    # Z
    .param p6, "x5"    # [I
    .param p7, "x6"    # Z
    .param p8, "x7"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;
    .param p9, "x8"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$1;

    .line 47
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<TT;>;"
    invoke-direct/range {p0 .. p8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;-><init>(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;Ljava/util/HashMap;Z[IZLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;Ljava/util/HashMap;)V
    .locals 8
    .param p1, "uuid"    # Ljava/util/UUID;
    .param p3, "callback"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/UUID;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm<",
            "TT;>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 276
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<TT;>;"
    .local p2, "exoMediaDrm":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm<TT;>;"
    .local p4, "keyRequestParameters":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    nop

    .line 280
    if-nez p4, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v5, v0

    goto :goto_0

    :cond_0
    move-object v5, p4

    .line 276
    :goto_0
    const/4 v6, 0x0

    const/4 v7, 0x3

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    .end local p1    # "uuid":Ljava/util/UUID;
    .end local p2    # "exoMediaDrm":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm<TT;>;"
    .end local p3    # "callback":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;
    .local v2, "uuid":Ljava/util/UUID;
    .local v3, "exoMediaDrm":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm<TT;>;"
    .local v4, "callback":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;
    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;-><init>(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;Ljava/util/HashMap;ZI)V

    .line 283
    return-void
.end method

.method public constructor <init>(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;Ljava/util/HashMap;Z)V
    .locals 8
    .param p1, "uuid"    # Ljava/util/UUID;
    .param p3, "callback"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;
    .param p5, "multiSession"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/UUID;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm<",
            "TT;>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 302
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<TT;>;"
    .local p2, "exoMediaDrm":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm<TT;>;"
    .local p4, "keyRequestParameters":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    nop

    .line 306
    if-nez p4, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v5, v0

    goto :goto_0

    :cond_0
    move-object v5, p4

    .line 302
    :goto_0
    const/4 v7, 0x3

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v6, p5

    .end local p1    # "uuid":Ljava/util/UUID;
    .end local p2    # "exoMediaDrm":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm<TT;>;"
    .end local p3    # "callback":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;
    .end local p5    # "multiSession":Z
    .local v2, "uuid":Ljava/util/UUID;
    .local v3, "exoMediaDrm":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm<TT;>;"
    .local v4, "callback":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;
    .local v6, "multiSession":Z
    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;-><init>(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;Ljava/util/HashMap;ZI)V

    .line 309
    return-void
.end method

.method public constructor <init>(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;Ljava/util/HashMap;ZI)V
    .locals 9
    .param p1, "uuid"    # Ljava/util/UUID;
    .param p3, "callback"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;
    .param p5, "multiSession"    # Z
    .param p6, "initialDrmRequestRetryCount"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/UUID;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm<",
            "TT;>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;ZI)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 331
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<TT;>;"
    .local p2, "exoMediaDrm":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm<TT;>;"
    .local p4, "keyRequestParameters":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$AppManagedProvider;

    invoke-direct {v2, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$AppManagedProvider;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;)V

    .line 335
    if-nez p4, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v4, v0

    goto :goto_0

    :cond_0
    move-object v4, p4

    :goto_0
    const/4 v0, 0x0

    new-array v6, v0, [I

    new-instance v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultLoadErrorHandlingPolicy;

    invoke-direct {v8, p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultLoadErrorHandlingPolicy;-><init>(I)V

    .line 331
    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p3

    move v5, p5

    .end local p1    # "uuid":Ljava/util/UUID;
    .end local p3    # "callback":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;
    .end local p5    # "multiSession":Z
    .local v1, "uuid":Ljava/util/UUID;
    .local v3, "callback":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;
    .local v5, "multiSession":Z
    invoke-direct/range {v0 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;-><init>(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;Ljava/util/HashMap;Z[IZLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;)V

    .line 340
    return-void
.end method

.method static synthetic access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;

    .line 47
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->sessions:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;

    .line 47
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->provisioningSessions:Ljava/util/List;

    return-object v0
.end method

.method private assertExpectedPlaybackLooper(Landroid/os/Looper;)V
    .locals 1
    .param p1, "playbackLooper"    # Landroid/os/Looper;

    .line 551
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->playbackLooper:Landroid/os/Looper;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->playbackLooper:Landroid/os/Looper;

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 552
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->playbackLooper:Landroid/os/Looper;

    .line 553
    return-void
.end method

.method private createNewDefaultSession(Ljava/util/List;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;
    .locals 17
    .param p2, "isPlaceholderSession"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;",
            ">;Z)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<",
            "TT;>;"
        }
    .end annotation

    .line 563
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<TT;>;"
    .local p1, "schemeDatas":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;>;"
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->exoMediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 565
    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->playClearSamplesWithoutKeys:Z

    or-int v9, v1, p2

    .line 566
    .local v9, "playClearSamplesWithoutKeys":Z
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->uuid:Ljava/util/UUID;

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->exoMediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->provisioningManagerImpl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$ProvisioningManagerImpl;

    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$$ExternalSyntheticLambda0;

    invoke-direct {v6, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;)V

    iget v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->mode:I

    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->offlineLicenseKeySetId:[B

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->keyRequestParameters:Ljava/util/HashMap;

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->playbackLooper:Landroid/os/Looper;

    .line 578
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Landroid/os/Looper;

    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    move-object/from16 v7, p1

    move/from16 v10, p2

    move-object/from16 v16, v1

    invoke-direct/range {v2 .. v16}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;-><init>(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ProvisioningManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ReleaseCallback;Ljava/util/List;IZZ[BLjava/util/HashMap;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;Landroid/os/Looper;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;)V

    .line 566
    return-object v2
.end method

.method private static getSchemeDatas(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Ljava/util/UUID;Z)Ljava/util/List;
    .locals 5
    .param p0, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .param p1, "uuid"    # Ljava/util/UUID;
    .param p2, "allowMissingData"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            "Ljava/util/UUID;",
            "Z)",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;",
            ">;"
        }
    .end annotation

    .line 612
    new-instance v0, Ljava/util/ArrayList;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDataCount:I

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 613
    .local v0, "matchingSchemeDatas":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDataCount:I

    if-ge v1, v2, :cond_4

    .line 614
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    move-result-object v2

    .line 615
    .local v2, "schemeData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;
    nop

    .line 616
    invoke-virtual {v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;->matches(Ljava/util/UUID;)Z

    move-result v3

    if-nez v3, :cond_1

    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->CLEARKEY_UUID:Ljava/util/UUID;

    .line 617
    invoke-virtual {v3, p1}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->COMMON_PSSH_UUID:Ljava/util/UUID;

    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;->matches(Ljava/util/UUID;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    goto :goto_2

    :cond_1
    :goto_1
    const/4 v3, 0x1

    .line 618
    .local v3, "uuidMatches":Z
    :goto_2
    if-eqz v3, :cond_3

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;->data:[B

    if-nez v4, :cond_2

    if-eqz p2, :cond_3

    .line 619
    :cond_2
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 613
    .end local v2    # "schemeData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;
    .end local v3    # "uuidMatches":Z
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 622
    .end local v1    # "i":I
    :cond_4
    return-object v0
.end method

.method static synthetic lambda$acquireSession$0(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MissingSchemeDataException;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;)V
    .locals 0
    .param p0, "error"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MissingSchemeDataException;
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;

    .line 509
    invoke-interface {p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;->onDrmSessionManagerError(Ljava/lang/Exception;)V

    return-void
.end method

.method private maybeCreateMediaDrmHandler(Landroid/os/Looper;)V
    .locals 1
    .param p1, "playbackLooper"    # Landroid/os/Looper;

    .line 556
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->mediaDrmHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MediaDrmHandler;

    if-nez v0, :cond_0

    .line 557
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MediaDrmHandler;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MediaDrmHandler;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->mediaDrmHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MediaDrmHandler;

    .line 559
    :cond_0
    return-void
.end method

.method private onSessionReleased(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<",
            "TT;>;)V"
        }
    .end annotation

    .line 584
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<TT;>;"
    .local p1, "drmSession":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->sessions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 585
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->placeholderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    const/4 v1, 0x0

    if-ne v0, p1, :cond_0

    .line 586
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->placeholderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    .line 588
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->noMultiSessionDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    if-ne v0, p1, :cond_1

    .line 589
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->noMultiSessionDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    .line 591
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->provisioningSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_2

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->provisioningSessions:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_2

    .line 594
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->provisioningSessions:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->provision()V

    .line 596
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->provisioningSessions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 597
    return-void
.end method


# virtual methods
.method public acquirePlaceholderSession(Landroid/os/Looper;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;
    .locals 5
    .param p1, "playbackLooper"    # Landroid/os/Looper;
    .param p2, "trackType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Looper;",
            "I)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<",
            "TT;>;"
        }
    .end annotation

    .line 476
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<TT;>;"
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->assertExpectedPlaybackLooper(Landroid/os/Looper;)V

    .line 477
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->exoMediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    .line 478
    .local v0, "exoMediaDrm":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm<TT;>;"
    const-class v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;

    .line 479
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;->getExoMediaCryptoType()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    sget-boolean v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;->WORKAROUND_DEVICE_NEEDS_KEYS_TO_CONFIGURE_CODEC:Z

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 482
    .local v1, "avoidPlaceholderDrmSessions":Z
    :goto_0
    if-nez v1, :cond_3

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->useDrmSessionsForClearContentTrackTypes:[I

    .line 483
    invoke-static {v3, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->linearSearch([II)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_3

    .line 484
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;->getExoMediaCryptoType()Ljava/lang/Class;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_1

    .line 487
    :cond_1
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->maybeCreateMediaDrmHandler(Landroid/os/Looper;)V

    .line 488
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->placeholderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    if-nez v3, :cond_2

    .line 489
    nop

    .line 491
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v3

    .line 490
    invoke-direct {p0, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->createNewDefaultSession(Ljava/util/List;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    move-result-object v2

    .line 492
    .local v2, "placeholderDrmSession":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->sessions:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 493
    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->placeholderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    .line 495
    .end local v2    # "placeholderDrmSession":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    :cond_2
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->placeholderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->acquire()V

    .line 496
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->placeholderDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    return-object v2

    .line 485
    :cond_3
    :goto_1
    const/4 v2, 0x0

    return-object v2
.end method

.method public acquireSession(Landroid/os/Looper;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;
    .locals 6
    .param p1, "playbackLooper"    # Landroid/os/Looper;
    .param p2, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Looper;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<",
            "TT;>;"
        }
    .end annotation

    .line 501
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<TT;>;"
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->assertExpectedPlaybackLooper(Landroid/os/Looper;)V

    .line 502
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->maybeCreateMediaDrmHandler(Landroid/os/Looper;)V

    .line 504
    const/4 v0, 0x0

    .line 505
    .local v0, "schemeDatas":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;>;"
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->offlineLicenseKeySetId:[B

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 506
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->uuid:Ljava/util/UUID;

    invoke-static {p2, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->getSchemeDatas(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Ljava/util/UUID;Z)Ljava/util/List;

    move-result-object v0

    .line 507
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 508
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MissingSchemeDataException;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->uuid:Ljava/util/UUID;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MissingSchemeDataException;-><init>(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$1;)V

    .line 509
    .local v1, "error":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MissingSchemeDataException;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$$ExternalSyntheticLambda1;

    invoke-direct {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MissingSchemeDataException;)V

    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;->dispatch(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher$Event;)V

    .line 510
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ErrorStateDrmSession;

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;

    invoke-direct {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;-><init>(Ljava/lang/Throwable;)V

    invoke-direct {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ErrorStateDrmSession;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession$DrmSessionException;)V

    return-object v2

    .line 515
    .end local v1    # "error":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MissingSchemeDataException;
    :cond_0
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->multiSession:Z

    if-nez v1, :cond_1

    .line 516
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->noMultiSessionDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    .local v1, "session":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    goto :goto_1

    .line 519
    .end local v1    # "session":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    :cond_1
    const/4 v1, 0x0

    .line 520
    .restart local v1    # "session":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->sessions:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    .line 521
    .local v4, "existingSession":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    iget-object v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->schemeDatas:Ljava/util/List;

    invoke-static {v5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 522
    move-object v1, v4

    .line 523
    goto :goto_1

    .line 525
    .end local v4    # "existingSession":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>;"
    :cond_2
    goto :goto_0

    .line 528
    :cond_3
    :goto_1
    if-nez v1, :cond_5

    .line 530
    invoke-direct {p0, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->createNewDefaultSession(Ljava/util/List;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    move-result-object v1

    .line 531
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->multiSession:Z

    if-nez v2, :cond_4

    .line 532
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->noMultiSessionDrmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    .line 534
    :cond_4
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->sessions:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 536
    :cond_5
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->acquire()V

    .line 537
    return-object v1
.end method

.method public final addListener(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;)V
    .locals 1
    .param p1, "handler"    # Landroid/os/Handler;
    .param p2, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;

    .line 377
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;->addListener(Landroid/os/Handler;Ljava/lang/Object;)V

    .line 378
    return-void
.end method

.method public canAcquireSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Z
    .locals 6
    .param p1, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    .line 443
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->offlineLicenseKeySetId:[B

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 445
    return v1

    .line 447
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->uuid:Ljava/util/UUID;

    invoke-static {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->getSchemeDatas(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;Ljava/util/UUID;Z)Ljava/util/List;

    move-result-object v0

    .line 448
    .local v0, "schemeDatas":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 449
    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeDataCount:I

    if-ne v2, v1, :cond_1

    invoke-virtual {p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    move-result-object v2

    sget-object v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->COMMON_PSSH_UUID:Ljava/util/UUID;

    invoke-virtual {v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData$SchemeData;->matches(Ljava/util/UUID;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 451
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DrmInitData only contains common PSSH SchemeData. Assuming support for: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->uuid:Ljava/util/UUID;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "DefaultDrmSessionMgr"

    invoke-static {v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 455
    :cond_1
    return v3

    .line 458
    :cond_2
    :goto_0
    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;->schemeType:Ljava/lang/String;

    .line 459
    .local v2, "schemeType":Ljava/lang/String;
    if-eqz v2, :cond_7

    const-string v4, "cenc"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_3

    .line 462
    :cond_3
    const-string v4, "cbc1"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 463
    const-string v4, "cbcs"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 464
    const-string v4, "cens"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_1

    .line 470
    :cond_4
    return v1

    .line 467
    :cond_5
    :goto_1
    sget v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v5, 0x19

    if-lt v4, v5, :cond_6

    goto :goto_2

    :cond_6
    move v1, v3

    :goto_2
    return v1

    .line 461
    :cond_7
    :goto_3
    return v1
.end method

.method public getExoMediaCryptoType(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Ljava/lang/Class;
    .locals 1
    .param p1, "drmInitData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;",
            ")",
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation

    .line 543
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<TT;>;"
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->canAcquireSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 544
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->exoMediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;->getExoMediaCryptoType()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    .line 545
    :cond_0
    const/4 v0, 0x0

    .line 543
    :goto_0
    return-object v0
.end method

.method public final prepare()V
    .locals 3

    .line 426
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<TT;>;"
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->prepareCallsCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->prepareCallsCount:I

    if-nez v0, :cond_1

    .line 427
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->exoMediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 428
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->exoMediaDrmProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->uuid:Ljava/util/UUID;

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;->acquireExoMediaDrm(Ljava/util/UUID;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->exoMediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    .line 429
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->exoMediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MediaDrmEventListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MediaDrmEventListener;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$1;)V

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;->setOnEventListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$OnEventListener;)V

    .line 431
    :cond_1
    return-void
.end method

.method public final release()V
    .locals 1

    .line 435
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<TT;>;"
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->prepareCallsCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->prepareCallsCount:I

    if-nez v0, :cond_0

    .line 436
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->exoMediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;->release()V

    .line 437
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->exoMediaDrm:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm;

    .line 439
    :cond_0
    return-void
.end method

.method public final removeListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;)V
    .locals 1
    .param p1, "eventListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;

    .line 386
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 387
    return-void
.end method

.method public setMode(I[B)V
    .locals 1
    .param p1, "mode"    # I
    .param p2, "offlineLicenseKeySetId"    # [B

    .line 414
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->sessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 415
    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    .line 416
    :cond_0
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 418
    :cond_1
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->mode:I

    .line 419
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->offlineLicenseKeySetId:[B

    .line 420
    return-void
.end method
