.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;
.super Ljava/lang/Object;
.source "DefaultDrmSessionManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private exoMediaDrmProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ">;"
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

.field private loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

.field private multiSession:Z

.field private playClearSamplesWithoutKeys:Z

.field private useDrmSessionsForClearContentTrackTypes:[I

.field private uuid:Ljava/util/UUID;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->keyRequestParameters:Ljava/util/HashMap;

    .line 82
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->WIDEVINE_UUID:Ljava/util/UUID;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->uuid:Ljava/util/UUID;

    .line 83
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaDrm;->DEFAULT_PROVIDER:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->exoMediaDrmProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;

    .line 84
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultLoadErrorHandlingPolicy;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultLoadErrorHandlingPolicy;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 85
    const/4 v0, 0x0

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->useDrmSessionsForClearContentTrackTypes:[I

    .line 86
    return-void
.end method


# virtual methods
.method public build(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;
    .locals 10
    .param p1, "mediaDrmCallback"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaCrypto;",
            ">;"
        }
    .end annotation

    .line 184
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->uuid:Ljava/util/UUID;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->exoMediaDrmProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->keyRequestParameters:Ljava/util/HashMap;

    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->multiSession:Z

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->useDrmSessionsForClearContentTrackTypes:[I

    iget-boolean v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->playClearSamplesWithoutKeys:Z

    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    const/4 v9, 0x0

    move-object v3, p1

    .end local p1    # "mediaDrmCallback":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;
    .local v3, "mediaDrmCallback":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;
    invoke-direct/range {v0 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;-><init>(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;Ljava/util/HashMap;Z[IZLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$1;)V

    return-object v0
.end method

.method public setKeyRequestParameters(Ljava/util/Map;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;"
        }
    .end annotation

    .line 98
    .local p1, "keyRequestParameters":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->keyRequestParameters:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 99
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->keyRequestParameters:Ljava/util/HashMap;

    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 100
    return-object p0
.end method

.method public setLoadErrorHandlingPolicy(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;
    .locals 1
    .param p1, "loadErrorHandlingPolicy"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 178
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    .line 179
    return-object p0
.end method

.method public setMultiSession(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;
    .locals 0
    .param p1, "multiSession"    # Z

    .line 129
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->multiSession:Z

    .line 130
    return-object p0
.end method

.method public setPlayClearSamplesWithoutKeys(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;
    .locals 0
    .param p1, "playClearSamplesWithoutKeys"    # Z

    .line 167
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->playClearSamplesWithoutKeys:Z

    .line 168
    return-object p0
.end method

.method public varargs setUseDrmSessionsForClearContent([I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;
    .locals 6
    .param p1, "useDrmSessionsForClearContentTrackTypes"    # [I

    .line 149
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    aget v3, p1, v2

    .line 150
    .local v3, "trackType":I
    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eq v3, v4, :cond_1

    if-ne v3, v5, :cond_0

    goto :goto_1

    :cond_0
    move v5, v1

    :cond_1
    :goto_1
    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 149
    .end local v3    # "trackType":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 153
    :cond_2
    nop

    .line 154
    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->useDrmSessionsForClearContentTrackTypes:[I

    .line 155
    return-object p0
.end method

.method public setUuidAndExoMediaDrmProvider(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;
    .locals 1
    .param p1, "uuid"    # Ljava/util/UUID;
    .param p2, "exoMediaDrmProvider"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;

    .line 113
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/UUID;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->uuid:Ljava/util/UUID;

    .line 114
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$Builder;->exoMediaDrmProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;

    .line 115
    return-object p0
.end method
