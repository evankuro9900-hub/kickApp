.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;
.super Ljava/lang/Object;
.source "SimpleExoPlayer.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;
.implements Landroid/view/SurfaceHolder$Callback;
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$PlayerControl;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioBecomingNoisyManager$EventListener;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ComponentListener"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;


# direct methods
.method private constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)V
    .locals 0

    .line 1598
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$1;)V
    .locals 0
    .param p1, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;
    .param p2, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$1;

    .line 1598
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)V

    return-void
.end method


# virtual methods
.method public executePlayerCommand(I)V
    .locals 2
    .param p1, "playerCommand"    # I

    .line 1815
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->getPlayWhenReady()Z

    move-result v1

    invoke-static {v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;ZI)V

    .line 1816
    return-void
.end method

.method public onAudioBecomingNoisy()V
    .locals 2

    .line 1822
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->setPlayWhenReady(Z)V

    .line 1823
    return-void
.end method

.method public onAudioDecoderInitialized(Ljava/lang/String;JJ)V
    .locals 8
    .param p1, "decoderName"    # Ljava/lang/String;
    .param p2, "initializedTimestampMs"    # J
    .param p4, "initializationDurationMs"    # J

    .line 1712
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    .line 1713
    .local v2, "audioDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    move-object v3, p1

    move-wide v4, p2

    move-wide v6, p4

    .end local p1    # "decoderName":Ljava/lang/String;
    .end local p2    # "initializedTimestampMs":J
    .end local p4    # "initializationDurationMs":J
    .local v3, "decoderName":Ljava/lang/String;
    .local v4, "initializedTimestampMs":J
    .local v6, "initializationDurationMs":J
    invoke-interface/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;->onAudioDecoderInitialized(Ljava/lang/String;JJ)V

    .line 1715
    .end local v2    # "audioDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    goto :goto_0

    .line 1716
    .end local v3    # "decoderName":Ljava/lang/String;
    .end local v4    # "initializedTimestampMs":J
    .end local v6    # "initializationDurationMs":J
    .restart local p1    # "decoderName":Ljava/lang/String;
    .restart local p2    # "initializedTimestampMs":J
    .restart local p4    # "initializationDurationMs":J
    :cond_0
    return-void
.end method

