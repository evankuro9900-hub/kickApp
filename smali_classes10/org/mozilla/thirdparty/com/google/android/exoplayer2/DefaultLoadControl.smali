.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;
.super Ljava/lang/Object;
.source "DefaultLoadControl.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/LoadControl;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl$Builder;
    }
.end annotation


# static fields
.field public static final DEFAULT_AUDIO_BUFFER_SIZE:I = 0x360000

.field public static final DEFAULT_BACK_BUFFER_DURATION_MS:I = 0x0

.field public static final DEFAULT_BUFFER_FOR_PLAYBACK_AFTER_REBUFFER_MS:I = 0x1388

.field public static final DEFAULT_BUFFER_FOR_PLAYBACK_MS:I = 0x9c4

.field public static final DEFAULT_CAMERA_MOTION_BUFFER_SIZE:I = 0x20000

.field public static final DEFAULT_MAX_BUFFER_MS:I = 0xc350

.field public static final DEFAULT_METADATA_BUFFER_SIZE:I = 0x20000

.field public static final DEFAULT_MIN_BUFFER_MS:I = 0x3a98

.field public static final DEFAULT_MUXED_BUFFER_SIZE:I = 0x22c0000

.field public static final DEFAULT_PRIORITIZE_TIME_OVER_SIZE_THRESHOLDS:Z = true

.field public static final DEFAULT_RETAIN_BACK_BUFFER_FROM_KEYFRAME:Z = false

.field public static final DEFAULT_TARGET_BUFFER_BYTES:I = -0x1

.field public static final DEFAULT_TEXT_BUFFER_SIZE:I = 0x20000

.field public static final DEFAULT_VIDEO_BUFFER_SIZE:I = 0x1f40000


# instance fields
.field private final allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;

.field private final backBufferDurationUs:J

.field private final bufferForPlaybackAfterRebufferUs:J

.field private final bufferForPlaybackUs:J

.field private hasVideo:Z

.field private isBuffering:Z

.field private final maxBufferUs:J

.field private final minBufferAudioUs:J

.field private final minBufferVideoUs:J

.field private final prioritizeTimeOverSizeThresholds:Z

.field private final retainBackBufferFromKeyframe:Z

.field private final targetBufferBytesOverwrite:I

.field private targetBufferSize:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 256
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;

    const/4 v1, 0x1

    const/high16 v2, 0x10000

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;-><init>(ZI)V

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;)V

    .line 257
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;)V
    .locals 11
    .param p1, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 262
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v2, 0x3a98

    const v3, 0xc350

    const v4, 0xc350

    const/16 v5, 0x9c4

    const/16 v6, 0x1388

    const/4 v7, -0x1

    const/4 v8, 0x1

    move-object v0, p0

    move-object v1, p1

    .end local p1    # "allocator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;
    .local v1, "allocator":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;
    invoke-direct/range {v0 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;IIIIIIZIZ)V

    .line 273
    return-void
.end method

