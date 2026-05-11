.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;
.super Ljava/lang/Object;
.source "DefaultAudioSink.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$DefaultAudioProcessorChain;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$AudioProcessorChain;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PositionTrackerListener;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$InvalidAudioTrackTimestampException;
    }
.end annotation


# static fields
.field private static final AC3_BUFFER_MULTIPLICATION_FACTOR:I = 0x2

.field private static final BUFFER_MULTIPLICATION_FACTOR:I = 0x4

.field private static final ERROR_BAD_VALUE:I = -0x2

.field private static final MAX_BUFFER_DURATION_US:J = 0xb71b0L

.field private static final MIN_BUFFER_DURATION_US:J = 0x3d090L

.field private static final MODE_STATIC:I = 0x0

.field private static final MODE_STREAM:I = 0x1

.field private static final PASSTHROUGH_BUFFER_DURATION_US:J = 0x3d090L

.field private static final START_IN_SYNC:I = 0x1

.field private static final START_NEED_SYNC:I = 0x2

.field private static final START_NOT_SET:I = 0x0

.field private static final STATE_INITIALIZED:I = 0x1

.field private static final TAG:Ljava/lang/String; = "AudioTrack"

.field private static final WRITE_NON_BLOCKING:I = 0x1

.field public static enablePreV21AudioSessionWorkaround:Z

.field public static failOnSpuriousAudioTimestamp:Z


# instance fields
.field private activeAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

.field private afterDrainPlaybackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

.field private audioAttributes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

.field private final audioCapabilities:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;

.field private final audioProcessorChain:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$AudioProcessorChain;

.field private audioSessionId:I

.field private audioTrack:Landroid/media/AudioTrack;

.field private final audioTrackPositionTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;

.field private auxEffectInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;

.field private avSyncHeader:Ljava/nio/ByteBuffer;

.field private bytesUntilNextAvSync:I

.field private final channelMappingAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ChannelMappingAudioProcessor;

.field private configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

.field private drainingAudioProcessorIndex:I

.field private final enableFloatOutput:Z

.field private framesPerEncodedSample:I

.field private handledEndOfStream:Z

.field private inputBuffer:Ljava/nio/ByteBuffer;

.field private keepSessionIdAudioTrack:Landroid/media/AudioTrack;

.field private lastFeedElapsedRealtimeMs:J

.field private listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;

.field private outputBuffer:Ljava/nio/ByteBuffer;

.field private outputBuffers:[Ljava/nio/ByteBuffer;

.field private pendingConfiguration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

.field private playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

.field private final playbackParametersCheckpoints:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;",
            ">;"
        }
    .end annotation
.end field

.field private playbackParametersOffsetUs:J

.field private playbackParametersPositionUs:J

.field private playing:Z

