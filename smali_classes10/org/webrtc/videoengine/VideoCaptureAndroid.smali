.class public Lorg/webrtc/videoengine/VideoCaptureAndroid;
.super Ljava/lang/Object;
.source "VideoCaptureAndroid.java"

# interfaces
.implements Lorg/webrtc/CameraVideoCapturer$CameraEventsHandler;
.implements Lorg/webrtc/CapturerObserver;


# static fields
.field private static final TAG:Ljava/lang/String; = "WEBRTC-JC"


# instance fields
.field private cameraVideoCapturer:Lorg/webrtc/CameraVideoCapturer;

.field private final capturerStarted:Ljava/util/concurrent/CountDownLatch;

.field private capturerStartedSucceeded:Z

.field private final capturerStopped:Ljava/util/concurrent/CountDownLatch;

.field private final context:Landroid/content/Context;

.field private final deviceName:Ljava/lang/String;

.field private volatile native_capturer:J


# direct methods
.method private constructor <init>(Landroid/content/Context;Ljava/lang/String;Lorg/webrtc/CameraEnumerator;)V
    .locals 5

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStarted:Ljava/util/concurrent/CountDownLatch;

    .line 48
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStartedSucceeded:Z

    .line 49
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStopped:Ljava/util/concurrent/CountDownLatch;

    .line 62
    const-string v0, "Facing (front|back):"

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 63
    array-length v2, v0

    const/4 v3, 0x2

    const-string v4, "WEBRTC-JC"

    if-ne v2, v3, :cond_0

    .line 64
    aget-object p2, v0, v1

    const-string v0, " (infrared)"

    const-string v1, ""

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->deviceName:Ljava/lang/String;

    goto :goto_0

    .line 66
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "VideoCaptureAndroid: Expected facing mode as part of name: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    iput-object p2, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->deviceName:Ljava/lang/String;

    .line 69
    :goto_0
    iput-object p1, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->context:Landroid/content/Context;

    .line 72
    :try_start_0
    iget-object p2, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->deviceName:Ljava/lang/String;

    invoke-interface {p3, p2, p0}, Lorg/webrtc/CameraEnumerator;->createCapturer(Ljava/lang/String;Lorg/webrtc/CameraVideoCapturer$CameraEventsHandler;)Lorg/webrtc/CameraVideoCapturer;

    move-result-object p2

    iput-object p2, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->cameraVideoCapturer:Lorg/webrtc/CameraVideoCapturer;

    .line 73
    invoke-static {}, Lorg/webrtc/EglBase;->create()Lorg/webrtc/EglBase;

    move-result-object p2

    .line 74
    const-string p3, "VideoCaptureAndroidSurfaceTextureHelper"

    invoke-interface {p2}, Lorg/webrtc/EglBase;->getEglBaseContext()Lorg/webrtc/EglBase$Context;

    move-result-object p2

    invoke-static {p3, p2}, Lorg/webrtc/SurfaceTextureHelper;->create(Ljava/lang/String;Lorg/webrtc/EglBase$Context;)Lorg/webrtc/SurfaceTextureHelper;

    move-result-object p2

    .line 75
    iget-object p3, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->cameraVideoCapturer:Lorg/webrtc/CameraVideoCapturer;

    invoke-interface {p3, p2, p1, p0}, Lorg/webrtc/CameraVideoCapturer;->initialize(Lorg/webrtc/SurfaceTextureHelper;Landroid/content/Context;Lorg/webrtc/CapturerObserver;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 79
    goto :goto_1

    .line 76
    :catch_0
    move-exception p1

    .line 77
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "VideoCaptureAndroid: Exception while creating capturer: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->cameraVideoCapturer:Lorg/webrtc/CameraVideoCapturer;

    .line 80
    :goto_1
    return-void
.end method

.method private static GetContext()Landroid/content/Context;
    .locals 1

    .line 84
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method private native ProvideCameraFrame(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;IIJJ)V
.end method

.method public static create(Ljava/lang/String;)Lorg/webrtc/videoengine/VideoCaptureAndroid;
    .locals 3

    .line 53
    invoke-static {}, Lorg/webrtc/videoengine/VideoCaptureAndroid;->GetContext()Landroid/content/Context;

    move-result-object v0

    .line 54
    new-instance v1, Lorg/webrtc/videoengine/VideoCaptureAndroid;

    .line 55
    invoke-static {v0}, Lorg/webrtc/Camera2Enumerator;->isSupported(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 56
    new-instance v2, Lorg/webrtc/Camera2Enumerator;

    invoke-direct {v2, v0}, Lorg/webrtc/Camera2Enumerator;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 57
    :cond_0
    new-instance v2, Lorg/webrtc/Camera1Enumerator;

    invoke-direct {v2}, Lorg/webrtc/Camera1Enumerator;-><init>()V

    :goto_0
    invoke-direct {v1, v0, p0, v2}, Lorg/webrtc/videoengine/VideoCaptureAndroid;-><init>(Landroid/content/Context;Ljava/lang/String;Lorg/webrtc/CameraEnumerator;)V

    .line 54
    return-object v1
.end method

.method private getDeviceOrientation()I
    .locals 3

    .line 156
    nop

    .line 157
    iget-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->context:Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 158
    iget-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->context:Landroid/content/Context;

    const-string/jumbo v2, "window"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 160
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 172
    goto :goto_0

    .line 168
    :pswitch_0
    nop

    .line 169
    const/16 v1, 0x10e

    goto :goto_0

    .line 165
    :pswitch_1
    nop

    .line 166
    const/16 v1, 0xb4

    goto :goto_0

    .line 162
    :pswitch_2
    nop

    .line 163
    const/16 v1, 0x5a

    .line 176
    :cond_0
    :goto_0
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private declared-synchronized startCapture(IIIIJ)Z
    .locals 5

    monitor-enter p0

    .line 101
    :try_start_0
    const-string v0, "WEBRTC-JC"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startCapture: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "@"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ":"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    iget-object p3, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->cameraVideoCapturer:Lorg/webrtc/CameraVideoCapturer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    if-nez p3, :cond_0

    .line 105
    monitor-exit p0

    return v0

    .line 108
    :cond_0
    const-wide/16 v1, 0x0

    cmp-long p3, p5, v1

    if-nez p3, :cond_1

    .line 109
    :try_start_1
    const-string p1, "WEBRTC-JC"

    const-string/jumbo p2, "startCapture: invalid native capturer pointer"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 110
    monitor-exit p0

    return v0

    .line 113
    :cond_1
    :try_start_2
    iget-wide v3, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->native_capturer:J

    cmp-long p3, v3, v1

    if-eqz p3, :cond_2

    .line 114
    const-string p1, "WEBRTC-JC"

    const-string/jumbo p2, "startCapture: already started"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 115
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 118
    :cond_2
    :try_start_3
    iget-object p3, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->cameraVideoCapturer:Lorg/webrtc/CameraVideoCapturer;

    invoke-interface {p3, p1, p2, p4}, Lorg/webrtc/CameraVideoCapturer;->startCapture(III)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 120
    :try_start_4
    iget-object p1, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStarted:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 123
    nop

    .line 124
    :try_start_5
    iget-boolean p1, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStartedSucceeded:Z

    if-eqz p1, :cond_3

    .line 125
    iput-wide p5, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->native_capturer:J

    .line 127
    :cond_3
    iget-boolean p1, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStartedSucceeded:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return p1

    .line 121
    :catch_0
    move-exception p1

    .line 122
    monitor-exit p0

    return v0

    .line 100
    :catchall_0
    move-exception p1

    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw p1
.end method

.method private declared-synchronized stopCapture()Z
    .locals 6

    monitor-enter p0

    .line 133
    :try_start_0
    const-string v0, "WEBRTC-JC"

    const-string/jumbo v1, "stopCapture"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    iget-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->cameraVideoCapturer:Lorg/webrtc/CameraVideoCapturer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 135
    monitor-exit p0

    return v1

    .line 138
    :cond_0
    :try_start_1
    iget-wide v2, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->native_capturer:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 139
    const-string v0, "WEBRTC-JC"

    const-string/jumbo v1, "stopCapture: wasn\'t started"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 140
    monitor-exit p0

    return v2

    .line 143
    :cond_1
    :try_start_2
    iput-wide v4, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->native_capturer:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 145
    :try_start_3
    iget-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->cameraVideoCapturer:Lorg/webrtc/CameraVideoCapturer;

    invoke-interface {v0}, Lorg/webrtc/CameraVideoCapturer;->stopCapture()V

    .line 146
    iget-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStopped:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 149
    nop

    .line 150
    :try_start_4
    const-string v0, "WEBRTC-JC"

    const-string/jumbo v1, "stopCapture done"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 151
    monitor-exit p0

    return v2

    .line 147
    :catch_0
    move-exception v0

    .line 148
    monitor-exit p0

    return v1

    .line 132
    :catchall_0
    move-exception v0

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw v0
.end method


# virtual methods
.method public canCapture()Z
    .locals 1

    .line 88
    iget-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->cameraVideoCapturer:Lorg/webrtc/CameraVideoCapturer;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onCameraClosed()V
    .locals 0

    .line 208
    return-void
.end method

.method public onCameraDisconnected()V
    .locals 0

    .line 196
    return-void
.end method

.method public onCameraError(Ljava/lang/String;)V
    .locals 0

    .line 193
    return-void
.end method

.method public onCameraFreezed(Ljava/lang/String;)V
    .locals 0

    .line 199
    return-void
.end method

.method public onCameraOpening(Ljava/lang/String;)V
    .locals 0

    .line 202
    return-void
.end method

.method public onCapturerStarted(Z)V
    .locals 0

    .line 216
    iput-boolean p1, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStartedSucceeded:Z

    .line 217
    iget-object p1, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStarted:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 218
    return-void
.end method

.method public onCapturerStopped()V
    .locals 1

    .line 222
    iget-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStopped:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 223
    return-void
.end method

.method public onFirstFrameAvailable()V
    .locals 0

    .line 205
    return-void
.end method

.method public onFrameCaptured(Lorg/webrtc/VideoFrame;)V
    .locals 15

    .line 227
    iget-wide v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->native_capturer:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 228
    return-void

    .line 231
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object v0

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$Buffer;->toI420()Lorg/webrtc/VideoFrame$I420Buffer;

    move-result-object v0

    .line 232
    if-nez v0, :cond_1

    .line 233
    return-void

    .line 236
    :cond_1
    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getWidth()I

    move-result v2

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getHeight()I

    move-result v3

    .line 237
    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getDataY()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getStrideY()I

    move-result v5

    .line 238
    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getDataU()Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getStrideU()I

    move-result v7

    .line 239
    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getDataV()Ljava/nio/ByteBuffer;

    move-result-object v8

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getStrideV()I

    move-result v9

    .line 240
    invoke-virtual/range {p1 .. p1}, Lorg/webrtc/VideoFrame;->getRotation()I

    move-result v10

    .line 241
    invoke-virtual/range {p1 .. p1}, Lorg/webrtc/VideoFrame;->getTimestampNs()J

    move-result-wide v11

    const-wide/32 v13, 0xf4240

    div-long/2addr v11, v13

    iget-wide v13, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->native_capturer:J

    .line 236
    move-object v1, p0

    invoke-direct/range {v1 .. v14}, Lorg/webrtc/videoengine/VideoCaptureAndroid;->ProvideCameraFrame(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;IIJJ)V

    .line 243
    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->release()V

    .line 244
    return-void
.end method