.method public onAudioDisabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 2
    .param p1, "counters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 1736
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    .line 1737
    .local v1, "audioDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    invoke-interface {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;->onAudioDisabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 1738
    .end local v1    # "audioDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    goto :goto_0

    .line 1739
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1002(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1740
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$602(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 1741
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$802(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;I)I

    .line 1742
    return-void
.end method

.method public onAudioEnabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 2
    .param p1, "counters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 1685
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$602(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 1686
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    .line 1687
    .local v1, "audioDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    invoke-interface {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;->onAudioEnabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 1688
    .end local v1    # "audioDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    goto :goto_0

    .line 1689
    :cond_0
    return-void
.end method

.method public onAudioInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 2
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1720
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1002(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1721
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    .line 1722
    .local v1, "audioDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    invoke-interface {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;->onAudioInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 1723
    .end local v1    # "audioDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    goto :goto_0

    .line 1724
    :cond_0
    return-void
.end method

.method public onAudioSessionId(I)V
    .locals 3
    .param p1, "sessionId"    # I

    .line 1693
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$800(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)I

    move-result v0

    if-ne v0, p1, :cond_0

    .line 1694
    return-void

    .line 1696
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$802(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;I)I

    .line 1697
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$900(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;

    .line 1700
    .local v1, "audioListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1701
    invoke-interface {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;->onAudioSessionId(I)V

    .line 1703
    .end local v1    # "audioListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioListener;
    :cond_1
    goto :goto_0

    .line 1704
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    .line 1705
    .local v1, "audioDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    invoke-interface {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;->onAudioSessionId(I)V

    .line 1706
    .end local v1    # "audioDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    goto :goto_1

    .line 1707
    :cond_3
    return-void
.end method

.method public onAudioSinkUnderrun(IJJ)V
    .locals 8
    .param p1, "bufferSize"    # I
    .param p2, "bufferSizeMs"    # J
    .param p4, "elapsedSinceLastFeedMs"    # J

    .line 1729
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    .line 1730
    .local v2, "audioDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    move v3, p1

    move-wide v4, p2

    move-wide v6, p4

    .end local p1    # "bufferSize":I
    .end local p2    # "bufferSizeMs":J
    .end local p4    # "elapsedSinceLastFeedMs":J
    .local v3, "bufferSize":I
    .local v4, "bufferSizeMs":J
    .local v6, "elapsedSinceLastFeedMs":J
    invoke-interface/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;->onAudioSinkUnderrun(IJJ)V

    .line 1731
    .end local v2    # "audioDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;
    goto :goto_0

    .line 1732
    .end local v3    # "bufferSize":I
    .end local v4    # "bufferSizeMs":J
    .end local v6    # "elapsedSinceLastFeedMs":J
    .restart local p1    # "bufferSize":I
    .restart local p2    # "bufferSizeMs":J
    .restart local p4    # "elapsedSinceLastFeedMs":J
    :cond_0
    return-void
.end method

.method public onCues(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;",
            ">;)V"
        }
    .end annotation

    .line 1748
    .local p1, "cues":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1102(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Ljava/util/List;)Ljava/util/List;

    .line 1749
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;

    .line 1750
    .local v1, "textOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;
    invoke-interface {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;->onCues(Ljava/util/List;)V

    .line 1751
    .end local v1    # "textOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;
    goto :goto_0

    .line 1752
    :cond_0
    return-void
.end method

.method public onDroppedFrames(IJ)V
    .locals 2
    .param p1, "count"    # I
    .param p2, "elapsed"    # J

    .line 1638
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    .line 1639
    .local v1, "videoDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    invoke-interface {v1, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;->onDroppedFrames(IJ)V

    .line 1640
    .end local v1    # "videoDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    goto :goto_0

    .line 1641
    :cond_0
    return-void
.end method

.method public onLoadingChanged(Z)V
    .locals 2
    .param p1, "isLoading"    # Z

    .line 1829
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1800(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1830
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1900(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1831
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1800(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;->add(I)V

    .line 1832
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1902(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Z)Z

    goto :goto_0

    .line 1833
    :cond_0
    if-nez p1, :cond_1

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1900(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1834
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1800(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/PriorityTaskManager;->remove(I)V

    .line 1835
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1902(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Z)Z

    .line 1838
    :cond_1
    :goto_0
    return-void
.end method

.method public onMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)V
    .locals 2
    .param p1, "metadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 1758
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;

    .line 1759
    .local v1, "metadataOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;
    invoke-interface {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;->onMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)V

    .line 1760
    .end local v1    # "metadataOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;
    goto :goto_0

    .line 1761
    :cond_0
    return-void
.end method

.method public onPlayerStateChanged(ZI)V
    .locals 1
    .param p1, "playWhenReady"    # Z
    .param p2, "playbackState"    # I

    .line 1842
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$2000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)V

    .line 1843
    return-void
.end method

.method public onRenderedFirstFrame(Landroid/view/Surface;)V
    .locals 2
    .param p1, "surface"    # Landroid/view/Surface;

    .line 1662
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Landroid/view/Surface;

    move-result-object v0

    if-ne v0, p1, :cond_0

    .line 1663
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;

    .line 1664
    .local v1, "videoListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;
    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;->onRenderedFirstFrame()V

    .line 1665
    .end local v1    # "videoListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;
    goto :goto_0

    .line 1667
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    .line 1668
    .local v1, "videoDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    invoke-interface {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;->onRenderedFirstFrame(Landroid/view/Surface;)V

    .line 1669
    .end local v1    # "videoDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    goto :goto_1

    .line 1670
    :cond_1
    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 3
    .param p1, "surfaceTexture"    # Landroid/graphics/SurfaceTexture;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .line 1785
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    new-instance v1, Landroid/view/Surface;

    invoke-direct {v1, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Landroid/view/Surface;Z)V

    .line 1786
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;II)V

    .line 1787
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 3
    .param p1, "surfaceTexture"    # Landroid/graphics/SurfaceTexture;

    .line 1796
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Landroid/view/Surface;Z)V

    .line 1797
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    const/4 v1, 0x0

    invoke-static {v0, v1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;II)V

    .line 1798
    return v2
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 1
    .param p1, "surfaceTexture"    # Landroid/graphics/SurfaceTexture;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .line 1791
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;II)V

    .line 1792
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0
    .param p1, "surfaceTexture"    # Landroid/graphics/SurfaceTexture;

    .line 1804
    return-void
.end method

.method public onVideoDecoderInitialized(Ljava/lang/String;JJ)V
    .locals 8
    .param p1, "decoderName"    # Ljava/lang/String;
    .param p2, "initializedTimestampMs"    # J
    .param p4, "initializationDurationMs"    # J

    .line 1622
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    .line 1623
    .local v2, "videoDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    move-object v3, p1

    move-wide v4, p2

    move-wide v6, p4

    .end local p1    # "decoderName":Ljava/lang/String;
    .end local p2    # "initializedTimestampMs":J
    .end local p4    # "initializationDurationMs":J
    .local v3, "decoderName":Ljava/lang/String;
    .local v4, "initializedTimestampMs":J
    .local v6, "initializationDurationMs":J
    invoke-interface/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;->onVideoDecoderInitialized(Ljava/lang/String;JJ)V

    .line 1625
    .end local v2    # "videoDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    goto :goto_0

    .line 1626
    .end local v3    # "decoderName":Ljava/lang/String;
    .end local v4    # "initializedTimestampMs":J
    .end local v6    # "initializationDurationMs":J
    .restart local p1    # "decoderName":Ljava/lang/String;
    .restart local p2    # "initializedTimestampMs":J
    .restart local p4    # "initializationDurationMs":J
    :cond_0
    return-void
.end method

.method public onVideoDisabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 2
    .param p1, "counters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 1674
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    .line 1675
    .local v1, "videoDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    invoke-interface {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;->onVideoDisabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 1676
    .end local v1    # "videoDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    goto :goto_0

    .line 1677
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$302(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1678
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$102(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 1679
    return-void
.end method

.method public onVideoEnabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V
    .locals 2
    .param p1, "counters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 1613
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$102(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;

    .line 1614
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    .line 1615
    .local v1, "videoDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    invoke-interface {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;->onVideoEnabled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderCounters;)V

    .line 1616
    .end local v1    # "videoDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    goto :goto_0

    .line 1617
    :cond_0
    return-void
.end method

.method public onVideoInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 2
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1630
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$302(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 1631
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    .line 1632
    .local v1, "videoDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    invoke-interface {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;->onVideoInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 1633
    .end local v1    # "videoDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    goto :goto_0

    .line 1634
    :cond_0
    return-void
.end method

.method public onVideoSizeChanged(IIIF)V
    .locals 3
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "unappliedRotationDegrees"    # I
    .param p4, "pixelWidthHeightRatio"    # F

    .line 1646
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;

    .line 1649
    .local v1, "videoListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1650
    invoke-interface {v1, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;->onVideoSizeChanged(IIIF)V

    .line 1653
    .end local v1    # "videoListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoListener;
    :cond_0
    goto :goto_0

    .line 1654
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    .line 1655
    .local v1, "videoDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    invoke-interface {v1, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;->onVideoSizeChanged(IIIF)V

    .line 1657
    .end local v1    # "videoDebugListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;
    goto :goto_1

    .line 1658
    :cond_2
    return-void
.end method

.method public setVolumeMultiplier(F)V
    .locals 1
    .param p1, "volumeMultiplier"    # F

    .line 1810
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1600(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;)V

    .line 1811
    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 1
    .param p1, "holder"    # Landroid/view/SurfaceHolder;
    .param p2, "format"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I

    .line 1772
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;II)V

    .line 1773
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 3
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .line 1767
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Landroid/view/Surface;Z)V

    .line 1768
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 3
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .line 1777
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;Landroid/view/Surface;Z)V

    .line 1778
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer$ComponentListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;

    invoke-static {v0, v2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;->access$1500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/SimpleExoPlayer;II)V

    .line 1779
    return-void
.end method
