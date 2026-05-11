.class public final synthetic Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher$Event;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;"
    method = "lambda$maybeNotifyBandwidthSample$0"
    proto = "(IJJLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter$EventListener;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:J

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(IJJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$$ExternalSyntheticLambda0;->f$0:I

    iput-wide p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$$ExternalSyntheticLambda0;->f$1:J

    iput-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$$ExternalSyntheticLambda0;->f$2:J

    return-void
.end method


# virtual methods
.method public final sendTo(Ljava/lang/Object;)V
    .locals 6

    .line 0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$$ExternalSyntheticLambda0;->f$0:I

    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$$ExternalSyntheticLambda0;->f$1:J

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$$ExternalSyntheticLambda0;->f$2:J

    move-object v5, p1

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter$EventListener;

    invoke-static/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->lambda$maybeNotifyBandwidthSample$0(IJJLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter$EventListener;)V

    return-void
.end method
