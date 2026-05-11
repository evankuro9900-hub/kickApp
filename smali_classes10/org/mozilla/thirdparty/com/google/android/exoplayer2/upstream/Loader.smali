.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;
.super Ljava/lang/Object;
.source "Loader.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoaderErrorThrower;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$ReleaseCallback;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$ReleaseTask;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$UnexpectedLoaderException;
    }
.end annotation


# static fields
.field private static final ACTION_TYPE_DONT_RETRY:I = 0x2

.field private static final ACTION_TYPE_DONT_RETRY_FATAL:I = 0x3

.field private static final ACTION_TYPE_RETRY:I = 0x0

.field private static final ACTION_TYPE_RETRY_AND_RESET_ERROR_COUNT:I = 0x1

.field public static final DONT_RETRY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

.field public static final DONT_RETRY_FATAL:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

.field public static final RETRY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

.field public static final RETRY_RESET_ERROR_COUNT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;


# instance fields
.field private currentTask:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;",
            ">;"
        }
    .end annotation
.end field

.field private final downloadExecutorService:Ljava/util/concurrent/ExecutorService;

.field private fatalError:Ljava/io/IOException;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 156
    nop

    .line 157
    const/4 v0, 0x0

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->createRetryAction(ZJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->RETRY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    .line 159
    nop

    .line 160
    const/4 v0, 0x1

    invoke-static {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->createRetryAction(ZJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->RETRY_RESET_ERROR_COUNT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    .line 162
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-direct {v0, v3, v1, v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;-><init>(IJLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$1;)V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->DONT_RETRY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    .line 168
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    const/4 v3, 0x3

    invoke-direct {v0, v3, v1, v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;-><init>(IJLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$1;)V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->DONT_RETRY_FATAL:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "threadName"    # Ljava/lang/String;

    .line 199
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 200
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->newSingleThreadExecutor(Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->downloadExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 201
    return-void
.end method

.method static synthetic access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    .line 39
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->currentTask:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;

    return-object v0
.end method

.method static synthetic access$102(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;
    .param p1, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;

    .line 39
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->currentTask:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;

    return-object p1
.end method

.method static synthetic access$202(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;Ljava/io/IOException;)Ljava/io/IOException;
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;
    .param p1, "x1"    # Ljava/io/IOException;

    .line 39
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->fatalError:Ljava/io/IOException;

    return-object p1
.end method

.method static synthetic access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;)Ljava/util/concurrent/ExecutorService;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;

    .line 39
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->downloadExecutorService:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public static createRetryAction(ZJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;
    .locals 2
    .param p0, "resetErrorCount"    # Z
    .param p1, "retryDelayMillis"    # J

    .line 211
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;

    .line 212
    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadErrorAction;-><init>(IJLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$1;)V

    .line 211
    return-object v0
.end method


# virtual methods
.method public cancelLoading()V
    .locals 2

    .line 263
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->currentTask:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkStateNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->cancel(Z)V

    .line 264
    return-void
.end method

.method public clearFatalError()V
    .locals 1

    .line 226
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->fatalError:Ljava/io/IOException;

    .line 227
    return-void
.end method

.method public hasFatalError()Z
    .locals 1

    .line 221
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->fatalError:Ljava/io/IOException;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isLoading()Z
    .locals 1

    .line 254
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->currentTask:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public maybeThrowError()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 291
    const/high16 v0, -0x80000000

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->maybeThrowError(I)V

    .line 292
    return-void
.end method

.method public maybeThrowError(I)V
    .locals 2
    .param p1, "minRetryCount"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 296
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->fatalError:Ljava/io/IOException;

    if-nez v0, :cond_2

    .line 298
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->currentTask:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;

    if-eqz v0, :cond_1

    .line 299
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->currentTask:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;

    const/high16 v1, -0x80000000

    if-ne p1, v1, :cond_0

    .line 300
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->currentTask:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->defaultMinRetryCount:I

    goto :goto_0

    :cond_0
    move v1, p1

    .line 299
    :goto_0
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->maybeThrowError(I)V

    .line 302
    :cond_1
    return-void

    .line 297
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->fatalError:Ljava/io/IOException;

    throw v0
.end method

.method public release()V
    .locals 1

    .line 268
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->release(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$ReleaseCallback;)V

    .line 269
    return-void
.end method

.method public release(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$ReleaseCallback;)V
    .locals 2
    .param p1, "callback"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$ReleaseCallback;

    .line 278
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->currentTask:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;

    if-eqz v0, :cond_0

    .line 279
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->currentTask:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->cancel(Z)V

    .line 281
    :cond_0
    if-eqz p1, :cond_1

    .line 282
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->downloadExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$ReleaseTask;

    invoke-direct {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$ReleaseTask;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$ReleaseCallback;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 284
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->downloadExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 285
    return-void
.end method

.method public startLoading(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;I)J
    .locals 9
    .param p3, "defaultMinRetryCount"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;",
            ">(TT;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback<",
            "TT;>;I)J"
        }
    .end annotation

    .line 245
    .local p1, "loadable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;, "TT;"
    .local p2, "callback":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback<TT;>;"
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkStateNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/os/Looper;

    .line 246
    .local v3, "looper":Landroid/os/Looper;
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;->fatalError:Ljava/io/IOException;

    .line 247
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    .line 248
    .local v7, "startTimeMs":J
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    .end local p1    # "loadable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;, "TT;"
    .end local p2    # "callback":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback<TT;>;"
    .end local p3    # "defaultMinRetryCount":I
    .local v4, "loadable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;, "TT;"
    .local v5, "callback":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback<TT;>;"
    .local v6, "defaultMinRetryCount":I
    invoke-direct/range {v1 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader;Landroid/os/Looper;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Callback;IJ)V

    const-wide/16 p1, 0x0

    invoke-virtual {v1, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$LoadTask;->start(J)V

    .line 249
    return-wide v7
.end method
