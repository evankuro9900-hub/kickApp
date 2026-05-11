.class public interface abstract Lorg/mozilla/geckoview/MediaSession$Delegate;
.super Ljava/lang/Object;
.source "MediaSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/MediaSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Delegate"
.end annotation


# virtual methods
.method public onActivated(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .locals 0

    .line 177
    return-void
.end method

.method public onDeactivated(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .locals 0

    .line 189
    return-void
.end method

.method public onFeatures(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;J)V
    .locals 0

    .line 214
    return-void
.end method

.method public onFullscreen(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;ZLorg/mozilla/geckoview/MediaSession$ElementMetadata;)V
    .locals 0

    .line 267
    return-void
.end method

.method public onMetadata(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;Lorg/mozilla/geckoview/MediaSession$Metadata;)V
    .locals 0

    .line 202
    return-void
.end method

.method public onPause(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .locals 0

    .line 232
    return-void
.end method

.method public onPlay(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .locals 0

    .line 223
    return-void
.end method

.method public onPositionState(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;Lorg/mozilla/geckoview/MediaSession$PositionState;)V
    .locals 0

    .line 253
    return-void
.end method

.method public onStop(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .locals 0

    .line 241
    return-void
.end method
