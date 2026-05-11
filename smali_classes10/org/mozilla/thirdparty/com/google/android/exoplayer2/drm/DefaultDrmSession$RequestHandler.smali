.class Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;
.super Landroid/os/Handler;
.source "DefaultDrmSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RequestHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;Landroid/os/Looper;)V
    .locals 0
    .param p2, "backgroundLooper"    # Landroid/os/Looper;

    .line 530
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>.RequestHandler;"
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    .line 531
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 532
    return-void
.end method

.method private maybeRetryRequest(Landroid/os/Message;Ljava/lang/Exception;)Z
    .locals 11
    .param p1, "originalMsg"    # Landroid/os/Message;
    .param p2, "e"    # Ljava/lang/Exception;

    .line 568
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>.RequestHandler;"
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;

    .line 569
    .local v0, "requestTask":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;
    iget-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;->allowRetry:Z

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 570
    return v2

    .line 572
    :cond_0
    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;->errorCount:I

    const/4 v3, 0x1

    add-int/2addr v1, v3

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;->errorCount:I

    .line 573
    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;->errorCount:I

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    .line 574
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    move-result-object v4

    const/4 v5, 0x3

    invoke-interface {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;->getMinimumLoadableRetryCount(I)I

    move-result v4

    if-le v1, v4, :cond_1

    .line 575
    return v2

    .line 578
    :cond_1
    instance-of v1, p2, Ljava/io/IOException;

    if-eqz v1, :cond_2

    move-object v1, p2

    check-cast v1, Ljava/io/IOException;

    goto :goto_0

    :cond_2
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$UnexpectedDrmSessionException;

    invoke-direct {v1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$UnexpectedDrmSessionException;-><init>(Ljava/lang/Throwable;)V

    :goto_0
    move-object v8, v1

    .line 579
    .local v8, "ioException":Ljava/io/IOException;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    .line 580
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    move-result-object v4

    .line 582
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-wide v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;->startTimeMs:J

    sub-long v6, v5, v9

    iget v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;->errorCount:I

    .line 580
    const/4 v5, 0x3

    invoke-interface/range {v4 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;->getRetryDelayMsFor(IJLjava/io/IOException;I)J

    move-result-wide v4

    .line 585
    .local v4, "retryDelayMs":J
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v4, v6

    if-nez v1, :cond_3

    .line 587
    return v2

    .line 589
    :cond_3
    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 590
    return v3
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 542
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>.RequestHandler;"
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;

    .line 545
    .local v0, "requestTask":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;
    :try_start_0
    iget v1, p1, Landroid/os/Message;->what:I

    packed-switch v1, :pswitch_data_0

    .line 554
    new-instance v1, Ljava/lang/RuntimeException;

    goto :goto_1

    .line 551
    :pswitch_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->uuid:Ljava/util/UUID;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;->request:Ljava/lang/Object;

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$KeyRequest;

    invoke-interface {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;->executeKeyRequest(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$KeyRequest;)[B

    move-result-object v1

    .line 552
    .local v1, "response":Ljava/lang/Object;
    goto :goto_0

    .line 547
    .end local v1    # "response":Ljava/lang/Object;
    :pswitch_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->uuid:Ljava/util/UUID;

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;->request:Ljava/lang/Object;

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$ProvisionRequest;

    .line 548
    invoke-interface {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;->executeProvisionRequest(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$ProvisionRequest;)[B

    move-result-object v1

    .line 549
    .restart local v1    # "response":Ljava/lang/Object;
    nop

    .line 561
    :goto_0
    goto :goto_2

    .line 554
    .end local v1    # "response":Ljava/lang/Object;
    :goto_1
    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    .end local v0    # "requestTask":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;
    .end local p1    # "msg":Landroid/os/Message;
    throw v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 556
    .restart local v0    # "requestTask":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;
    .restart local p1    # "msg":Landroid/os/Message;
    :catch_0
    move-exception v1

    .line 557
    .local v1, "e":Ljava/lang/Exception;
    invoke-direct {p0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;->maybeRetryRequest(Landroid/os/Message;Ljava/lang/Exception;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 558
    return-void

    .line 560
    :cond_0
    move-object v2, v1

    .line 562
    .local v1, "response":Ljava/lang/Object;
    :goto_2
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession;->responseHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ResponseHandler;

    iget v3, p1, Landroid/os/Message;->what:I

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;->request:Ljava/lang/Object;

    .line 563
    invoke-static {v4, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$ResponseHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 564
    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    .line 565
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method post(ILjava/lang/Object;Z)V
    .locals 3
    .param p1, "what"    # I
    .param p2, "request"    # Ljava/lang/Object;
    .param p3, "allowRetry"    # Z

    .line 535
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession<TT;>.RequestHandler;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;

    .line 536
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-direct {v0, p3, v1, v2, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;-><init>(ZJLjava/lang/Object;)V

    .line 537
    .local v0, "requestTask":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestTask;
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSession$RequestHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 538
    return-void
.end method
