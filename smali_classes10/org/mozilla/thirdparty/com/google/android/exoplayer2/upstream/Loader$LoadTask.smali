.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;
.super Landroid/os/Handler;
.source "Loader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "LoadTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;",
        ">",
        "Landroid/os/Handler;",
        "Ljava/lang/Runnable;"
    }
.end annotation


# static fields
.field private static final MSG_CANCEL:I = 0x1

.field private static final MSG_END_OF_SOURCE:I = 0x2

.field private static final MSG_FATAL_ERROR:I = 0x4

.field private static final MSG_IO_EXCEPTION:I = 0x3

.field private static final MSG_START:I = 0x0

.field private static final TAG:Ljava/lang/String; = "LoadTask"


# instance fields
.field private callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback<",
            "TT;>;"
        }
    .end annotation
.end field

.field private volatile canceled:Z

.field private currentError:Ljava/io/IOException;

.field public final defaultMinRetryCount:I

.field private errorCount:I

.field private volatile executorThread:Ljava/lang/Thread;

.field private final loadable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private volatile released:Z

.field private final startTimeMs:J

.field final synthetic this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;Landroid/os/Looper;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;IJ)V
    .locals 0
    .param p2, "looper"    # Landroid/os/Looper;
    .param p5, "defaultMinRetryCount"    # I
    .param p6, "startTimeMs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Looper;",
            "TT;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback<",
            "TT;>;IJ)V"
        }
    .end annotation

    .line 331
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask<TT;>;"
    .local p3, "loadable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;, "TT;"
    .local p4, "callback":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback<TT;>;"
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    .line 332
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 333
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->loadable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;

    .line 334
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;

    .line 335
    iput p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->defaultMinRetryCount:I

    .line 336
    iput-wide p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->startTimeMs:J

    .line 337
    return-void
.end method

.method private execute()V
    .locals 2

    .line 492
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask<TT;>;"
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->currentError:Ljava/io/IOException;

    .line 493
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 494
    return-void
.end method

