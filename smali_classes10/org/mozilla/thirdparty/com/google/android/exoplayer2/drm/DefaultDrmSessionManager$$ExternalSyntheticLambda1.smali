.class public final synthetic Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher$Event;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;"
    method = "lambda$acquireSession$0"
    proto = "(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MissingSchemeDataException;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MissingSchemeDataException;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MissingSchemeDataException;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MissingSchemeDataException;

    return-void
.end method


# virtual methods
.method public final sendTo(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MissingSchemeDataException;

    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager;->lambda$acquireSession$0(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionManager$MissingSchemeDataException;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;)V

    return-void
.end method
