.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;
.super Ljava/lang/Object;
.source "VideoFrameReleaseTimeHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$DefaultDisplayListener;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$VSyncSampler;
    }
.end annotation


# static fields
.field private static final CHOREOGRAPHER_SAMPLE_DELAY_MILLIS:J = 0x1f4L

.field private static final MAX_ALLOWED_DRIFT_NS:J = 0x1312d00L

.field private static final MIN_FRAMES_FOR_ADJUSTMENT:I = 0x6

.field private static final VSYNC_OFFSET_PERCENTAGE:J = 0x50L


# instance fields
.field private adjustedLastFrameTimeNs:J

.field private final displayListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$DefaultDisplayListener;

.field private frameCount:J

.field private haveSync:Z

.field private lastFramePresentationTimeUs:J

.field private pendingAdjustedFrameTimeNs:J

.field private syncFramePresentationTimeNs:J

.field private syncUnadjustedReleaseTimeNs:J

.field private vsyncDurationNs:J

.field private vsyncOffsetNs:J

.field private final vsyncSampler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$VSyncSampler;

.field private final windowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 64
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;-><init>(Landroid/content/Context;)V

    .line 65
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 75
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 76
    const-string/jumbo v1, "window"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->windowManager:Landroid/view/WindowManager;

    goto :goto_0

    .line 78
    :cond_0
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->windowManager:Landroid/view/WindowManager;

    .line 80
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->windowManager:Landroid/view/WindowManager;

    if-eqz v1, :cond_2

    .line 81
    sget v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v2, 0x11

    if-lt v1, v2, :cond_1

    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->maybeBuildDefaultDisplayListenerV17(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$DefaultDisplayListener;

    move-result-object v0

    :cond_1
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->displayListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$DefaultDisplayListener;

    .line 82
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$VSyncSampler;->getInstance()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$VSyncSampler;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->vsyncSampler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$VSyncSampler;

    goto :goto_1

    .line 84
    :cond_2
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->displayListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$DefaultDisplayListener;

    .line 85
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->vsyncSampler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$VSyncSampler;

    .line 87
    :goto_1
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->vsyncDurationNs:J

    .line 88
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->vsyncOffsetNs:J

    .line 89
    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;

    .line 35
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->updateDefaultDisplayRefreshRateParams()V

    return-void
.end method

.method private static closestVsync(JJJ)J
    .locals 14
    .param p0, "releaseTime"    # J
    .param p2, "sampledVsyncTime"    # J
    .param p4, "vsyncDuration"    # J

    .line 213
    sub-long v0, p0, p2

    div-long v0, v0, p4

    .line 214
    .local v0, "vsyncCount":J
    mul-long v2, p4, v0

    add-long v2, p2, v2

    .line 217
    .local v2, "snappedTimeNs":J
    cmp-long v4, p0, v2

    if-gtz v4, :cond_0

    .line 218
    sub-long v4, v2, p4

    .line 219
    .local v4, "snappedBeforeNs":J
    move-wide v6, v2

    .local v6, "snappedAfterNs":J
    goto :goto_0

    .line 221
    .end local v4    # "snappedBeforeNs":J
    .end local v6    # "snappedAfterNs":J
    :cond_0
    move-wide v4, v2

    .line 222
    .restart local v4    # "snappedBeforeNs":J
    add-long v6, v2, p4

    .line 224
    .restart local v6    # "snappedAfterNs":J
    :goto_0
    sub-long v8, v6, p0

    .line 225
    .local v8, "snappedAfterDiff":J
    sub-long v10, p0, v4

    .line 226
    .local v10, "snappedBeforeDiff":J
    cmp-long v12, v8, v10

    if-gez v12, :cond_1

    move-wide v12, v6

    goto :goto_1

    :cond_1
    move-wide v12, v4

    :goto_1
    return-wide v12
.end method

.method private isDriftTooLarge(JJ)Z
    .locals 8
    .param p1, "frameTimeNs"    # J
    .param p3, "releaseTimeNs"    # J

    .line 207
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->syncFramePresentationTimeNs:J

    sub-long v0, p1, v0

    .line 208
    .local v0, "elapsedFrameTimeNs":J
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->syncUnadjustedReleaseTimeNs:J

    sub-long v2, p3, v2

    .line 209
    .local v2, "elapsedReleaseTimeNs":J
    sub-long v4, v2, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    const-wide/32 v6, 0x1312d00

    cmp-long v4, v4, v6

    if-lez v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    return v4
.end method

.method private maybeBuildDefaultDisplayListenerV17(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$DefaultDisplayListener;
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 192
    const-string v0, "display"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    .line 193
    .local v0, "manager":Landroid/hardware/display/DisplayManager;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$DefaultDisplayListener;

    invoke-direct {v1, p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$DefaultDisplayListener;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;Landroid/hardware/display/DisplayManager;)V

    :goto_0
    return-object v1
.end method

.method private updateDefaultDisplayRefreshRateParams()V
    .locals 7

    .line 198
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 199
    .local v0, "defaultDisplay":Landroid/view/Display;
    if-eqz v0, :cond_0

    .line 200
    invoke-virtual {v0}, Landroid/view/Display;->getRefreshRate()F

    move-result v1

    float-to-double v1, v1

    .line 201
    .local v1, "defaultDisplayRefreshRate":D
    const-wide v3, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr v3, v1

    double-to-long v3, v3

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->vsyncDurationNs:J

    .line 202
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->vsyncDurationNs:J

    const-wide/16 v5, 0x50

    mul-long/2addr v3, v5

    const-wide/16 v5, 0x64

    div-long/2addr v3, v5

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->vsyncOffsetNs:J

    .line 204
    .end local v1    # "defaultDisplayRefreshRate":D
    :cond_0
    return-void
.end method


# virtual methods
.method public adjustReleaseTime(JJ)J
    .locals 19
    .param p1, "framePresentationTimeUs"    # J
    .param p3, "unadjustedReleaseTimeNs"    # J

    .line 127
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    const-wide/16 v5, 0x3e8

    mul-long/2addr v5, v1

    .line 130
    .local v5, "framePresentationTimeNs":J
    move-wide v7, v5

    .line 131
    .local v7, "adjustedFrameTimeNs":J
    move-wide/from16 v9, p3

    .line 133
    .local v9, "adjustedReleaseTimeNs":J
    iget-boolean v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->haveSync:Z

    if-eqz v11, :cond_3

    .line 135
    iget-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->lastFramePresentationTimeUs:J

    cmp-long v11, v1, v11

    if-eqz v11, :cond_0

    .line 136
    iget-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->frameCount:J

    const-wide/16 v13, 0x1

    add-long/2addr v11, v13

    iput-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->frameCount:J

    .line 137
    iget-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->pendingAdjustedFrameTimeNs:J

    iput-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->adjustedLastFrameTimeNs:J

    .line 139
    :cond_0
    iget-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->frameCount:J

    const-wide/16 v13, 0x6

    cmp-long v11, v11, v13

    if-ltz v11, :cond_2

    .line 144
    iget-wide v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->syncFramePresentationTimeNs:J

    sub-long v13, v5, v13

    move-wide v15, v13

    iget-wide v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->frameCount:J

    div-long v13, v15, v12

    .line 147
    .local v13, "averageFrameDurationNs":J
    iget-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->adjustedLastFrameTimeNs:J

    add-long/2addr v11, v13

    .line 149
    .local v11, "candidateAdjustedFrameTimeNs":J
    invoke-direct {v0, v11, v12, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->isDriftTooLarge(JJ)Z

    move-result v16

    if-eqz v16, :cond_1

    .line 150
    const/4 v15, 0x0

    iput-boolean v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->haveSync:Z

    goto :goto_0

    .line 152
    :cond_1
    move-wide v7, v11

    .line 153
    move-wide v15, v7

    .end local v7    # "adjustedFrameTimeNs":J
    .local v15, "adjustedFrameTimeNs":J
    iget-wide v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->syncUnadjustedReleaseTimeNs:J

    add-long/2addr v7, v15

    move-wide/from16 v17, v7

    iget-wide v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->syncFramePresentationTimeNs:J

    sub-long v9, v17, v7

    move-wide v7, v15

    .line 156
    .end local v11    # "candidateAdjustedFrameTimeNs":J
    .end local v13    # "averageFrameDurationNs":J
    .end local v15    # "adjustedFrameTimeNs":J
    .restart local v7    # "adjustedFrameTimeNs":J
    :goto_0
    goto :goto_1

    .line 159
    :cond_2
    invoke-direct {v0, v5, v6, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->isDriftTooLarge(JJ)Z

    move-result v12

    if-eqz v12, :cond_3

    .line 160
    const/4 v11, 0x0

    iput-boolean v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->haveSync:Z

    .line 166
    :cond_3
    :goto_1
    iget-boolean v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->haveSync:Z

    if-nez v11, :cond_4

    .line 167
    iput-wide v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->syncFramePresentationTimeNs:J

    .line 168
    iput-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->syncUnadjustedReleaseTimeNs:J

    .line 169
    const-wide/16 v11, 0x0

    iput-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->frameCount:J

    .line 170
    const/4 v11, 0x1

    iput-boolean v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->haveSync:Z

    .line 173
    :cond_4
    iput-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->lastFramePresentationTimeUs:J

    .line 174
    iput-wide v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->pendingAdjustedFrameTimeNs:J

    .line 176
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->vsyncSampler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$VSyncSampler;

    if-eqz v11, :cond_7

    iget-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->vsyncDurationNs:J

    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v11, v11, v13

    if-nez v11, :cond_5

    goto :goto_2

    .line 179
    :cond_5
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->vsyncSampler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$VSyncSampler;

    iget-wide v11, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$VSyncSampler;->sampledVsyncTimeNs:J

    .line 180
    .local v11, "sampledVsyncTimeNs":J
    cmp-long v13, v11, v13

    if-nez v13, :cond_6

    .line 181
    return-wide v9

    .line 185
    :cond_6
    iget-wide v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->vsyncDurationNs:J

    invoke-static/range {v9 .. v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->closestVsync(JJJ)J

    move-result-wide v13

    .line 187
    .local v13, "snappedTimeNs":J
    iget-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->vsyncOffsetNs:J

    sub-long v1, v13, v1

    return-wide v1

    .line 177
    .end local v11    # "sampledVsyncTimeNs":J
    .end local v13    # "snappedTimeNs":J
    :cond_7
    :goto_2
    return-wide v9
.end method

.method public disable()V
    .locals 1

    .line 109
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->windowManager:Landroid/view/WindowManager;

    if-eqz v0, :cond_1

    .line 110
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->displayListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$DefaultDisplayListener;

    if-eqz v0, :cond_0

    .line 111
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->displayListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$DefaultDisplayListener;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$DefaultDisplayListener;->unregister()V

    .line 113
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->vsyncSampler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$VSyncSampler;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$VSyncSampler;->removeObserver()V

    .line 115
    :cond_1
    return-void
.end method

.method public enable()V
    .locals 1

    .line 95
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->haveSync:Z

    .line 96
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->windowManager:Landroid/view/WindowManager;

    if-eqz v0, :cond_1

    .line 97
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->vsyncSampler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$VSyncSampler;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$VSyncSampler;->addObserver()V

    .line 98
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->displayListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$DefaultDisplayListener;

    if-eqz v0, :cond_0

    .line 99
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->displayListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$DefaultDisplayListener;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper$DefaultDisplayListener;->register()V

    .line 101
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoFrameReleaseTimeHelper;->updateDefaultDisplayRefreshRateParams()V

    .line 103
    :cond_1
    return-void
.end method
