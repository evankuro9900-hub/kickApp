.class public final synthetic Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheKeyFactory;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;"
    method = "lambda$static$0"
    proto = "(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)Ljava/lang/String;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final buildCacheKey(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)Ljava/lang/String;
    .locals 0

    .line 0
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil;->lambda$static$0(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