.method private finish()V
    .locals 2

    .line 497
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->access$102(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;

    .line 498
    return-void
.end method

.method private getRetryDelayMillis()J
    .locals 2

    .line 501
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask<TT;>;"
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->errorCount:I

    add-int/lit8 v0, v0, -0x1

    mul-int/lit16 v0, v0, 0x3e8

    const/16 v1, 0x1388

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method


# virtual methods
.method public cancel(Z)V
    .locals 9
    .param p1, "released"    # Z

    .line 356
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask<TT;>;"
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->released:Z

    .line 357
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->currentError:Ljava/io/IOException;

    .line 358
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->hasMessages(I)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    .line 359
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->removeMessages(I)V

    .line 360
    if-nez p1, :cond_1

    .line 361
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->sendEmptyMessage(I)Z

    goto :goto_0

    .line 364
    :cond_0
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->canceled:Z

    .line 365
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->loadable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;->cancelLoad()V

    .line 366
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->executorThread:Ljava/lang/Thread;

    .line 367
    .local v1, "executorThread":Ljava/lang/Thread;
    if-eqz v1, :cond_1

    .line 368
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 371
    .end local v1    # "executorThread":Ljava/lang/Thread;
    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    .line 372
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->finish()V

    .line 373
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 374
    .local v4, "nowMs":J
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->loadable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->startTimeMs:J

    sub-long v6, v4, v6

    .line 375
    const/4 v8, 0x1

    invoke-interface/range {v2 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;->onLoadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;JJZ)V

    .line 380
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;

    .line 382
    .end local v4    # "nowMs":J
    :cond_2
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 12
    .param p1, "msg"    # Landroid/os/Message;

    .line 437
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask<TT;>;"
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->released:Z

    if-eqz v0, :cond_0

    .line 438
    return-void

    .line 440
    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    if-nez v0, :cond_1

    .line 441
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->execute()V

    .line 442
    return-void

    .line 444
    :cond_1
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_7

    .line 447
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->finish()V

    .line 448
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 449
    .local v4, "nowMs":J
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->startTimeMs:J

    sub-long v6, v4, v0

    .line 450
    .local v6, "durationMs":J
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->callback:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;

    .line 451
    .local v2, "callback":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback<TT;>;"
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->canceled:Z

    if-eqz v0, :cond_2

    .line 452
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->loadable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;

    const/4 v8, 0x0

    invoke-interface/range {v2 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;->onLoadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;JJZ)V

    .line 453
    return-void

    .line 455
    :cond_2
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    .line 469
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/io/IOException;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->currentError:Ljava/io/IOException;

    .line 470
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->errorCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->errorCount:I

    .line 471
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->loadable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;

    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->currentError:Ljava/io/IOException;

    iget v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->errorCount:I

    .line 472
    invoke-interface/range {v2 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;->onLoadError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;JJLjava/io/IOException;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    move-result-object v0

    .line 473
    .local v0, "action":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;)I

    move-result v3

    const/4 v8, 0x3

    if-ne v3, v8, :cond_3

    .line 474
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->currentError:Ljava/io/IOException;

    invoke-static {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->access$202(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;Ljava/io/IOException;)Ljava/io/IOException;

    goto :goto_1

    .line 475
    :cond_3
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;)I

    move-result v3

    const/4 v8, 0x2

    if-eq v3, v8, :cond_6

    .line 476
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;)I

    move-result v3

    if-ne v3, v1, :cond_4

    .line 477
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->errorCount:I

    .line 479
    :cond_4
    nop

    .line 480
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;->access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;)J

    move-result-wide v8

    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v8, v10

    if-eqz v1, :cond_5

    .line 481
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;->access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;)J

    move-result-wide v8

    goto :goto_0

    .line 482
    :cond_5
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->getRetryDelayMillis()J

    move-result-wide v8

    .line 479
    :goto_0
    invoke-virtual {p0, v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->start(J)V

    goto :goto_1

    .line 461
    .end local v0    # "action":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    :pswitch_1
    :try_start_0
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->loadable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;

    invoke-interface/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;->onLoadCompleted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;JJ)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 466
    goto :goto_1

    .line 462
    :catch_0
    move-exception v0

    .line 464
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v1, "LoadTask"

    const-string v3, "Unexpected exception handling load completed"

    invoke-static {v1, v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 465
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$UnexpectedLoaderException;

    invoke-direct {v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$UnexpectedLoaderException;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->access$202(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;Ljava/io/IOException;)Ljava/io/IOException;

    .line 467
    .end local v0    # "e":Ljava/lang/RuntimeException;
    goto :goto_1

    .line 457
    :pswitch_2
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->loadable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;

    const/4 v8, 0x0

    invoke-interface/range {v2 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;->onLoadCanceled(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;JJZ)V

    .line 458
    nop

    .line 489
    :cond_6
    :goto_1
    return-void

    .line 445
    .end local v2    # "callback":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback<TT;>;"
    .end local v4    # "nowMs":J
    .end local v6    # "durationMs":J
    :cond_7
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Error;

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public maybeThrowError(I)V
    .locals 1
    .param p1, "minRetryCount"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 340
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->currentError:Ljava/io/IOException;

    if-eqz v0, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->errorCount:I

    if-gt v0, p1, :cond_0

    goto :goto_0

    .line 341
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->currentError:Ljava/io/IOException;

    throw v0

    .line 343
    :cond_1
    :goto_0
    return-void
.end method

.method public run()V
    .locals 5

    .line 387
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask<TT;>;"
    const-string v0, "LoadTask"

    const/4 v1, 0x2

    const/4 v2, 0x3

    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->executorThread:Ljava/lang/Thread;

    .line 388
    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->canceled:Z

    if-nez v3, :cond_0

    .line 389
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "load:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->loadable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->beginSection(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    .line 391
    :try_start_1
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->loadable:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;

    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;->load()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 393
    :try_start_2
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->endSection()V

    .line 394
    goto :goto_0

    .line 393
    :catchall_0
    move-exception v3

    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TraceUtil;->endSection()V

    .line 394
    throw v3

    .line 396
    :cond_0
    :goto_0
    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->released:Z

    if-nez v3, :cond_2

    .line 397
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->sendEmptyMessage(I)Z
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Error; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    .line 423
    :catch_0
    move-exception v1

    .line 427
    .local v1, "e":Ljava/lang/Error;
    const-string v2, "Unexpected error loading stream"

    invoke-static {v0, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 428
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->released:Z

    if-nez v0, :cond_1

    .line 429
    const/4 v0, 0x4

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 431
    :cond_1
    throw v1

    .line 415
    .end local v1    # "e":Ljava/lang/Error;
    :catch_1
    move-exception v1

    .line 419
    .local v1, "e":Ljava/lang/OutOfMemoryError;
    const-string v3, "OutOfMemory error loading stream"

    invoke-static {v0, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 420
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->released:Z

    if-nez v0, :cond_2

    .line 421
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$UnexpectedLoaderException;

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$UnexpectedLoaderException;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p0, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_1

    .line 409
    .end local v1    # "e":Ljava/lang/OutOfMemoryError;
    :catch_2
    move-exception v1

    .line 411
    .local v1, "e":Ljava/lang/Exception;
    const-string v3, "Unexpected exception loading stream"

    invoke-static {v0, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 412
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->released:Z

    if-nez v0, :cond_2

    .line 413
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$UnexpectedLoaderException;

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$UnexpectedLoaderException;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p0, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_1

    .line 403
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_3
    move-exception v0

    .line 405
    .local v0, "e":Ljava/lang/InterruptedException;
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->canceled:Z

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 406
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->released:Z

    if-nez v2, :cond_2

    .line 407
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->sendEmptyMessage(I)Z

    goto :goto_1

    .line 399
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :catch_4
    move-exception v0

    .line 400
    .local v0, "e":Ljava/io/IOException;
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->released:Z

    if-nez v1, :cond_2

    .line 401
    invoke-virtual {p0, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 432
    .end local v0    # "e":Ljava/io/IOException;
    :cond_2
    :goto_1
    nop

    .line 433
    return-void
.end method

.method public start(J)V
    .locals 4
    .param p1, "delayMillis"    # J

    .line 346
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 347
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    invoke-static {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->access$102(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;

    .line 348
    const-wide/16 v2, 0x0

    cmp-long v0, p1, v2

    if-lez v0, :cond_1

    .line 349
    invoke-virtual {p0, v1, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_1

    .line 351
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->execute()V

    .line 353
    :goto_1
    return-void
.end method
