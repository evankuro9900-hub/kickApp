.class public final Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;
.super Ljava/lang/Object;
.source "GeckoHlsPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/GeckoHlsPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ComponentListener"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    .line 283
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 1

    .line 332
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$misPlayerThread(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    move-result p1

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$smassertTrue(Z)V

    .line 334
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    monitor-enter p1

    .line 338
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmIsPlayerInitDone(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 339
    monitor-exit p1

    return-void

    .line 341
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmTracksInfo(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->onAudioInfoUpdated()V

    .line 342
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->checkInitDone()V

    .line 343
    monitor-exit p1

    .line 344
    return-void

    .line 343
    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public onDataArrived(I)V
    .locals 2

    .line 288
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$misPlayerThread(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$smassertTrue(Z)V

    .line 290
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    monitor-enter v0

    .line 294
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmIsPlayerInitDone(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 295
    monitor-exit v0

    return-void

    .line 298
    :cond_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmTracksInfo(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->onDataArrived(I)V

    .line 299
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmReleasing(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 300
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmResourceCallbacks(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    move-result-object p1

    invoke-interface {p1}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;->onDataArrived()V

    .line 302
    :cond_1
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-virtual {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->checkInitDone()V

    .line 303
    monitor-exit v0

    .line 304
    return-void

    .line 303
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public onVideoInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 1

    .line 308
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$misPlayerThread(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    move-result p1

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$smassertTrue(Z)V

    .line 310
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    monitor-enter p1

    .line 322
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmIsPlayerInitDone(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 323
    monitor-exit p1

    return-void

    .line 325
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmTracksInfo(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->onVideoInfoUpdated()V

    .line 326
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->checkInitDone()V

    .line 327
    monitor-exit p1

    .line 328
    return-void

    .line 327
    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