.field private preV21OutputBuffer:[B

.field private preV21OutputBufferOffset:I

.field private final releasingConditionVariable:Landroid/os/ConditionVariable;

.field private startMediaTimeState:I

.field private startMediaTimeUs:J

.field private stoppedAudioTrack:Z

.field private submittedEncodedFrames:J

.field private submittedPcmBytes:J

.field private final toFloatPcmAvailableAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

.field private final toIntPcmAvailableAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

.field private final trimmingAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/TrimmingAudioProcessor;

.field private tunneling:Z

.field private volume:F

.field private writtenEncodedFrames:J

.field private writtenPcmBytes:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 228
    const/4 v0, 0x0

    sput-boolean v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->enablePreV21AudioSessionWorkaround:Z

    .line 237
    sput-boolean v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->failOnSpuriousAudioTimestamp:Z

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$AudioProcessorChain;Z)V
    .locals 6
    .param p1, "audioCapabilities"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;
    .param p2, "audioProcessorChain"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$AudioProcessorChain;
    .param p3, "enableFloatOutput"    # Z

    .line 340
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 341
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioCapabilities:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;

    .line 342
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$AudioProcessorChain;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioProcessorChain:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$AudioProcessorChain;

    .line 343
    iput-boolean p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->enableFloatOutput:Z

    .line 344
    new-instance v0, Landroid/os/ConditionVariable;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/os/ConditionVariable;-><init>(Z)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->releasingConditionVariable:Landroid/os/ConditionVariable;

    .line 345
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;

    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PositionTrackerListener;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PositionTrackerListener;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$1;)V

    invoke-direct {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker$Listener;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrackPositionTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;

    .line 346
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ChannelMappingAudioProcessor;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ChannelMappingAudioProcessor;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->channelMappingAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ChannelMappingAudioProcessor;

    .line 347
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/TrimmingAudioProcessor;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/TrimmingAudioProcessor;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->trimmingAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/TrimmingAudioProcessor;

    .line 348
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 349
    .local v0, "toIntPcmAudioProcessors":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;>;"
    const/4 v2, 0x3

    new-array v2, v2, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/BaseAudioProcessor;

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ResamplingAudioProcessor;

    invoke-direct {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ResamplingAudioProcessor;-><init>()V

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->channelMappingAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ChannelMappingAudioProcessor;

    aput-object v3, v2, v1

    const/4 v3, 0x2

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->trimmingAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/TrimmingAudioProcessor;

    aput-object v5, v2, v3

    invoke-static {v0, v2}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 354
    invoke-interface {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$AudioProcessorChain;->getAudioProcessors()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    move-result-object v2

    invoke-static {v0, v2}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 355
    new-array v2, v4, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->toIntPcmAvailableAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    .line 356
    new-array v1, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/FloatResamplingAudioProcessor;

    invoke-direct {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/FloatResamplingAudioProcessor;-><init>()V

    aput-object v2, v1, v4

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->toFloatPcmAvailableAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    .line 357
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->volume:F

    .line 358
    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->startMediaTimeState:I

    .line 359
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioAttributes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    .line 360
    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioSessionId:I

    .line 361
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;

    const/4 v2, 0x0

    invoke-direct {v1, v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;-><init>(IF)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->auxEffectInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;

    .line 362
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 363
    const/4 v1, -0x1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->drainingAudioProcessorIndex:I

    .line 364
    new-array v1, v4, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->activeAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    .line 365
    new-array v1, v4, [Ljava/nio/ByteBuffer;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->outputBuffers:[Ljava/nio/ByteBuffer;

    .line 366
    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersCheckpoints:Ljava/util/ArrayDeque;

    .line 367
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;)V
    .locals 1
    .param p1, "audioCapabilities"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;
    .param p2, "audioProcessors"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    .line 302
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;Z)V

    .line 303
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;Z)V
    .locals 1
    .param p1, "audioCapabilities"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;
    .param p2, "audioProcessors"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    .param p3, "enableFloatOutput"    # Z

    .line 321
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$DefaultAudioProcessorChain;

    invoke-direct {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$DefaultAudioProcessorChain;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;)V

    invoke-direct {p0, p1, v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$AudioProcessorChain;Z)V

    .line 322
    return-void
.end method

.method static synthetic access$1000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;)J
    .locals 2
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;

    .line 53
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->lastFeedElapsedRealtimeMs:J

    return-wide v0
.end method

.method static synthetic access$1100(I)I
    .locals 1
    .param p0, "x0"    # I

    .line 53
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->getMaximumEncodedRateBytesPerSecond(I)I

    move-result v0

    return v0
.end method

.method static synthetic access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;)Landroid/os/ConditionVariable;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;

    .line 53
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->releasingConditionVariable:Landroid/os/ConditionVariable;

    return-object v0
.end method

.method static synthetic access$600(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;)J
    .locals 2
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;

    .line 53
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->getSubmittedFrames()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;)J
    .locals 2
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;

    .line 53
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->getWrittenFrames()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$900(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;

    .line 53
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;

    return-object v0
.end method

.method private applyPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;J)V
    .locals 8
    .param p1, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    .param p2, "presentationTimeUs"    # J

    .line 1033
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget-boolean v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->canApplyPlaybackParameters:Z

    if-eqz v0, :cond_0

    .line 1034
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioProcessorChain:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$AudioProcessorChain;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$AudioProcessorChain;->applyPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v0

    goto :goto_0

    .line 1035
    :cond_0
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    :goto_0
    move-object v2, v0

    .line 1037
    .local v2, "newPlaybackParameters":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersCheckpoints:Ljava/util/ArrayDeque;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;

    .line 1040
    const-wide/16 v3, 0x0

    invoke-static {v3, v4, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    .line 1041
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->getWrittenFrames()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->framesToDurationUs(J)J

    move-result-wide v5

    const/4 v7, 0x0

    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;JJLorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$1;)V

    .line 1037
    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 1042
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->setupAudioProcessors()V

    .line 1043
    return-void
.end method

.method private applySkipping(J)J
    .locals 3
    .param p1, "positionUs"    # J

    .line 1074
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioProcessorChain:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$AudioProcessorChain;

    .line 1075
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$AudioProcessorChain;->getSkippedOutputFrameCount()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->framesToDurationUs(J)J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 1074
    return-wide v0
.end method

.method private applySpeedup(J)J
    .locals 6
    .param p1, "positionUs"    # J

    .line 1046
    const/4 v0, 0x0

    .line 1047
    .local v0, "checkpoint":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersCheckpoints:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersCheckpoints:Ljava/util/ArrayDeque;

    .line 1048
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;->access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;)J

    move-result-wide v1

    cmp-long v1, p1, v1

    if-ltz v1, :cond_0

    .line 1049
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersCheckpoints:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->remove()Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;

    goto :goto_0

    .line 1051
    :cond_0
    if-eqz v0, :cond_1

    .line 1053
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 1054
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;->access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;)J

    move-result-wide v1

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersPositionUs:J

    .line 1055
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;->access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;)J

    move-result-wide v1

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->startMediaTimeUs:J

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersOffsetUs:J

    .line 1058
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->speed:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-nez v1, :cond_2

    .line 1059
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersOffsetUs:J

    add-long/2addr v1, p1

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersPositionUs:J

    sub-long/2addr v1, v3

    return-wide v1

    .line 1062
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersCheckpoints:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    .line 1068
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersOffsetUs:J

    .line 1062
    if-eqz v1, :cond_3

    .line 1063
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioProcessorChain:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$AudioProcessorChain;

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersPositionUs:J

    sub-long v4, p1, v4

    .line 1064
    invoke-interface {v1, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$AudioProcessorChain;->getMediaDuration(J)J

    move-result-wide v4

    add-long/2addr v2, v4

    .line 1063
    return-wide v2

    .line 1068
    :cond_3
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersPositionUs:J

    sub-long v4, p1, v4

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->speed:F

    .line 1069
    invoke-static {v4, v5, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getMediaDurationForPlayoutDuration(JF)J

    move-result-wide v4

    add-long/2addr v2, v4

    .line 1068
    return-wide v2
.end method

.method private drainAudioProcessorsToEndOfStream()Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException;
        }
    .end annotation

    .line 789
    const/4 v0, 0x0

    .line 790
    .local v0, "audioProcessorNeedsEndOfStream":Z
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->drainingAudioProcessorIndex:I

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-ne v1, v3, :cond_1

    .line 791
    nop

    .line 792
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget-boolean v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->processingEnabled:Z

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->activeAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    array-length v1, v1

    :goto_0
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->drainingAudioProcessorIndex:I

    .line 793
    const/4 v0, 0x1

    .line 795
    :cond_1
    :goto_1
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->drainingAudioProcessorIndex:I

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->activeAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    array-length v4, v4

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v7, 0x1

    if-ge v1, v4, :cond_4

    .line 796
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->activeAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->drainingAudioProcessorIndex:I

    aget-object v1, v1, v4

    .line 797
    .local v1, "audioProcessor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    if-eqz v0, :cond_2

    .line 798
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;->queueEndOfStream()V

    .line 800
    :cond_2
    invoke-direct {p0, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->processBuffers(J)V

    .line 801
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;->isEnded()Z

    move-result v4

    if-nez v4, :cond_3

    .line 802
    return v2

    .line 804
    :cond_3
    const/4 v0, 0x1

    .line 805
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->drainingAudioProcessorIndex:I

    add-int/2addr v4, v7

    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->drainingAudioProcessorIndex:I

    .line 806
    .end local v1    # "audioProcessor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    goto :goto_1

    .line 809
    :cond_4
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->outputBuffer:Ljava/nio/ByteBuffer;

    if-eqz v1, :cond_5

    .line 810
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->outputBuffer:Ljava/nio/ByteBuffer;

    invoke-direct {p0, v1, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->writeBuffer(Ljava/nio/ByteBuffer;J)V

    .line 811
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->outputBuffer:Ljava/nio/ByteBuffer;

    if-eqz v1, :cond_5

    .line 812
    return v2

    .line 815
    :cond_5
    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->drainingAudioProcessorIndex:I

    .line 816
    return v7
.end method

.method private flushAudioProcessors()V
    .locals 4

    .line 499
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->activeAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 500
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->activeAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    aget-object v1, v1, v0

    .line 501
    .local v1, "audioProcessor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;->flush()V

    .line 502
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->outputBuffers:[Ljava/nio/ByteBuffer;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;->getOutput()Ljava/nio/ByteBuffer;

    move-result-object v3

    aput-object v3, v2, v0

    .line 499
    .end local v1    # "audioProcessor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 504
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method private static getChannelConfig(IZ)I
    .locals 2
    .param p0, "channelCount"    # I
    .param p1, "isInputPcm"    # Z

    .line 1104
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x1c

    if-gt v0, v1, :cond_2

    if-nez p1, :cond_2

    .line 1109
    const/4 v0, 0x7

    if-ne p0, v0, :cond_0

    .line 1110
    const/16 p0, 0x8

    goto :goto_0

    .line 1111
    :cond_0
    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/4 v0, 0x5

    if-ne p0, v0, :cond_2

    .line 1112
    :cond_1
    const/4 p0, 0x6

    .line 1118
    :cond_2
    :goto_0
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x1a

    if-gt v0, v1, :cond_3

    const-string v0, "fugu"

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->DEVICE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-nez p1, :cond_3

    const/4 v0, 0x1

    if-ne p0, v0, :cond_3

    .line 1119
    const/4 p0, 0x2

    .line 1122
    :cond_3
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getAudioTrackChannelConfig(I)I

    move-result v0

    return v0
.end method

.method private static getFramesPerEncodedSample(ILjava/nio/ByteBuffer;)I
    .locals 3
    .param p0, "encoding"    # I
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;

    .line 1154
    packed-switch p0, :pswitch_data_0

    .line 1173
    :pswitch_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected audio encoding: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1165
    :pswitch_1
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac4Util;->parseAc4SyncframeAudioSampleCount(Ljava/nio/ByteBuffer;)I

    move-result v0

    return v0

    .line 1167
    :pswitch_2
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->findTrueHdSyncframeOffset(Ljava/nio/ByteBuffer;)I

    move-result v0

    .line 1168
    .local v0, "syncframeOffset":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 1169
    const/4 v1, 0x0

    goto :goto_0

    .line 1170
    :cond_0
    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->parseTrueHdSyncframeAudioSampleCount(Ljava/nio/ByteBuffer;I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x10

    .line 1168
    :goto_0
    return v1

    .line 1156
    .end local v0    # "syncframeOffset":I
    :pswitch_3
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->getFrameSampleCount(I)I

    move-result v0

    return v0

    .line 1159
    :pswitch_4
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DtsUtil;->parseDtsAudioSampleCount(Ljava/nio/ByteBuffer;)I

    move-result v0

    return v0

    .line 1163
    :pswitch_5
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Ac3Util;->parseAc3SyncframeAudioSampleCount(Ljava/nio/ByteBuffer;)I

    move-result v0

    return v0

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_5
    .end packed-switch
.end method

.method private static getMaximumEncodedRateBytesPerSecond(I)I
    .locals 1
    .param p0, "encoding"    # I

    .line 1126
    sparse-switch p0, :sswitch_data_0

    .line 1149
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 1133
    :sswitch_0
    const v0, 0x52080

    return v0

    .line 1140
    :sswitch_1
    const v0, 0x2ebae4

    return v0

    .line 1138
    :sswitch_2
    const v0, 0x225510

    return v0

    .line 1136
    :sswitch_3
    const v0, 0x2ee00

    return v0

    .line 1131
    :sswitch_4
    const v0, 0xbb800

    return v0

    .line 1128
    :sswitch_5
    const v0, 0x13880

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x5 -> :sswitch_5
        0x6 -> :sswitch_4
        0x7 -> :sswitch_3
        0x8 -> :sswitch_2
        0xe -> :sswitch_1
        0x11 -> :sswitch_0
        0x12 -> :sswitch_4
    .end sparse-switch
.end method

.method private getSubmittedFrames()J
    .locals 4

    .line 1083
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget-boolean v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->isInputPcm:Z

    if-eqz v0, :cond_0

    .line 1084
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->submittedPcmBytes:J

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->inputPcmFrameSize:I

    int-to-long v2, v2

    div-long/2addr v0, v2

    goto :goto_0

    .line 1085
    :cond_0
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->submittedEncodedFrames:J

    .line 1083
    :goto_0
    return-wide v0
.end method

.method private getWrittenFrames()J
    .locals 4

    .line 1089
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget-boolean v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->isInputPcm:Z

    if-eqz v0, :cond_0

    .line 1090
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->writtenPcmBytes:J

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputPcmFrameSize:I

    int-to-long v2, v2

    div-long/2addr v0, v2

    goto :goto_0

    .line 1091
    :cond_0
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->writtenEncodedFrames:J

    .line 1089
    :goto_0
    return-wide v0
.end method

.method private initialize(J)V
    .locals 6
    .param p1, "presentationTimeUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$InitializationException;
        }
    .end annotation

    .line 512
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->releasingConditionVariable:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->block()V

    .line 514
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    .line 515
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->tunneling:Z

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioAttributes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioSessionId:I

    .line 516
    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->buildAudioTrack(ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;I)Landroid/media/AudioTrack;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    .line 517
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->getAudioSessionId()I

    move-result v0

    .line 518
    .local v0, "audioSessionId":I
    sget-boolean v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->enablePreV21AudioSessionWorkaround:Z

    if-eqz v1, :cond_1

    .line 519
    sget v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v2, 0x15

    if-ge v1, v2, :cond_1

    .line 522
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->keepSessionIdAudioTrack:Landroid/media/AudioTrack;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->keepSessionIdAudioTrack:Landroid/media/AudioTrack;

    .line 523
    invoke-virtual {v1}, Landroid/media/AudioTrack;->getAudioSessionId()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 524
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->releaseKeepSessionIdAudioTrack()V

    .line 526
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->keepSessionIdAudioTrack:Landroid/media/AudioTrack;

    if-nez v1, :cond_1

    .line 527
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->initializeKeepSessionIdAudioTrack(I)Landroid/media/AudioTrack;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->keepSessionIdAudioTrack:Landroid/media/AudioTrack;

    .line 531
    :cond_1
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioSessionId:I

    if-eq v1, v0, :cond_2

    .line 532
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioSessionId:I

    .line 533
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;

    if-eqz v1, :cond_2

    .line 534
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;

    invoke-interface {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;->onAudioSessionId(I)V

    .line 538
    :cond_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    invoke-direct {p0, v1, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->applyPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;J)V

    .line 540
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrackPositionTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputEncoding:I

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputPcmFrameSize:I

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->bufferSize:I

    invoke-virtual {v1, v2, v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;->setAudioTrack(Landroid/media/AudioTrack;III)V

    .line 545
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->setVolumeInternal()V

    .line 547
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->auxEffectInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;->effectId:I

    if-eqz v1, :cond_3

    .line 548
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->auxEffectInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;->effectId:I

    invoke-virtual {v1, v2}, Landroid/media/AudioTrack;->attachAuxEffect(I)I

    .line 549
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->auxEffectInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;->sendLevel:F

    invoke-virtual {v1, v2}, Landroid/media/AudioTrack;->setAuxEffectSendLevel(F)I

    .line 551
    :cond_3
    return-void
.end method

.method private static initializeKeepSessionIdAudioTrack(I)Landroid/media/AudioTrack;
    .locals 8
    .param p0, "audioSessionId"    # I

    .line 1095
    const/16 v2, 0xfa0

    .line 1096
    .local v2, "sampleRate":I
    const/4 v3, 0x4

    .line 1097
    .local v3, "channelConfig":I
    const/4 v4, 0x2

    .line 1098
    .local v4, "encoding":I
    const/4 v5, 0x2

    .line 1099
    .local v5, "bufferSize":I
    new-instance v0, Landroid/media/AudioTrack;

    const/4 v1, 0x3

    const/4 v6, 0x0

    move v7, p0

    .end local p0    # "audioSessionId":I
    .local v7, "audioSessionId":I
    invoke-direct/range {v0 .. v7}, Landroid/media/AudioTrack;-><init>(IIIIIII)V

    return-object v0
.end method

.method private isInitialized()Z
    .locals 1

    .line 1079
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private playPendingData()V
    .locals 3

    .line 1230
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->stoppedAudioTrack:Z

    if-nez v0, :cond_0

    .line 1231
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->stoppedAudioTrack:Z

    .line 1232
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrackPositionTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->getWrittenFrames()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;->handleEndOfStream(J)V

    .line 1233
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V

    .line 1234
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->bytesUntilNextAvSync:I

    .line 1236
    :cond_0
    return-void
.end method

.method private processBuffers(J)V
    .locals 6
    .param p1, "avSyncPresentationTimeUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException;
        }
    .end annotation

    .line 693
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->activeAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    array-length v0, v0

    .line 694
    .local v0, "count":I
    move v1, v0

    .line 695
    .local v1, "index":I
    :goto_0
    if-ltz v1, :cond_5

    .line 696
    if-lez v1, :cond_0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->outputBuffers:[Ljava/nio/ByteBuffer;

    add-int/lit8 v3, v1, -0x1

    aget-object v2, v2, v3

    goto :goto_1

    .line 697
    :cond_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->inputBuffer:Ljava/nio/ByteBuffer;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->inputBuffer:Ljava/nio/ByteBuffer;

    goto :goto_1

    :cond_1
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;->EMPTY_BUFFER:Ljava/nio/ByteBuffer;

    :goto_1
    nop

    .line 698
    .local v2, "input":Ljava/nio/ByteBuffer;
    if-ne v1, v0, :cond_2

    .line 699
    invoke-direct {p0, v2, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->writeBuffer(Ljava/nio/ByteBuffer;J)V

    goto :goto_2

    .line 701
    :cond_2
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->activeAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    aget-object v3, v3, v1

    .line 702
    .local v3, "audioProcessor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    invoke-interface {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;->queueInput(Ljava/nio/ByteBuffer;)V

    .line 703
    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;->getOutput()Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 704
    .local v4, "output":Ljava/nio/ByteBuffer;
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->outputBuffers:[Ljava/nio/ByteBuffer;

    aput-object v4, v5, v1

    .line 705
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 707
    add-int/lit8 v1, v1, 0x1

    .line 708
    goto :goto_0

    .line 712
    .end local v3    # "audioProcessor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    .end local v4    # "output":Ljava/nio/ByteBuffer;
    :cond_3
    :goto_2
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 714
    return-void

    .line 718
    :cond_4
    nop

    .end local v2    # "input":Ljava/nio/ByteBuffer;
    add-int/lit8 v1, v1, -0x1

    .line 719
    goto :goto_0

    .line 720
    :cond_5
    return-void
.end method

.method private releaseKeepSessionIdAudioTrack()V
    .locals 2

    .line 1015
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->keepSessionIdAudioTrack:Landroid/media/AudioTrack;

    if-nez v0, :cond_0

    .line 1016
    return-void

    .line 1020
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->keepSessionIdAudioTrack:Landroid/media/AudioTrack;

    .line 1021
    .local v0, "toRelease":Landroid/media/AudioTrack;
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->keepSessionIdAudioTrack:Landroid/media/AudioTrack;

    .line 1022
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$2;

    invoke-direct {v1, p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$2;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;Landroid/media/AudioTrack;)V

    .line 1027
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$2;->start()V

    .line 1028
    return-void
.end method

.method private setVolumeInternal()V
    .locals 3

    .line 927
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 929
    :cond_0
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    .line 932
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    .line 929
    const/16 v2, 0x15

    if-lt v0, v2, :cond_1

    .line 930
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->volume:F

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->setVolumeInternalV21(Landroid/media/AudioTrack;F)V

    goto :goto_0

    .line 932
    :cond_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->volume:F

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->setVolumeInternalV3(Landroid/media/AudioTrack;F)V

    .line 934
    :goto_0
    return-void
.end method

.method private static setVolumeInternalV21(Landroid/media/AudioTrack;F)V
    .locals 0
    .param p0, "audioTrack"    # Landroid/media/AudioTrack;
    .param p1, "volume"    # F

    .line 1222
    invoke-virtual {p0, p1}, Landroid/media/AudioTrack;->setVolume(F)I

    .line 1223
    return-void
.end method

.method private static setVolumeInternalV3(Landroid/media/AudioTrack;F)V
    .locals 0
    .param p0, "audioTrack"    # Landroid/media/AudioTrack;
    .param p1, "volume"    # F

    .line 1226
    invoke-virtual {p0, p1, p1}, Landroid/media/AudioTrack;->setStereoVolume(FF)I

    .line 1227
    return-void
.end method

.method private setupAudioProcessors()V
    .locals 6

    .line 483
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->availableAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    .line 484
    .local v0, "audioProcessors":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 485
    .local v1, "newAudioProcessors":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;>;"
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    .line 486
    .local v4, "audioProcessor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;->isActive()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 487
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 489
    :cond_0
    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;->flush()V

    .line 485
    .end local v4    # "audioProcessor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 492
    :cond_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 493
    .local v2, "count":I
    new-array v3, v2, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->activeAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    .line 494
    new-array v3, v2, [Ljava/nio/ByteBuffer;

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->outputBuffers:[Ljava/nio/ByteBuffer;

    .line 495
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->flushAudioProcessors()V

    .line 496
    return-void
.end method

.method private writeBuffer(Ljava/nio/ByteBuffer;J)V
    .locals 12
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;
    .param p2, "avSyncPresentationTimeUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException;
        }
    .end annotation

    .line 724
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_0

    .line 725
    return-void

    .line 727
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->outputBuffer:Ljava/nio/ByteBuffer;

    const/4 v1, 0x1

    const/16 v2, 0x15

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    .line 728
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->outputBuffer:Ljava/nio/ByteBuffer;

    if-ne v0, p1, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    goto :goto_1

    .line 730
    :cond_2
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->outputBuffer:Ljava/nio/ByteBuffer;

    .line 731
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    if-ge v0, v2, :cond_5

    .line 732
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 733
    .local v0, "bytesRemaining":I
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->preV21OutputBuffer:[B

    if-eqz v4, :cond_3

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->preV21OutputBuffer:[B

    array-length v4, v4

    if-ge v4, v0, :cond_4

    .line 734
    :cond_3
    new-array v4, v0, [B

    iput-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->preV21OutputBuffer:[B

    .line 736
    :cond_4
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    .line 737
    .local v4, "originalPosition":I
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->preV21OutputBuffer:[B

    invoke-virtual {p1, v5, v3, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 738
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 739
    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->preV21OutputBufferOffset:I

    .line 742
    .end local v0    # "bytesRemaining":I
    .end local v4    # "originalPosition":I
    :cond_5
    :goto_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v9

    .line 743
    .local v9, "bytesRemaining":I
    const/4 v0, 0x0

    .line 744
    .local v0, "bytesWritten":I
    sget v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    if-ge v4, v2, :cond_7

    .line 746
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrackPositionTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->writtenPcmBytes:J

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;->getAvailableBufferSize(J)I

    move-result v1

    .line 747
    .local v1, "bytesToWrite":I
    if-lez v1, :cond_6

    .line 748
    invoke-static {v9, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 749
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->preV21OutputBuffer:[B

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->preV21OutputBufferOffset:I

    invoke-virtual {v2, v3, v4, v1}, Landroid/media/AudioTrack;->write([BII)I

    move-result v0

    .line 750
    if-lez v0, :cond_6

    .line 751
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->preV21OutputBufferOffset:I

    add-int/2addr v2, v0

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->preV21OutputBufferOffset:I

    .line 752
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 755
    .end local v1    # "bytesToWrite":I
    :cond_6
    move-object v8, p1

    move-wide v10, p2

    goto :goto_3

    :cond_7
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->tunneling:Z

    if-eqz v2, :cond_9

    .line 756
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, p2, v4

    if-eqz v2, :cond_8

    goto :goto_2

    :cond_8
    move v1, v3

    :goto_2
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 757
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    move-object v6, p0

    move-object v8, p1

    move-wide v10, p2

    .end local p1    # "buffer":Ljava/nio/ByteBuffer;
    .end local p2    # "avSyncPresentationTimeUs":J
    .local v8, "buffer":Ljava/nio/ByteBuffer;
    .local v10, "avSyncPresentationTimeUs":J
    invoke-direct/range {v6 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->writeNonBlockingWithAvSyncV21(Landroid/media/AudioTrack;Ljava/nio/ByteBuffer;IJ)I

    move-result v0

    goto :goto_3

    .line 760
    .end local v8    # "buffer":Ljava/nio/ByteBuffer;
    .end local v10    # "avSyncPresentationTimeUs":J
    .restart local p1    # "buffer":Ljava/nio/ByteBuffer;
    .restart local p2    # "avSyncPresentationTimeUs":J
    :cond_9
    move-object v8, p1

    move-wide v10, p2

    .end local p1    # "buffer":Ljava/nio/ByteBuffer;
    .end local p2    # "avSyncPresentationTimeUs":J
    .restart local v8    # "buffer":Ljava/nio/ByteBuffer;
    .restart local v10    # "avSyncPresentationTimeUs":J
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    invoke-static {p1, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->writeNonBlockingV21(Landroid/media/AudioTrack;Ljava/nio/ByteBuffer;I)I

    move-result v0

    .line 763
    :goto_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->lastFeedElapsedRealtimeMs:J

    .line 765
    if-ltz v0, :cond_d

    .line 769
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget-boolean p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->isInputPcm:Z

    if-eqz p1, :cond_a

    .line 770
    iget-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->writtenPcmBytes:J

    int-to-long v1, v0

    add-long/2addr p1, v1

    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->writtenPcmBytes:J

    .line 772
    :cond_a
    if-ne v0, v9, :cond_c

    .line 773
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget-boolean p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->isInputPcm:Z

    if-nez p1, :cond_b

    .line 774
    iget-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->writtenEncodedFrames:J

    iget p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->framesPerEncodedSample:I

    int-to-long v1, p3

    add-long/2addr p1, v1

    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->writtenEncodedFrames:J

    .line 776
    :cond_b
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->outputBuffer:Ljava/nio/ByteBuffer;

    .line 778
    :cond_c
    return-void

    .line 766
    :cond_d
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException;

    invoke-direct {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException;-><init>(I)V

    throw p1
.end method

.method private static writeNonBlockingV21(Landroid/media/AudioTrack;Ljava/nio/ByteBuffer;I)I
    .locals 1
    .param p0, "audioTrack"    # Landroid/media/AudioTrack;
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;
    .param p2, "size"    # I

    .line 1179
    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Landroid/media/AudioTrack;->write(Ljava/nio/ByteBuffer;II)I

    move-result v0

    return v0
.end method

.method private writeNonBlockingWithAvSyncV21(Landroid/media/AudioTrack;Ljava/nio/ByteBuffer;IJ)I
    .locals 10
    .param p1, "audioTrack"    # Landroid/media/AudioTrack;
    .param p2, "buffer"    # Ljava/nio/ByteBuffer;
    .param p3, "size"    # I
    .param p4, "presentationTimeUs"    # J

    .line 1185
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x1a

    const-wide/16 v2, 0x3e8

    if-lt v0, v1, :cond_0

    .line 1187
    const/4 v7, 0x1

    mul-long v8, p4, v2

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    .end local p1    # "audioTrack":Landroid/media/AudioTrack;
    .end local p2    # "buffer":Ljava/nio/ByteBuffer;
    .end local p3    # "size":I
    .local v4, "audioTrack":Landroid/media/AudioTrack;
    .local v5, "buffer":Ljava/nio/ByteBuffer;
    .local v6, "size":I
    invoke-virtual/range {v4 .. v9}, Landroid/media/AudioTrack;->write(Ljava/nio/ByteBuffer;IIJ)I

    move-result p1

    return p1

    .line 1189
    .end local v4    # "audioTrack":Landroid/media/AudioTrack;
    .end local v5    # "buffer":Ljava/nio/ByteBuffer;
    .end local v6    # "size":I
    .restart local p1    # "audioTrack":Landroid/media/AudioTrack;
    .restart local p2    # "buffer":Ljava/nio/ByteBuffer;
    .restart local p3    # "size":I
    :cond_0
    move-object v4, p1

    move-object v5, p2

    move v6, p3

    .end local p1    # "audioTrack":Landroid/media/AudioTrack;
    .end local p2    # "buffer":Ljava/nio/ByteBuffer;
    .end local p3    # "size":I
    .restart local v4    # "audioTrack":Landroid/media/AudioTrack;
    .restart local v5    # "buffer":Ljava/nio/ByteBuffer;
    .restart local v6    # "size":I
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->avSyncHeader:Ljava/nio/ByteBuffer;

    if-nez p1, :cond_1

    .line 1190
    const/16 p1, 0x10

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->avSyncHeader:Ljava/nio/ByteBuffer;

    .line 1191
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->avSyncHeader:Ljava/nio/ByteBuffer;

    sget-object p2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 1192
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->avSyncHeader:Ljava/nio/ByteBuffer;

    const p2, 0x55550001

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1194
    :cond_1
    iget p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->bytesUntilNextAvSync:I

    const/4 p2, 0x0

    if-nez p1, :cond_2

    .line 1195
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->avSyncHeader:Ljava/nio/ByteBuffer;

    const/4 p3, 0x4

    invoke-virtual {p1, p3, v6}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 1196
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->avSyncHeader:Ljava/nio/ByteBuffer;

    const/16 p3, 0x8

    mul-long/2addr v2, p4

    invoke-virtual {p1, p3, v2, v3}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    .line 1197
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->avSyncHeader:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 1198
    iput v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->bytesUntilNextAvSync:I

    .line 1200
    :cond_2
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->avSyncHeader:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    .line 1201
    .local p1, "avSyncHeaderBytesRemaining":I
    if-lez p1, :cond_4

    .line 1202
    iget-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->avSyncHeader:Ljava/nio/ByteBuffer;

    const/4 v0, 0x1

    invoke-virtual {v4, p3, p1, v0}, Landroid/media/AudioTrack;->write(Ljava/nio/ByteBuffer;II)I

    move-result p3

    .line 1203
    .local p3, "result":I
    if-gez p3, :cond_3

    .line 1204
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->bytesUntilNextAvSync:I

    .line 1205
    return p3

    .line 1207
    :cond_3
    if-ge p3, p1, :cond_4

    .line 1208
    return p2

    .line 1211
    .end local p3    # "result":I
    :cond_4
    invoke-static {v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->writeNonBlockingV21(Landroid/media/AudioTrack;Ljava/nio/ByteBuffer;I)I

    move-result p3

    .line 1212
    .restart local p3    # "result":I
    if-gez p3, :cond_5

    .line 1213
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->bytesUntilNextAvSync:I

    .line 1214
    return p3

    .line 1216
    :cond_5
    iget p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->bytesUntilNextAvSync:I

    sub-int/2addr p2, p3

    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->bytesUntilNextAvSync:I

    .line 1217
    return p3
.end method


# virtual methods
.method public configure(IIII[III)V
    .locals 20
    .param p1, "inputEncoding"    # I
    .param p2, "inputChannelCount"    # I
    .param p3, "inputSampleRate"    # I
    .param p4, "specifiedBufferSize"    # I
    .param p5, "outputChannels"    # [I
    .param p6, "trimStartFrames"    # I
    .param p7, "trimEndFrames"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$ConfigurationException;
        }
    .end annotation

    .line 412
    move-object/from16 v1, p0

    move/from16 v2, p2

    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v3, 0x15

    if-ge v0, v3, :cond_1

    const/16 v0, 0x8

    if-ne v2, v0, :cond_1

    if-nez p5, :cond_1

    .line 415
    const/4 v0, 0x6

    new-array v0, v0, [I

    .line 416
    .end local p5    # "outputChannels":[I
    .local v0, "outputChannels":[I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, v0

    if-ge v3, v4, :cond_0

    .line 417
    aput v3, v0, v3

    .line 416
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    move-object v3, v0

    goto :goto_1

    .line 421
    .end local v0    # "outputChannels":[I
    .end local v3    # "i":I
    .restart local p5    # "outputChannels":[I
    :cond_1
    move-object/from16 v3, p5

    .end local p5    # "outputChannels":[I
    .local v3, "outputChannels":[I
    :goto_1
    invoke-static/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->isEncodingLinearPcm(I)Z

    move-result v13

    .line 422
    .local v13, "isInputPcm":Z
    move v4, v13

    .line 423
    .local v4, "processingEnabled":Z
    move/from16 v5, p3

    .line 424
    .local v5, "sampleRate":I
    move/from16 v6, p2

    .line 425
    .local v6, "channelCount":I
    move/from16 v7, p1

    .line 426
    .local v7, "encoding":I
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->enableFloatOutput:Z

    const/4 v9, 0x1

    if-eqz v0, :cond_2

    .line 428
    const/4 v0, 0x4

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->supportsOutput(II)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 429
    invoke-static/range {p1 .. p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->isEncodingHighResolutionPcm(I)Z

    move-result v0

    if-eqz v0, :cond_2

    move v0, v9

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    move/from16 v16, v0

    .line 431
    .local v16, "useFloatOutput":Z
    if-eqz v16, :cond_3

    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->toFloatPcmAvailableAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    goto :goto_3

    :cond_3
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->toIntPcmAvailableAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    :goto_3
    move-object v15, v0

    .line 432
    .local v15, "availableAudioProcessors":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    if-eqz v4, :cond_6

    .line 433
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->trimmingAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/TrimmingAudioProcessor;

    move/from16 v10, p6

    move/from16 v11, p7

    invoke-virtual {v0, v10, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/TrimmingAudioProcessor;->setTrimFrameCount(II)V

    .line 434
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->channelMappingAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ChannelMappingAudioProcessor;

    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/ChannelMappingAudioProcessor;->setChannelMap([I)V

    .line 435
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    invoke-direct {v0, v5, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;-><init>(III)V

    .line 437
    .local v0, "outputFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;
    array-length v12, v15

    move-object v14, v0

    const/4 v0, 0x0

    .end local v0    # "outputFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;
    .local v14, "outputFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;
    :goto_4
    if-ge v0, v12, :cond_5

    aget-object v8, v15, v0

    .line 439
    .local v8, "audioProcessor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    :try_start_0
    invoke-interface {v8, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;->configure(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    move-result-object v17

    .line 440
    .local v17, "nextFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;
    invoke-interface {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;->isActive()Z

    move-result v18
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$UnhandledAudioFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v18, :cond_4

    .line 441
    move-object/from16 v14, v17

    .line 445
    .end local v17    # "nextFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;
    :cond_4
    nop

    .line 437
    .end local v8    # "audioProcessor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 443
    .restart local v8    # "audioProcessor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    :catch_0
    move-exception v0

    .line 444
    .local v0, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$UnhandledAudioFormatException;
    new-instance v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$ConfigurationException;

    invoke-direct {v9, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$ConfigurationException;-><init>(Ljava/lang/Throwable;)V

    throw v9

    .line 447
    .end local v0    # "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$UnhandledAudioFormatException;
    .end local v8    # "audioProcessor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    :cond_5
    iget v5, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->sampleRate:I

    .line 448
    iget v6, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->channelCount:I

    .line 449
    iget v7, v14, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->encoding:I

    move v0, v6

    goto :goto_5

    .line 432
    .end local v14    # "outputFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;
    :cond_6
    move/from16 v10, p6

    move/from16 v11, p7

    move v0, v6

    .line 452
    .end local v6    # "channelCount":I
    .local v0, "channelCount":I
    :goto_5
    invoke-static {v0, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->getChannelConfig(IZ)I

    move-result v10

    .line 453
    .local v10, "outputChannelConfig":I
    if-eqz v10, :cond_b

    .line 458
    const/4 v6, -0x1

    if-eqz v13, :cond_7

    invoke-static/range {p1 .. p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getPcmFrameSize(II)I

    move-result v8

    goto :goto_6

    :cond_7
    move v8, v6

    .line 460
    .local v8, "inputPcmFrameSize":I
    :goto_6
    if-eqz v13, :cond_8

    invoke-static {v7, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getPcmFrameSize(II)I

    move-result v6

    .line 461
    .local v6, "outputPcmFrameSize":I
    :cond_8
    if-eqz v4, :cond_9

    if-nez v16, :cond_9

    move v14, v9

    goto :goto_7

    :cond_9
    const/4 v14, 0x0

    .line 462
    .local v14, "canApplyPlaybackParameters":Z
    :goto_7
    move v9, v5

    move v5, v13

    move v13, v4

    .end local v4    # "processingEnabled":Z
    .local v5, "isInputPcm":Z
    .local v9, "sampleRate":I
    .local v13, "processingEnabled":Z
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    move v11, v8

    move v8, v6

    move v6, v11

    move/from16 v12, p4

    move v11, v7

    move/from16 v7, p3

    .end local v7    # "encoding":I
    .local v6, "inputPcmFrameSize":I
    .local v8, "outputPcmFrameSize":I
    .local v11, "encoding":I
    invoke-direct/range {v4 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;-><init>(ZIIIIIIIZZ[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;)V

    move/from16 v19, v5

    move-object v5, v4

    move v4, v13

    move/from16 v13, v19

    .line 475
    .restart local v4    # "processingEnabled":Z
    .local v5, "pendingConfiguration":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;
    .local v13, "isInputPcm":Z
    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->isInitialized()Z

    move-result v7

    if-eqz v7, :cond_a

    .line 476
    iput-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->pendingConfiguration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    goto :goto_8

    .line 478
    :cond_a
    iput-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    .line 480
    :goto_8
    return-void

    .line 454
    .end local v6    # "inputPcmFrameSize":I
    .end local v8    # "outputPcmFrameSize":I
    .end local v9    # "sampleRate":I
    .end local v11    # "encoding":I
    .end local v14    # "canApplyPlaybackParameters":Z
    .local v5, "sampleRate":I
    .restart local v7    # "encoding":I
    :cond_b
    move v9, v5

    move v11, v7

    .end local v5    # "sampleRate":I
    .end local v7    # "encoding":I
    .restart local v9    # "sampleRate":I
    .restart local v11    # "encoding":I
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$ConfigurationException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Unsupported channel count: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$ConfigurationException;-><init>(Ljava/lang/String;)V

    throw v5
.end method

.method public disableTunneling()V
    .locals 1

    .line 911
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->tunneling:Z

    if-eqz v0, :cond_0

    .line 912
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->tunneling:Z

    .line 913
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioSessionId:I

    .line 914
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->flush()V

    .line 916
    :cond_0
    return-void
.end method

.method public enableTunnelingV21(I)V
    .locals 3
    .param p1, "tunnelingAudioSessionId"    # I

    .line 901
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v2, 0x1

    if-lt v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 902
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->tunneling:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioSessionId:I

    if-eq v0, p1, :cond_2

    .line 903
    :cond_1
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->tunneling:Z

    .line 904
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioSessionId:I

    .line 905
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->flush()V

    .line 907
    :cond_2
    return-void
.end method

.method public flush()V
    .locals 5

    .line 946
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 947
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->submittedPcmBytes:J

    .line 948
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->submittedEncodedFrames:J

    .line 949
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->writtenPcmBytes:J

    .line 950
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->writtenEncodedFrames:J

    .line 951
    const/4 v2, 0x0

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->framesPerEncodedSample:I

    .line 952
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->afterDrainPlaybackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    .line 953
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->afterDrainPlaybackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 954
    iput-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->afterDrainPlaybackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    goto :goto_0

    .line 955
    :cond_0
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersCheckpoints:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 956
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersCheckpoints:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->getLast()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;

    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v3

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 958
    :cond_1
    :goto_0
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersCheckpoints:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->clear()V

    .line 959
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersOffsetUs:J

    .line 960
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersPositionUs:J

    .line 961
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->trimmingAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/TrimmingAudioProcessor;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/TrimmingAudioProcessor;->resetTrimmedFrameCount()V

    .line 962
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->flushAudioProcessors()V

    .line 963
    iput-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->inputBuffer:Ljava/nio/ByteBuffer;

    .line 964
    iput-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->outputBuffer:Ljava/nio/ByteBuffer;

    .line 965
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->stoppedAudioTrack:Z

    .line 966
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->handledEndOfStream:Z

    .line 967
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->drainingAudioProcessorIndex:I

    .line 968
    iput-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->avSyncHeader:Ljava/nio/ByteBuffer;

    .line 969
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->bytesUntilNextAvSync:I

    .line 970
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->startMediaTimeState:I

    .line 971
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrackPositionTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 972
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->pause()V

    .line 975
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    .line 976
    .local v0, "toRelease":Landroid/media/AudioTrack;
    iput-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    .line 977
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->pendingConfiguration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    if-eqz v1, :cond_3

    .line 978
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->pendingConfiguration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    .line 979
    iput-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->pendingConfiguration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    .line 981
    :cond_3
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrackPositionTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;->reset()V

    .line 982
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->releasingConditionVariable:Landroid/os/ConditionVariable;

    invoke-virtual {v1}, Landroid/os/ConditionVariable;->close()V

    .line 983
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$1;

    invoke-direct {v1, p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$1;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;Landroid/media/AudioTrack;)V

    .line 993
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$1;->start()V

    .line 995
    .end local v0    # "toRelease":Landroid/media/AudioTrack;
    :cond_4
    return-void
.end method

.method public getCurrentPositionUs(Z)J
    .locals 6
    .param p1, "sourceEnded"    # Z

    .line 394
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->startMediaTimeState:I

    if-nez v0, :cond_0

    goto :goto_0

    .line 397
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrackPositionTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;->getCurrentPositionUs(Z)J

    move-result-wide v0

    .line 398
    .local v0, "positionUs":J
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->getWrittenFrames()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->framesToDurationUs(J)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    .line 399
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->startMediaTimeUs:J

    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->applySpeedup(J)J

    move-result-wide v4

    invoke-direct {p0, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->applySkipping(J)J

    move-result-wide v4

    add-long/2addr v2, v4

    return-wide v2

    .line 395
    .end local v0    # "positionUs":J
    :cond_1
    :goto_0
    const-wide/high16 v0, -0x8000000000000000L

    return-wide v0
.end method

.method public getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    .locals 1

    .line 852
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->afterDrainPlaybackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    if-eqz v0, :cond_0

    .line 853
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->afterDrainPlaybackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    goto :goto_0

    .line 854
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersCheckpoints:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 855
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParametersCheckpoints:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PlaybackParametersCheckpoint;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v0

    goto :goto_0

    .line 856
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 852
    :goto_0
    return-object v0
.end method

.method public handleBuffer(Ljava/nio/ByteBuffer;J)Z
    .locals 18
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;
    .param p2, "presentationTimeUs"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$InitializationException;,
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException;
        }
    .end annotation

    .line 574
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->inputBuffer:Ljava/nio/ByteBuffer;

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_1

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->inputBuffer:Ljava/nio/ByteBuffer;

    if-ne v1, v4, :cond_0

    goto :goto_0

    :cond_0
    move v4, v5

    goto :goto_1

    :cond_1
    :goto_0
    move v4, v6

    :goto_1
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 576
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->pendingConfiguration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    const/4 v7, 0x0

    if-eqz v4, :cond_5

    .line 577
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->drainAudioProcessorsToEndOfStream()Z

    move-result v4

    if-nez v4, :cond_2

    .line 579
    return v5

    .line 580
    :cond_2
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->pendingConfiguration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    invoke-virtual {v4, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->canReuseAudioTrack(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 581
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playPendingData()V

    .line 582
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->hasPendingData()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 584
    return v5

    .line 586
    :cond_3
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->flush()V

    goto :goto_2

    .line 589
    :cond_4
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->pendingConfiguration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iput-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    .line 590
    iput-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->pendingConfiguration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    .line 593
    :goto_2
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    invoke-direct {v0, v4, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->applyPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;J)V

    .line 596
    :cond_5
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->isInitialized()Z

    move-result v4

    if-nez v4, :cond_6

    .line 597
    invoke-direct {v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->initialize(J)V

    .line 598
    iget-boolean v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playing:Z

    if-eqz v4, :cond_6

    .line 599
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->play()V

    .line 603
    :cond_6
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrackPositionTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->getWrittenFrames()J

    move-result-wide v8

    invoke-virtual {v4, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;->mayHandleBuffer(J)Z

    move-result v4

    if-nez v4, :cond_7

    .line 604
    return v5

    .line 607
    :cond_7
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->inputBuffer:Ljava/nio/ByteBuffer;

    const-string v8, "AudioTrack"

    if-nez v4, :cond_10

    .line 609
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v4

    if-nez v4, :cond_8

    .line 611
    return v6

    .line 614
    :cond_8
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget-boolean v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->isInputPcm:Z

    if-nez v4, :cond_9

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->framesPerEncodedSample:I

    if-nez v4, :cond_9

    .line 616
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->outputEncoding:I

    invoke-static {v4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->getFramesPerEncodedSample(ILjava/nio/ByteBuffer;)I

    move-result v4

    iput v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->framesPerEncodedSample:I

    .line 617
    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->framesPerEncodedSample:I

    if-nez v4, :cond_9

    .line 622
    return v6

    .line 626
    :cond_9
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->afterDrainPlaybackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    if-eqz v4, :cond_b

    .line 627
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->drainAudioProcessorsToEndOfStream()Z

    move-result v4

    if-nez v4, :cond_a

    .line 629
    return v5

    .line 631
    :cond_a
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->afterDrainPlaybackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 632
    .local v4, "newPlaybackParameters":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    iput-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->afterDrainPlaybackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 633
    invoke-direct {v0, v4, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->applyPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;J)V

    .line 636
    .end local v4    # "newPlaybackParameters":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    :cond_b
    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->startMediaTimeState:I

    const-wide/16 v9, 0x0

    if-nez v4, :cond_c

    .line 637
    invoke-static {v9, v10, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    iput-wide v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->startMediaTimeUs:J

    .line 638
    iput v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->startMediaTimeState:I

    goto :goto_3

    .line 641
    :cond_c
    iget-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->startMediaTimeUs:J

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    .line 644
    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->getSubmittedFrames()J

    move-result-wide v13

    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->trimmingAudioProcessor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/TrimmingAudioProcessor;

    invoke-virtual {v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/TrimmingAudioProcessor;->getTrimmedFrameCount()J

    move-result-wide v15

    sub-long/2addr v13, v15

    .line 643
    invoke-virtual {v4, v13, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->inputFramesToDurationUs(J)J

    move-result-wide v13

    add-long/2addr v11, v13

    .line 645
    .local v11, "expectedPresentationTimeUs":J
    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->startMediaTimeState:I

    const/4 v13, 0x2

    if-ne v4, v6, :cond_d

    sub-long v14, v11, v2

    .line 646
    invoke-static {v14, v15}, Ljava/lang/Math;->abs(J)J

    move-result-wide v14

    const-wide/32 v16, 0x30d40

    cmp-long v4, v14, v16

    if-lez v4, :cond_d

    .line 647
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Discontinuity detected [expected "

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v14, ", got "

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v14, "]"

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 649
    iput v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->startMediaTimeState:I

    .line 651
    :cond_d
    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->startMediaTimeState:I

    if-ne v4, v13, :cond_e

    .line 654
    sub-long v13, v2, v11

    .line 655
    .local v13, "adjustmentUs":J
    move-wide v15, v9

    iget-wide v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->startMediaTimeUs:J

    add-long/2addr v9, v13

    iput-wide v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->startMediaTimeUs:J

    .line 656
    iput v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->startMediaTimeState:I

    .line 657
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;

    if-eqz v4, :cond_e

    cmp-long v4, v13, v15

    if-eqz v4, :cond_e

    .line 658
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;

    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;->onPositionDiscontinuity()V

    .line 663
    .end local v11    # "expectedPresentationTimeUs":J
    .end local v13    # "adjustmentUs":J
    :cond_e
    :goto_3
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget-boolean v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->isInputPcm:Z

    if-eqz v4, :cond_f

    .line 664
    iget-wide v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->submittedPcmBytes:J

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    int-to-long v11, v4

    add-long/2addr v9, v11

    iput-wide v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->submittedPcmBytes:J

    goto :goto_4

    .line 666
    :cond_f
    iget-wide v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->submittedEncodedFrames:J

    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->framesPerEncodedSample:I

    int-to-long v11, v4

    add-long/2addr v9, v11

    iput-wide v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->submittedEncodedFrames:J

    .line 669
    :goto_4
    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->inputBuffer:Ljava/nio/ByteBuffer;

    .line 672
    :cond_10
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget-boolean v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->processingEnabled:Z

    if-eqz v4, :cond_11

    .line 673
    invoke-direct {v0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->processBuffers(J)V

    goto :goto_5

    .line 675
    :cond_11
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->inputBuffer:Ljava/nio/ByteBuffer;

    invoke-direct {v0, v4, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->writeBuffer(Ljava/nio/ByteBuffer;J)V

    .line 678
    :goto_5
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->inputBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v4

    if-nez v4, :cond_12

    .line 679
    iput-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->inputBuffer:Ljava/nio/ByteBuffer;

    .line 680
    return v6

    .line 683
    :cond_12
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrackPositionTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->getWrittenFrames()J

    move-result-wide v9

    invoke-virtual {v4, v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;->isStalled(J)Z

    move-result v4

    if-eqz v4, :cond_13

    .line 684
    const-string v4, "Resetting stalled audio track"

    invoke-static {v8, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 685
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->flush()V

    .line 686
    return v6

    .line 689
    :cond_13
    return v5
.end method

.method public handleDiscontinuity()V
    .locals 2

    .line 565
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->startMediaTimeState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 566
    const/4 v0, 0x2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->startMediaTimeState:I

    .line 568
    :cond_0
    return-void
.end method

.method public hasPendingData()Z
    .locals 3

    .line 826
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrackPositionTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->getWrittenFrames()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;->hasPendingData(J)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isEnded()Z
    .locals 1

    .line 821
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->handledEndOfStream:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->hasPendingData()Z

    move-result v0

    if-nez v0, :cond_0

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

.method public pause()V
    .locals 1

    .line 938
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playing:Z

    .line 939
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrackPositionTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;->pause()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 940
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->pause()V

    .line 942
    :cond_0
    return-void
.end method

.method public play()V
    .locals 1

    .line 555
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playing:Z

    .line 556
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 557
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrackPositionTracker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker;->start()V

    .line 558
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->play()V

    .line 560
    :cond_0
    return-void
.end method

.method public playToEndOfStream()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$WriteException;
        }
    .end annotation

    .line 782
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->handledEndOfStream:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->drainAudioProcessorsToEndOfStream()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 783
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playPendingData()V

    .line 784
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->handledEndOfStream:Z

    .line 786
    :cond_0
    return-void
.end method

.method public reset()V
    .locals 5

    .line 999
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->flush()V

    .line 1000
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->releaseKeepSessionIdAudioTrack()V

    .line 1001
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->toIntPcmAvailableAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    .line 1002
    .local v4, "audioProcessor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;->reset()V

    .line 1001
    .end local v4    # "audioProcessor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1004
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->toFloatPcmAvailableAudioProcessors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    array-length v1, v0

    move v3, v2

    :goto_1
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 1005
    .restart local v4    # "audioProcessor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    invoke-interface {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;->reset()V

    .line 1004
    .end local v4    # "audioProcessor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1007
    :cond_1
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioSessionId:I

    .line 1008
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playing:Z

    .line 1009
    return-void
.end method

.method public setAudioAttributes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)V
    .locals 1
    .param p1, "audioAttributes"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    .line 861
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioAttributes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 862
    return-void

    .line 864
    :cond_0
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioAttributes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    .line 865
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->tunneling:Z

    if-eqz v0, :cond_1

    .line 867
    return-void

    .line 869
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->flush()V

    .line 870
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioSessionId:I

    .line 871
    return-void
.end method

.method public setAudioSessionId(I)V
    .locals 1
    .param p1, "audioSessionId"    # I

    .line 875
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioSessionId:I

    if-eq v0, p1, :cond_0

    .line 876
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioSessionId:I

    .line 877
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->flush()V

    .line 879
    :cond_0
    return-void
.end method

.method public setAuxEffectInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;)V
    .locals 3
    .param p1, "auxEffectInfo"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;

    .line 883
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->auxEffectInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 884
    return-void

    .line 886
    :cond_0
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;->effectId:I

    .line 887
    .local v0, "effectId":I
    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;->sendLevel:F

    .line 888
    .local v1, "sendLevel":F
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    if-eqz v2, :cond_2

    .line 889
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->auxEffectInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;->effectId:I

    if-eq v2, v0, :cond_1

    .line 890
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v2, v0}, Landroid/media/AudioTrack;->attachAuxEffect(I)I

    .line 892
    :cond_1
    if-eqz v0, :cond_2

    .line 893
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v2, v1}, Landroid/media/AudioTrack;->setAuxEffectSendLevel(F)I

    .line 896
    :cond_2
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->auxEffectInfo:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AuxEffectInfo;

    .line 897
    return-void
.end method

.method public setListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;)V
    .locals 0
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;

    .line 373
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;

    .line 374
    return-void
.end method

.method public setPlaybackParameters(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;)V
    .locals 2
    .param p1, "playbackParameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 831
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->configuration:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;

    iget-boolean v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$Configuration;->canApplyPlaybackParameters:Z

    if-nez v0, :cond_0

    .line 832
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 833
    return-void

    .line 835
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->getPlaybackParameters()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    move-result-object v0

    .line 836
    .local v0, "lastSetPlaybackParameters":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;
    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 837
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->isInitialized()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 840
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->afterDrainPlaybackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    goto :goto_0

    .line 844
    :cond_1
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->playbackParameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlaybackParameters;

    .line 847
    :cond_2
    :goto_0
    return-void
.end method

.method public setVolume(F)V
    .locals 1
    .param p1, "volume"    # F

    .line 920
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->volume:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_0

    .line 921
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->volume:F

    .line 922
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->setVolumeInternal()V

    .line 924
    :cond_0
    return-void
.end method

.method public supportsOutput(II)Z
    .locals 4
    .param p1, "channelCount"    # I
    .param p2, "encoding"    # I

    .line 378
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->isEncodingLinearPcm(I)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 383
    const/4 v0, 0x4

    if-ne p2, v0, :cond_1

    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v3, 0x15

    if-lt v0, v3, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :cond_1
    :goto_0
    return v1

    .line 385
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioCapabilities:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioCapabilities:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;

    .line 386
    invoke-virtual {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;->supportsEncoding(I)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, -0x1

    if-eq p1, v0, :cond_3

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->audioCapabilities:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;

    .line 388
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;->getMaxChannelCount()I

    move-result v0

    if-gt p1, v0, :cond_4

    :cond_3
    goto :goto_1

    :cond_4
    move v1, v2

    .line 385
    :goto_1
    return v1
.end method