.method protected constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;IIIIIIZIZ)V
    .locals 7
    .param p1, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;
    .param p2, "minBufferAudioMs"    # I
    .param p3, "minBufferVideoMs"    # I
    .param p4, "maxBufferMs"    # I
    .param p5, "bufferForPlaybackMs"    # I
    .param p6, "bufferForPlaybackAfterRebufferMs"    # I
    .param p7, "targetBufferBytes"    # I
    .param p8, "prioritizeTimeOverSizeThresholds"    # Z
    .param p9, "backBufferDurationMs"    # I
    .param p10, "retainBackBufferFromKeyframe"    # Z

    .line 308
    move/from16 v0, p9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 309
    const/4 v1, 0x0

    const-string v2, "bufferForPlaybackMs"

    const-string v3, "0"

    invoke-static {p5, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->assertGreaterOrEqual(IILjava/lang/String;Ljava/lang/String;)V

    .line 310
    const-string v4, "bufferForPlaybackAfterRebufferMs"

    invoke-static {p6, v1, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->assertGreaterOrEqual(IILjava/lang/String;Ljava/lang/String;)V

    .line 312
    const-string v5, "minBufferAudioMs"

    invoke-static {p2, p5, v5, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->assertGreaterOrEqual(IILjava/lang/String;Ljava/lang/String;)V

    .line 314
    const-string v6, "minBufferVideoMs"

    invoke-static {p3, p5, v6, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->assertGreaterOrEqual(IILjava/lang/String;Ljava/lang/String;)V

    .line 316
    invoke-static {p2, p6, v5, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->assertGreaterOrEqual(IILjava/lang/String;Ljava/lang/String;)V

    .line 321
    invoke-static {p3, p6, v6, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->assertGreaterOrEqual(IILjava/lang/String;Ljava/lang/String;)V

    .line 326
    const-string v2, "maxBufferMs"

    invoke-static {p4, p2, v2, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->assertGreaterOrEqual(IILjava/lang/String;Ljava/lang/String;)V

    .line 327
    invoke-static {p4, p3, v2, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->assertGreaterOrEqual(IILjava/lang/String;Ljava/lang/String;)V

    .line 328
    const-string v2, "backBufferDurationMs"

    invoke-static {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->assertGreaterOrEqual(IILjava/lang/String;Ljava/lang/String;)V

    .line 330
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;

    .line 331
    int-to-long v1, p2

    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->msToUs(J)J

    move-result-wide v1

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->minBufferAudioUs:J

    .line 332
    int-to-long v1, p3

    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->msToUs(J)J

    move-result-wide v1

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->minBufferVideoUs:J

    .line 333
    int-to-long v1, p4

    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->msToUs(J)J

    move-result-wide v1

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->maxBufferUs:J

    .line 334
    int-to-long v1, p5

    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->msToUs(J)J

    move-result-wide v1

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->bufferForPlaybackUs:J

    .line 335
    int-to-long v1, p6

    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->msToUs(J)J

    move-result-wide v1

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->bufferForPlaybackAfterRebufferUs:J

    .line 336
    move v1, p7

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->targetBufferBytesOverwrite:I

    .line 337
    move v2, p8

    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->prioritizeTimeOverSizeThresholds:Z

    .line 338
    int-to-long v3, v0

    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->msToUs(J)J

    move-result-wide v3

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->backBufferDurationUs:J

    .line 339
    move/from16 v3, p10

    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->retainBackBufferFromKeyframe:Z

    .line 340
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;IIIIIZ)V
    .locals 11
    .param p1, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;
    .param p2, "minBufferMs"    # I
    .param p3, "maxBufferMs"    # I
    .param p4, "bufferForPlaybackMs"    # I
    .param p5, "bufferForPlaybackAfterRebufferMs"    # I
    .param p6, "targetBufferBytes"    # I
    .param p7, "prioritizeTimeOverSizeThresholds"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 285
    const/4 v9, 0x0

    const/4 v10, 0x0

    move v3, p2

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v0 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;IIIIIIZIZ)V

    .line 296
    return-void
.end method

.method static synthetic access$000(IILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # I
    .param p1, "x1"    # I
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Ljava/lang/String;

    .line 28
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->assertGreaterOrEqual(IILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static assertGreaterOrEqual(IILjava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p0, "value1"    # I
    .param p1, "value2"    # I
    .param p2, "name1"    # Ljava/lang/String;
    .param p3, "name2"    # Ljava/lang/String;

    .line 471
    if-lt p0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " cannot be less than "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 472
    return-void
.end method

.method private static getDefaultBufferSize(I)I
    .locals 1
    .param p0, "trackType"    # I

    .line 441
    const/high16 v0, 0x20000

    packed-switch p0, :pswitch_data_0

    .line 457
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 455
    :pswitch_0
    const/4 v0, 0x0

    return v0

    .line 453
    :pswitch_1
    return v0

    .line 451
    :pswitch_2
    return v0

    .line 449
    :pswitch_3
    return v0

    .line 447
    :pswitch_4
    const/high16 v0, 0x1f40000

    return v0

    .line 445
    :pswitch_5
    const/high16 v0, 0x360000

    return v0

    .line 443
    :pswitch_6
    const/high16 v0, 0x22c0000

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static hasVideo([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;)Z
    .locals 3
    .param p0, "renderers"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .param p1, "trackSelectionArray"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    .line 462
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    .line 463
    aget-object v1, p0, v0

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getTrackType()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 464
    const/4 v1, 0x1

    return v1

    .line 462
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 467
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private reset(Z)V
    .locals 1
    .param p1, "resetAllocator"    # Z

    .line 433
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->targetBufferSize:I

    .line 434
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->isBuffering:Z

    .line 435
    if-eqz p1, :cond_0

    .line 436
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;->reset()V

    .line 438
    :cond_0
    return-void
.end method


# virtual methods
.method protected calculateTargetBufferSize([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;)I
    .locals 3
    .param p1, "renderers"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .param p2, "trackSelectionArray"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    .line 423
    const/4 v0, 0x0

    .line 424
    .local v0, "targetBufferSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    .line 425
    invoke-virtual {p2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 426
    aget-object v2, p1, v1

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;->getTrackType()I

    move-result v2

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->getDefaultBufferSize(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 424
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 429
    .end local v1    # "i":I
    :cond_1
    return v0
.end method

.method public getAllocator()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .locals 1

    .line 370
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;

    return-object v0
.end method

.method public getBackBufferDurationUs()J
    .locals 2

    .line 375
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->backBufferDurationUs:J

    return-wide v0
.end method

.method public onPrepared()V
    .locals 1

    .line 344
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->reset(Z)V

    .line 345
    return-void
.end method

.method public onReleased()V
    .locals 1

    .line 365
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->reset(Z)V

    .line 366
    return-void
.end method

.method public onStopped()V
    .locals 1

    .line 360
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->reset(Z)V

    .line 361
    return-void
.end method

.method public onTracksSelected([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;)V
    .locals 2
    .param p1, "renderers"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .param p2, "trackGroups"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/TrackGroupArray;
    .param p3, "trackSelections"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    .line 350
    invoke-static {p1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->hasVideo([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->hasVideo:Z

    .line 351
    nop

    .line 352
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->targetBufferBytesOverwrite:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 353
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->calculateTargetBufferSize([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;)I

    move-result v0

    goto :goto_0

    .line 354
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->targetBufferBytesOverwrite:I

    :goto_0
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->targetBufferSize:I

    .line 355
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->targetBufferSize:I

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;->setTargetBufferSize(I)V

    .line 356
    return-void
.end method

.method public retainBackBufferFromKeyframe()Z
    .locals 1

    .line 380
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->retainBackBufferFromKeyframe:Z

    return v0
.end method

.method public shouldContinueLoading(JF)Z
    .locals 10
    .param p1, "bufferedDurationUs"    # J
    .param p3, "playbackSpeed"    # F

    .line 385
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;->getTotalBytesAllocated()I

    move-result v0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->targetBufferSize:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    .line 386
    .local v0, "targetBufferSizeReached":Z
    :goto_0
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->hasVideo:Z

    if-eqz v1, :cond_1

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->minBufferVideoUs:J

    goto :goto_1

    :cond_1
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->minBufferAudioUs:J

    .line 387
    .local v4, "minBufferUs":J
    :goto_1
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, p3, v1

    if-lez v1, :cond_2

    .line 390
    nop

    .line 391
    invoke-static {v4, v5, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getMediaDurationForPlayoutDuration(JF)J

    move-result-wide v6

    .line 392
    .local v6, "mediaDurationMinBufferUs":J
    iget-wide v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->maxBufferUs:J

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    .line 394
    .end local v6    # "mediaDurationMinBufferUs":J
    :cond_2
    cmp-long v1, p1, v4

    if-gez v1, :cond_5

    .line 395
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->prioritizeTimeOverSizeThresholds:Z

    if-nez v1, :cond_4

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    move v2, v3

    :cond_4
    :goto_2
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->isBuffering:Z

    goto :goto_3

    .line 396
    :cond_5
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->maxBufferUs:J

    cmp-long v1, p1, v1

    if-gez v1, :cond_6

    if-eqz v0, :cond_7

    .line 397
    :cond_6
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->isBuffering:Z

    .line 399
    :cond_7
    :goto_3
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->isBuffering:Z

    return v1
.end method

.method public shouldStartPlayback(JFZ)Z
    .locals 4
    .param p1, "bufferedDurationUs"    # J
    .param p3, "playbackSpeed"    # F
    .param p4, "rebuffering"    # Z

    .line 405
    invoke-static {p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getPlayoutDurationForMediaDuration(JF)J

    move-result-wide p1

    .line 406
    if-eqz p4, :cond_0

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->bufferForPlaybackAfterRebufferUs:J

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->bufferForPlaybackUs:J

    .line 407
    .local v0, "minBufferDurationUs":J
    :goto_0
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_2

    cmp-long v2, p1, v0

    if-gez v2, :cond_2

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->prioritizeTimeOverSizeThresholds:Z

    if-nez v2, :cond_1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->allocator:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;

    .line 410
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultAllocator;->getTotalBytesAllocated()I

    move-result v2

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultLoadControl;->targetBufferSize:I

    if-lt v2, v3, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v2, 0x1

    .line 407
    :goto_2
    return v2
.end method
