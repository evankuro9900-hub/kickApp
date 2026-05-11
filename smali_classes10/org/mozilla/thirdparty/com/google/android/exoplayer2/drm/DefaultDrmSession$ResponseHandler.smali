.class Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ResponseHandler;
.super Landroid/os/Handler;
.source "DefaultDrmSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ResponseHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;Landroid/os/Looper;)V
    .locals 0
    .param p2, "looper"    # Landroid/os/Looper;

    .line 504
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ResponseHandler;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>.ResponseHandler;"
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ResponseHandler;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    .line 505
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 506
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 511
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ResponseHandler;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>.ResponseHandler;"
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/util/Pair;

    .line 512
    .local v0, "requestAndResponse":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Object;Ljava/lang/Object;>;"
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 513
    .local v1, "request":Ljava/lang/Object;
    iget-object v2, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 514
    .local v2, "response":Ljava/lang/Object;
    iget v3, p1, Landroid/os/Message;->what:I

    packed-switch v3, :pswitch_data_0

    goto :goto_0

    .line 519
    :pswitch_0
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ResponseHandler;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    invoke-static {v3, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 520
    goto :goto_0

    .line 516
    :pswitch_1
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ResponseHandler;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    invoke-static {v3, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 517
    nop

    .line 524
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
