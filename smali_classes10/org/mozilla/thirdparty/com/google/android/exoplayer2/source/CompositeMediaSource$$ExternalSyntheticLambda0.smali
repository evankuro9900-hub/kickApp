.class public final synthetic Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaSourceCaller;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;"
    method = "lambda$prepareChildSource$0"
    proto = "(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;

.field public final synthetic f$1:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;

    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onSourceInfoRefreshed(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    invoke-virtual {v0, v1, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->lambda$prepareChildSource$0$org-mozilla-thirdparty-com-google-android-exoplayer2-source-CompositeMediaSource(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    return-void
.end method
