.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;
.super Ljava/lang/Object;
.source "MediaCodecVideoRenderer.java"

# interfaces
.implements Landroid/media/MediaCodec$OnFrameRenderedListener;
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "OnFrameRenderedListenerV23"
.end annotation


# static fields
.field private static final HANDLE_FRAME_RENDERED:I


# instance fields
.field private final handler:Landroid/os/Handler;

.field final synthetic this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;Landroid/media/MediaCodec;)V
    .locals 0
    .param p2, "codec"    # Landroid/media/MediaCodec;

    .line 1823
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1824
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1, p0}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;->handler:Landroid/os/Handler;

    .line 1825
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;->handler:Landroid/os/Handler;

    invoke-virtual {p2, p0, p1}, Landroid/media/MediaCodec;->setOnFrameRenderedListener(Landroid/media/MediaCodec$OnFrameRenderedListener;Landroid/os/Handler;)V

    .line 1826
    return-void
.end method

.method private handleFrameRendered(J)V
    .locals 2
    .param p1, "presentationTimeUs"    # J

    .line 1862
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->tunnelingOnFrameRenderedListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;

    if-eq p0, v0, :cond_0

    .line 1864
    return-void

    .line 1866
    :cond_0
    const-wide v0, 0x7fffffffffffffffL

    cmp-long v0, p1, v0

    .line 1869
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;

    .line 1866
    if-nez v0, :cond_1

    .line 1867
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;)V

    goto :goto_0

    .line 1869
    :cond_1
    invoke-virtual {v1, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;->onProcessedTunneledBuffer(J)V

    .line 1871
    :goto_0
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 2
    .param p1, "message"    # Landroid/os/Message;

    .line 1852
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 1857
    const/4 v0, 0x0

    return v0

    .line 1854
    :pswitch_0
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget v1, p1, Landroid/os/Message;->arg2:I

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->toLong(II)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;->handleFrameRendered(J)V

    .line 1855
    const/4 v0, 0x1

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public onFrameRendered(Landroid/media/MediaCodec;JJ)V
    .locals 4
    .param p1, "codec"    # Landroid/media/MediaCodec;
    .param p2, "presentationTimeUs"    # J
    .param p4, "nanoTime"    # J

    .line 1837
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_0

    .line 1838
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;->handler:Landroid/os/Handler;

    const/16 v1, 0x20

    shr-long v1, p2, v1

    long-to-int v1, v1

    long-to-int v2, p2

    .line 1839
    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object v0

    .line 1844
    .local v0, "message":Landroid/os/Message;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    .line 1845
    .end local v0    # "message":Landroid/os/Message;
    goto :goto_0

    .line 1846
    :cond_0
    invoke-direct {p0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer$OnFrameRenderedListenerV23;->handleFrameRendered(J)V

    .line 1848
    :goto_0
    return-void
.end method
