.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PositionTrackerListener;
.super Ljava/lang/Object;
.source "DefaultAudioSink.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioTrackPositionTracker$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PositionTrackerListener"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;


# direct methods
.method private constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;)V
    .locals 0

    .line 1254
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PositionTrackerListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$1;)V
    .locals 0
    .param p1, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;
    .param p2, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$1;

    .line 1254
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PositionTrackerListener;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;)V

    return-void
.end method


# virtual methods
.method public onInvalidLatency(J)V
    .locals 2
    .param p1, "latencyUs"    # J

    .line 1308
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Ignoring impossibly large audio latency: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioTrack"

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1309
    return-void
.end method

.method public onPositionFramesMismatch(JJJJ)V
    .locals 4
    .param p1, "audioTimestampPositionFrames"    # J
    .param p3, "audioTimestampSystemTimeUs"    # J
    .param p5, "systemTimeUs"    # J
    .param p7, "playbackPositionUs"    # J

    .line 1262
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Spurious audio timestamp (frame position mismatch): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p5, p6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p7, p8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PositionTrackerListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;

    .line 1272
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->access$600(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PositionTrackerListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;

    .line 1274
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1275
    .local v0, "message":Ljava/lang/String;
    sget-boolean v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->failOnSpuriousAudioTimestamp:Z

    if-nez v1, :cond_0

    .line 1278
    const-string v1, "AudioTrack"

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1279
    return-void

    .line 1276
    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$InvalidAudioTrackTimestampException;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$InvalidAudioTrackTimestampException;-><init>(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$1;)V

    throw v1
.end method

.method public onSystemTimeUsMismatch(JJJJ)V
    .locals 4
    .param p1, "audioTimestampPositionFrames"    # J
    .param p3, "audioTimestampSystemTimeUs"    # J
    .param p5, "systemTimeUs"    # J
    .param p7, "playbackPositionUs"    # J

    .line 1287
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Spurious audio timestamp (system clock mismatch): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p5, p6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p7, p8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PositionTrackerListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;

    .line 1297
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->access$600(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PositionTrackerListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;

    .line 1299
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1300
    .local v0, "message":Ljava/lang/String;
    sget-boolean v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->failOnSpuriousAudioTimestamp:Z

    if-nez v1, :cond_0

    .line 1303
    const-string v1, "AudioTrack"

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1304
    return-void

    .line 1301
    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$InvalidAudioTrackTimestampException;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$InvalidAudioTrackTimestampException;-><init>(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$1;)V

    throw v1
.end method

.method public onUnderrun(IJ)V
    .locals 10
    .param p1, "bufferSize"    # I
    .param p2, "bufferSizeMs"    # J

    .line 1313
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PositionTrackerListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->access$900(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1314
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PositionTrackerListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->access$1000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;)J

    move-result-wide v2

    sub-long v8, v0, v2

    .line 1315
    .local v8, "elapsedSinceLastFeedMs":J
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink$PositionTrackerListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;->access$900(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;

    move-result-object v4

    move v5, p1

    move-wide v6, p2

    .end local p1    # "bufferSize":I
    .end local p2    # "bufferSizeMs":J
    .local v5, "bufferSize":I
    .local v6, "bufferSizeMs":J
    invoke-interface/range {v4 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;->onUnderrun(IJJ)V

    goto :goto_0

    .line 1313
    .end local v5    # "bufferSize":I
    .end local v6    # "bufferSizeMs":J
    .end local v8    # "elapsedSinceLastFeedMs":J
    .restart local p1    # "bufferSize":I
    .restart local p2    # "bufferSizeMs":J
    :cond_0
    move v5, p1

    move-wide v6, p2

    .line 1317
    .end local p1    # "bufferSize":I
    .end local p2    # "bufferSizeMs":J
    .restart local v5    # "bufferSize":I
    .restart local v6    # "bufferSizeMs":J
    :goto_0
    return-void
.end method
