.class public final synthetic Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;"
    method = "lambda$setRepeatMode$1"
    proto = "(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda0;->f$0:I

    return-void
.end method


# virtual methods
.method public final invokeListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 1

    .line 0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl$$ExternalSyntheticLambda0;->f$0:I

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImpl;->lambda$setRepeatMode$1(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V

    return-void
.end method
