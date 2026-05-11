.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
.super Ljava/lang/Object;
.source "Timeline.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Window"
.end annotation


# static fields
.field public static final SINGLE_WINDOW_UID:Ljava/lang/Object;


# instance fields
.field public defaultPositionUs:J

.field public durationUs:J

.field public firstPeriodIndex:I

.field public isDynamic:Z

.field public isLive:Z

.field public isSeekable:Z

.field public lastPeriodIndex:I

.field public manifest:Ljava/lang/Object;

.field public positionInFirstPeriodUs:J

.field public presentationStartTimeMs:J

.field public tag:Ljava/lang/Object;

.field public uid:Ljava/lang/Object;

.field public windowStartTimeMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 122
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->SINGLE_WINDOW_UID:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 197
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->SINGLE_WINDOW_UID:Ljava/lang/Object;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->uid:Ljava/lang/Object;

    .line 198
    return-void
.end method


# virtual methods
.method public getDefaultPositionMs()J
    .locals 2

    .line 238
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->defaultPositionUs:J

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getDefaultPositionUs()J
    .locals 2

    .line 248
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->defaultPositionUs:J

    return-wide v0
.end method

.method public getDurationMs()J
    .locals 2

    .line 255
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->durationUs:J

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getDurationUs()J
    .locals 2

    .line 262
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->durationUs:J

    return-wide v0
.end method

.method public getPositionInFirstPeriodMs()J
    .locals 2

    .line 270
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->positionInFirstPeriodUs:J

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/C;->usToMs(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getPositionInFirstPeriodUs()J
    .locals 2

    .line 278
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->positionInFirstPeriodUs:J

    return-wide v0
.end method

.method public set(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;JJZZZJJIIJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .locals 16
    .param p1, "uid"    # Ljava/lang/Object;
    .param p2, "tag"    # Ljava/lang/Object;
    .param p3, "manifest"    # Ljava/lang/Object;
    .param p4, "presentationStartTimeMs"    # J
    .param p6, "windowStartTimeMs"    # J
    .param p8, "isSeekable"    # Z
    .param p9, "isDynamic"    # Z
    .param p10, "isLive"    # Z
    .param p11, "defaultPositionUs"    # J
    .param p13, "durationUs"    # J
    .param p15, "firstPeriodIndex"    # I
    .param p16, "lastPeriodIndex"    # I
    .param p17, "positionInFirstPeriodUs"    # J

    .line 215
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->uid:Ljava/lang/Object;

    .line 216
    move-object/from16 v2, p2

    iput-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->tag:Ljava/lang/Object;

    .line 217
    move-object/from16 v3, p3

    iput-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->manifest:Ljava/lang/Object;

    .line 218
    move-wide/from16 v4, p4

    iput-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->presentationStartTimeMs:J

    .line 219
    move-wide/from16 v6, p6

    iput-wide v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->windowStartTimeMs:J

    .line 220
    move/from16 v8, p8

    iput-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->isSeekable:Z

    .line 221
    move/from16 v9, p9

    iput-boolean v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->isDynamic:Z

    .line 222
    move/from16 v10, p10

    iput-boolean v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->isLive:Z

    .line 223
    move-wide/from16 v11, p11

    iput-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->defaultPositionUs:J

    .line 224
    move-wide/from16 v13, p13

    iput-wide v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->durationUs:J

    .line 225
    move/from16 v15, p15

    iput v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->firstPeriodIndex:I

    .line 226
    move/from16 v1, p16

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->lastPeriodIndex:I

    .line 227
    move-wide/from16 v1, p17

    iput-wide v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;->positionInFirstPeriodUs:J

    .line 228
    return-object v0
.end method
