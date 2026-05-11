.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer$AudioSinkListener;
.super Ljava/lang/Object;
.source "SimpleDecoderAudioRenderer.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "AudioSinkListener"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;


# direct methods
.method private constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;)V
    .locals 0

    .line 735
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer$AudioSinkListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer$1;)V
    .locals 0
    .param p1, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;
    .param p2, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer$1;

    .line 735
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer$AudioSinkListener;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;)V

    return-void
.end method


# virtual methods
.method public onAudioSessionId(I)V
    .locals 1
    .param p1, "audioSessionId"    # I

    .line 739
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer$AudioSinkListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->audioSessionId(I)V

    .line 740
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer$AudioSinkListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->onAudioSessionId(I)V

    .line 741
    return-void
.end method

.method public onPositionDiscontinuity()V
    .locals 2

    .line 745
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer$AudioSinkListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->onAudioTrackPositionDiscontinuity()V

    .line 747
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer$AudioSinkListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->access$202(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;Z)Z

    .line 748
    return-void
.end method

.method public onUnderrun(IJJ)V
    .locals 8
    .param p1, "bufferSize"    # I
    .param p2, "bufferSizeMs"    # J
    .param p4, "elapsedSinceLastFeedMs"    # J

    .line 752
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer$AudioSinkListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;

    move-result-object v1

    move v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .end local p1    # "bufferSize":I
    .end local p2    # "bufferSizeMs":J
    .end local p4    # "elapsedSinceLastFeedMs":J
    .local v2, "bufferSize":I
    .local v3, "bufferSizeMs":J
    .local v5, "elapsedSinceLastFeedMs":J
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener$EventDispatcher;->audioTrackUnderrun(IJJ)V

    .line 753
    move-wide v6, v5

    move-wide v4, v3

    move v3, v2

    .end local v2    # "bufferSize":I
    .end local v5    # "elapsedSinceLastFeedMs":J
    .local v3, "bufferSize":I
    .local v4, "bufferSizeMs":J
    .local v6, "elapsedSinceLastFeedMs":J
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer$AudioSinkListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;

    invoke-virtual/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SimpleDecoderAudioRenderer;->onAudioTrackUnderrun(IJJ)V

    .line 754
    move v2, v3

    move-wide v3, v4

    move-wide v5, v6

    .end local v4    # "bufferSizeMs":J
    .end local v6    # "elapsedSinceLastFeedMs":J
    .restart local v2    # "bufferSize":I
    .local v3, "bufferSizeMs":J
    .restart local v5    # "elapsedSinceLastFeedMs":J
    return-void
.end method
